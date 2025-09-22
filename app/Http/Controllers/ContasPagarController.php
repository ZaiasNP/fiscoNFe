<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\ContaPagar;
use App\Models\CategoriaConta;
use App\Models\Fornecedor;
use App\Models\ConfigNota;
use Dompdf\Dompdf;

class ContasPagarController extends Controller
{
	protected $empresa_id = null;
	public function __construct(){
		$this->middleware(function ($request, $next) {
			$this->empresa_id = $request->empresa_id;
			$value = session('user_logged');
			if(!$value){
				return redirect("/login");
			}
			return $next($request);
		});
	}

	public function index(){

		$permissaoAcesso = __getLocaisUsarioLogado();
		$local_padrao = __get_local_padrao();
		if($local_padrao == -1){
			$local_padrao = null;
		}
		$contas = ContaPagar::
		whereBetween('data_vencimento', [date("Y-m-d"), 
			date('Y-m-d', strtotime('+1 month'))])
		->where('empresa_id', $this->empresa_id)
		->orderBy('data_vencimento', 'asc')
		->where(function($query) use ($permissaoAcesso){
			if($permissaoAcesso != null){
				foreach ($permissaoAcesso as $value) {
					if($value == -1){
						$value = null;	
					} 
					$query->orWhere('filial_id', $value);
				}
			}
		})
		->when($local_padrao != NULL, function ($query) use ($local_padrao) {
			$query->where('filial_id', $local_padrao);
		})
		->get();

		$somaContas = $this->somaCategoriaDeContas($contas);

		$categorias = CategoriaConta::
		where('empresa_id', $this->empresa_id)
		->where('tipo', 'pagar')
		->get();

		$fornecedores = Fornecedor::where('empresa_id', $this->empresa_id)
		->get();

		return view('contaPagar/list')
		->with('contas', $contas)
		->with('categorias', $categorias)
		->with('fornecedores', $fornecedores)
		->with('graficoJs', true)
		->with('somaContas', $somaContas)
		->with('infoDados', "Dos próximos 30 dias")
		->with('title', 'Contas a Pagar');
	}

	private function somaCategoriaDeContas($contas){
		$arrayCategorias = $this->criaArrayDecategoriaDeContas();
		$temp = [];
		foreach($contas as $c){
			foreach($arrayCategorias as $a){
				if($c->categoria->nome == $a){
					if(isset($temp[$a])){
						$temp[$a] = $temp[$a] + $c->valor_integral;
					}else{
						$temp[$a] = $c->valor_integral;
					}
				}
			}
		}

		return $temp;
	}

	private function criaArrayDecategoriaDeContas(){
		$categorias = CategoriaConta::
		where('empresa_id', $this->empresa_id)
		->where('tipo', 'pagar')
		->get();
		
		$temp = [];
		foreach($categorias as $c){
			array_push($temp, $c->nome);
		}

		return $temp;
	}

	public function filtro(Request $request){

		$dataInicial = $request->data_inicial;
		$dataFinal = $request->data_final;
		$fornecedorId = $request->fornecedorId;
		$status = $request->status;
		$filial_id = $request->filial_id;

		$contas = [];

		$url = (isset($_SERVER['HTTPS']) ? "https" : "http") . "://$_SERVER[HTTP_HOST]$_SERVER[REQUEST_URI]";

		__saveRedirect($this->empresa_id, $url, 'contas_pagar');

		$permissaoAcesso = __getLocaisUsarioLogado();

		$c = ContaPagar::
		select('conta_pagars.*')
		->where(function($query) use ($permissaoAcesso){
			if($permissaoAcesso != null){
				foreach ($permissaoAcesso as $value) {
					if($value == -1){
						$value = null;	
					} 
					$query->orWhere('conta_pagars.filial_id', $value);
				}
			}
		})
		->when($filial_id, function ($query) use ($filial_id) {
			$filial_id = $filial_id == -1 ? null : $filial_id;
			return $query->where('filial_id', $filial_id);
		});

		if($fornecedorId != "null"){
			// $c->join('fornecedors', 'fornecedors.id' , '=', 'conta_pagars.fornecedor_id')
			// ->where('fornecedors.razao_social', 'LIKE', "%$fornecedor%");

			$c->where('fornecedor_id', $fornecedorId);
		}
		if($dataInicial && $dataFinal){
			if($request->tipo_filtro_data == 1){
				$c->whereBetween('conta_pagars.data_vencimento', 
					[
						$this->parseDate($dataInicial),
						$this->parseDate($dataFinal)
					]
				);
			}elseif($request->tipo_filtro_data == 2){
				$c->whereBetween('conta_pagars.created_at', 
					[
						$this->parseDate($dataInicial),
						$this->parseDate($dataFinal, true)
					]
				);
			}else{
				$c->whereBetween('conta_pagars.data_pagamento', 
					[
						$this->parseDate($dataInicial),
						$this->parseDate($dataFinal, true)
					]
				);
			}
		}
		if($status != 'todos'){
			if($status == 'pago'){
				$c->where('status', true);
			} else if($status == 'pendente'){
				$c->where('status', false);
			}else if($status == 'vencido'){
				$c->where('status', false)
				->whereDate('data_vencimento', '<=', date('Y-m-d'));
			}
		}
		if($request->tipo_filtro_data == 3){
			$c->where('status', true);
		}

		if($request->categoria != 'todos'){
			$c->where('categoria_id', $request->categoria);
		}
		if($request->tipo_pagamento){
			$c->where('tipo_pagamento', $request->tipo_pagamento);
		}
		$c->where('conta_pagars.empresa_id', $this->empresa_id);

		if($request->tipo_filtro_data == 1){
			$c->orderBy('conta_pagars.data_vencimento', 'asc');
		}

		if($request->numero_nota_fiscal){
			$c->where('conta_pagars.numero_nota_fiscal', $request->numero_nota_fiscal);
		}
		$temp = $c->get();
		foreach($temp as $t){
			array_push($contas, $t);
		}

		$c = ContaPagar::
		select('conta_pagars.*')
		->where(function($query) use ($permissaoAcesso){
			if($permissaoAcesso != null){
				foreach ($permissaoAcesso as $value) {
					if($value == -1){
						$value = null;	
					} 
					$query->orWhere('conta_pagars.filial_id', $value);
				}
			}
		})
		->when($filial_id, function ($query) use ($filial_id) {
			$filial_id = $filial_id == -1 ? null : $filial_id;
			return $query->where('conta_pagars.filial_id', $filial_id);
		});

		if($fornecedorId != "null"){
			// $c->join('compras', 'compras.id' , '=', 'conta_pagars.compra_id')
			// ->join('fornecedors', 'fornecedors.id' , '=', 'compras.fornecedor_id')
			// ->where('fornecedors.razao_social', 'LIKE', "%$fornecedor%");

			$c->join('compras', 'compras.id' , '=', 'conta_pagars.compra_id')
			->where('compras.fornecedor_id', $fornecedorId);
		}
		if($dataInicial && $dataFinal){
			if($request->tipo_filtro_data == 1){
				$c->whereBetween('conta_pagars.data_vencimento', 
					[
						$this->parseDate($dataInicial),
						$this->parseDate($dataFinal)
					]
				);
			}if($request->tipo_filtro_data == 2){
				$c->whereBetween('conta_pagars.created_at', 
					[
						$this->parseDate($dataInicial),
						$this->parseDate($dataFinal, true)
					]
				);
			}else{
				$c->whereBetween('conta_pagars.data_pagamento', 
					[
						$this->parseDate($dataInicial),
						$this->parseDate($dataFinal, true)
					]
				);
			}
		}
		if($status != 'todos'){
			if($status == 'pago'){
				$c->where('status', true);
			} else if($status == 'pendente'){
				$c->where('status', false);
			}else if($status == 'vencido'){
				$c->where('status', false)
				->whereDate('data_vencimento', '<=', date('Y-m-d'));
			}
		}
		if($request->tipo_filtro_data == 3){
			$c->where('status', true);
		}
		if($request->categoria != 'todos'){
			$c->where('categoria_id', $request->categoria);
		}
		if($request->tipo_pagamento){
			$c->where('tipo_pagamento', $request->tipo_pagamento);
		}
		if($request->numero_nota_fiscal){
			$c->where('conta_pagars.numero_nota_fiscal', $request->numero_nota_fiscal);
		}
		$c->where('conta_pagars.empresa_id', $this->empresa_id);
		$temp = $c->get();
		foreach($temp as $t){
			if(!$this->validaInArray($t, $contas)){
				array_push($contas, $t);
			}
		}

		$somaContas = $this->somaCategoriaDeContas($contas);

		$categorias = CategoriaConta::
		where('empresa_id', $this->empresa_id)
		->where('tipo', 'pagar')
		->get();

		$fornecedores = Fornecedor::where('empresa_id', $this->empresa_id)
		->get();

		return view('contaPagar/list')
		->with('contas', $contas)
		->with('fornecedorId', $fornecedorId)
		->with('fornecedores', $fornecedores)
		->with('filial_id', $filial_id)
		->with('categorias', $categorias)
		->with('dataInicial', $dataInicial)
		->with('dataFinal', $dataFinal)
		->with('status', $status)
		->with('url', $url)
		->with('tipo_filtro_data', $request->tipo_filtro_data)
		->with('somaContas', $somaContas)
		->with('graficoJs', true)
		->with('paraImprimir', true)
		->with('categoria', $request->categoria)
		->with('tipo_pagamento', $request->tipo_pagamento)
		->with('numero_nota_fiscal', $request->numero_nota_fiscal)
		
		->with('infoDados', "Contas filtradas")
		->with('title', 'Filtro Contas a Pagar');
	}

	private function validaInArray($ct, $contas){
		foreach($contas as $c){
			if($c->id == $ct->id) return true;
		}
		return false;
	}

	public function salvarParcela(Request $request){
		$parcela = $request->parcela;

		$valorParcela = str_replace(",", ".", $parcela['valor_parcela']);
		$valorParcela = str_replace(" ", "", $valorParcela);

		$categoria = CategoriaConta::
		where('empresa_id', $this->empresa_id)
		->where('tipo', 'pagar')
		->first();

		$result = ContaPagar::create([
			'compra_id' => $parcela['compra_id'],
			'data_vencimento' => $this->parseDate($parcela['vencimento']),
			'data_pagamento' => $this->parseDate($parcela['vencimento']),
			'valor_integral' => $valorParcela,
			'valor_pago' => 0,
			'status' => false,
			'referencia' => $parcela['referencia'],
			'categoria_id' => $categoria->id,
			'empresa_id' => $this->empresa_id
		]);
		echo json_encode($parcela);
	}

	public function save(Request $request){
		// $parcelas = json_decode($request->parcelas);
		// echo "<pre>";
		// print_r($parcelas);
		// echo "</pre>";
		if(strlen($request->recorrencia) == 5){
			$valid = $this->validaRecorrencia($request->recorrencia);
			if(!$valid){
				session()->flash('mensagem_erro', 'Valor recorrente inválido!');
				return redirect('/contasPagar/new');
			}
		}

		$request->merge([
			'filial_id' => $request->filial_id == -1 ? null : $request->filial_id
		]);

		$this->_validate($request);
		$parcelas = json_decode($request->parcelas);
		
		$result = ContaPagar::create([
			'compra_id' => null,
			'data_vencimento' => $this->parseDate($request->vencimento),
			'data_pagamento' => $this->parseDate($request->vencimento),
			'valor_integral' => str_replace(",", ".", $request->valor),
			'valor_pago' => $request->status ? __replace($request->valor_pago) : 0,
			'status' => $request->status ? true : false,
			'referencia' => $request->referencia . (sizeof($parcelas) > 0 ? " - parcela 1" . "/".(sizeof($parcelas)+1) : ""),
			'observacao' => $request->observacao ?? "",
			'tipo_pagamento' => $request->tipo_pagamento ?? '',
			'numero_nota_fiscal' => $request->numero_nota_fiscal ?? 0,
			'fornecedor_id' => $request->fornecedor_id,
			'categoria_id' => $request->categoria_id,
			'empresa_id' => $this->empresa_id,
			'filial_id' => $request->filial_id
		]);
		

		if(sizeof($parcelas) > 0){

			foreach($parcelas as $key => $p){

				$result = ContaPagar::create([
					'compra_id' => null,
					'data_vencimento' => $p->vencimento,
					'data_pagamento' => $p->vencimento,
					'valor_integral' => str_replace(",", ".", $p->valor),
					'valor_pago' => $request->valor_pago ? __replace($request->valor_pago) : 0,
					'status' => $request->status ? true : false,
					'tipo_pagamento' => $request->tipo_pagamento ?? '',
					'numero_nota_fiscal' => $request->numero_nota_fiscal ?? 0,
					'fornecedor_id' => $request->fornecedor_id,
					'referencia' => $request->referencia . " - parcela " .($key+2) . "/".(sizeof($parcelas)+1),
					'categoria_id' => $request->categoria_id,
					'empresa_id' => $this->empresa_id
				]);
			}
		}

		session()->flash('mensagem_sucesso', 'Registro inserido!');

		return redirect('/contasPagar');
	}

	public function update(Request $request){


		$this->_validate($request);
		$conta = ContaPagar::
		where('id', $request->id)
		->where('empresa_id', $this->empresa_id)
		->first();

		$request->merge([
			'filial_id' => $request->filial_id == -1 ? null : $request->filial_id
		]);

		$conta->data_vencimento = $this->parseDate($request->vencimento);
		$conta->referencia = $request->referencia;
		$conta->observacao = $request->observacao ?? "";
		$conta->valor_integral = str_replace(",", ".", $request->valor);
		$conta->categoria_id = $request->categoria_id;
		$conta->tipo_pagamento = $request->tipo_pagamento ?? '';
		$conta->numero_nota_fiscal = $request->numero_nota_fiscal ?? 0;
		$conta->fornecedor_id = $request->fornecedor_id;
		$conta->filial_id = $request->filial_id;

		$result = $conta->save();

		if($result){

			session()->flash('mensagem_sucesso', 'Registro editado!');
		}else{

			session()->flash('mensagem_erro', 'Ocorreu um erro!');
		}

		return redirect('/contasPagar');

	}

	private function calculaRecorrencia($recorrencia){
		if(strlen($recorrencia) == 5){
			$dataAtual = date("Y-m");
			$dif = strtotime($this->parseRecorrencia($recorrencia)) - strtotime($dataAtual);

			$meses = floor($dif / (60 * 60 * 24 * 30));

			return $meses;
		}
		return 0;
	}

	public function validaRecorrencia($rec){
		$mesAutal = date('m');
		$anoAtual = date('y');
		$temp = explode("/", $rec);
		if($anoAtual > $temp[1]) return false;
		if((int)$temp[0] <= $mesAutal && $anoAtual == $temp[1]) return false;

		return true;
	}

	private function _validate(Request $request){
		$rules = [
			'fornecedor_id' => 'required',
			'referencia' => 'required',
			'valor' => 'required',
			'observacao' => 'max:100',
			'vencimento' => 'required',
		];

		$messages = [
			'referencia.required' => 'O campo referencia é obrigatório.',
			'observacao.max' => 'Máximo de 100 caracteres.',
			'fornecedor_id.required' => 'O campo fornecedor é obrigatório.',
			'valor.required' => 'O campo valor é obrigatório.',
			'vencimento.required' => 'O campo vencimento é obrigatório.'
		];
		$this->validate($request, $rules, $messages);
	}

	public function new(){
		$categorias = CategoriaConta::
		where('empresa_id', $this->empresa_id)
		->where('tipo', 'pagar')
		->orderBy('nome')
		->get();

		$fornecedores = Fornecedor::
		where('empresa_id', $this->empresa_id)
		->get();

		$config = ConfigNota::
		where('empresa_id', $this->empresa_id)
		->first();

		return view('contaPagar/register')
		->with('categorias', $categorias)
		->with('fornecedores', $fornecedores)
		->with('config', $config)
		->with('title', 'Cadastrar Contas a Pagar');
	}

	public function edit($id){
		$categorias = CategoriaConta::
		where('empresa_id', $this->empresa_id)
		->where('tipo', 'pagar')
		->orderBy('nome')
		->get();

		$conta = ContaPagar::
		where('id', $id)
		->where('empresa_id', $this->empresa_id)
		->first();

		$fornecedores = Fornecedor::
		where('empresa_id', $this->empresa_id)
		->get();

		if(valida_objeto($conta)){

			return view('contaPagar/register')
			->with('conta', $conta)
			->with('fornecedores', $fornecedores)
			->with('categorias', $categorias)
			->with('title', 'Editar Contas a Pagar');
		}else{
			return redirect('/403');
		}
	}

	public function pagar($id){
		$categorias = CategoriaConta::
		where('empresa_id', $this->empresa_id)
		->where('tipo', 'pagar')
		->get();

		$conta = ContaPagar::
		where('id', $id)
		->first();

		if(valida_objeto($conta)){
			return view('contaPagar/pagar')
			->with('conta', $conta)
			->with('categorias', $categorias)
			->with('title', 'Pagar Conta');
		}else{
			return redirect('/403');
		}
	}

	public function estorno($id){

		$conta = ContaPagar::findOrFail($id);

		if(valida_objeto($conta)){
			return view('contaPagar/estorno')
			->with('conta', $conta)
			->with('title', 'Estornar Conta');
		}else{
			return redirect('/403');
		}
	}

	public function estornoConta(Request $request){
		$conta = ContaPagar::findOrFail($request->id);

		try{
			$conta->status = false;
			$conta->estorno = true;
			$conta->motivo_estorno = $request->motivo;
			$conta->save();
			session()->flash('mensagem_sucesso', 'Conta estornada!');

			$rota = __getRedirect($this->empresa_id, 'contas_pagar');
			if($rota != ""){
				return redirect($rota);
			}
		}catch(\Exception $e){
			session()->flash('mensagem_erro', 'Algo deu errado: ' . $e->getMessage());

		}
		return redirect('/contasPagar');
	}

	public function pagarConta(Request $request){
		$conta = ContaPagar::
		where('id', $request->id)
		->first();

		$valor = str_replace(".", "", $request->valor);
		$valor = str_replace(",", ".", $valor);

		$conta->status = true;
		$conta->tipo_pagamento = $request->tipo_pagamento;
		$conta->valor_pago = $valor;
		$dtPag = \Carbon\Carbon::parse(str_replace("/", "-", $request->data_pagamento))->format('Y-m-d');
		$conta->data_pagamento = $dtPag;

		$result = $conta->save();
		if($result){
			session()->flash('mensagem_sucesso', 'Conta paga!');
		}else{

			session()->flash('mensagem_erro', 'Erro!');
		}

		$rota = __getRedirect($this->empresa_id, 'contas_pagar');
		if($rota != ""){
			return redirect($rota);
		}
		return redirect('/contasPagar');
	}

	public function delete($id){
		$conta = ContaPagar
		::where('id', $id)
		->first();
		if(valida_objeto($conta)){
			if($conta->delete()){

				session()->flash('mensagem_sucesso', 'Registro removido!');
			}else{

				session()->flash('mensagem_erro', 'Erro!');
			}
			return redirect('/contasPagar');
		}else{
			return redirect('/403');
		}
	}

	private function parseDate($date, $plusDay = false){
		if($plusDay == false)
			return date('Y-m-d', strtotime(str_replace("/", "-", $date)));
		else
			return date('Y-m-d', strtotime("+1 day",strtotime(str_replace("/", "-", $date))));
	}

	private function parseRecorrencia($rec){
		$temp = explode("/", $rec);
		$rec = "01/".$temp[0]."/20".$temp[1];
		//echo $rec;
		return date('Y-m', strtotime(str_replace("/", "-", $rec)));
	}

	public function relatorio(Request $request){
		$dataInicial = $request->data_inicial;
		$dataFinal = $request->data_final;
		$fornecedorId = $request->fornecedorId;
		$status = $request->status;
		$filial_id = $request->filial_id;

		$contas = [];
		$permissaoAcesso = __getLocaisUsarioLogado();
		
		$c = ContaPagar::
		select('conta_pagars.*')
		->where(function($query) use ($permissaoAcesso){
			if($permissaoAcesso != null){
				foreach ($permissaoAcesso as $value) {
					if($value == -1){
						$value = null;	
					} 
					$query->orWhere('conta_pagars.filial_id', $value);
				}
			}
		})
		->when($filial_id, function ($query) use ($filial_id) {
			$filial_id = $filial_id == -1 ? null : $filial_id;
			return $query->where('conta_pagars.filial_id', $filial_id);
		});
		if($fornecedorId != "null"){
			// $c->join('fornecedors', 'fornecedors.id' , '=', 'conta_pagars.fornecedor_id')
			// ->where('fornecedors.razao_social', 'LIKE', "%$fornecedor%");

			$c->where('fornecedor_id', $fornecedorId);
		}
		if($dataInicial && $dataFinal){
			if($request->tipo_filtro_data == 1){
				$c->whereBetween('conta_pagars.data_vencimento', 
					[
						$this->parseDate($dataInicial),
						$this->parseDate($dataFinal)
					]
				);
			}if($request->tipo_filtro_data == 2){
				$c->whereBetween('conta_pagars.created_at', 
					[
						$this->parseDate($dataInicial),
						$this->parseDate($dataFinal, true)
					]
				);
			}else{
				$c->whereBetween('conta_pagars.data_pagamento', 
					[
						$this->parseDate($dataInicial),
						$this->parseDate($dataFinal, true)
					]
				);
			}
		}
		if($status != 'todos'){
			if($status == 'pago'){
				$c->where('status', true);
			} else if($status == 'pendente'){
				$c->where('status', false);
			}else if($status == 'vencido'){
				$c->where('status', false)
				->whereDate('data_vencimento', '<=', date('Y-m-d'));
			}
		}
		if($request->tipo_filtro_data == 3){
			$c->where('status', true);
		}
		if($request->categoria != 'todos'){
			$c->where('categoria_id', $request->categoria);
		}
		if($request->tipo_pagamento){
			$c->where('tipo_pagamento', $request->tipo_pagamento);
		}
		$c->where('conta_pagars.empresa_id', $this->empresa_id);

		if($request->tipo_filtro_data == 1){
			$c->orderBy('conta_pagars.data_vencimento', 'asc');
		}

		if($request->numero_nota_fiscal){
			$c->where('conta_pagars.numero_nota_fiscal', $request->numero_nota_fiscal);
		}
		$temp = $c->get();
		foreach($temp as $t){
			array_push($contas, $t);
		}

		$c = ContaPagar::
		select('conta_pagars.*')
		->where(function($query) use ($permissaoAcesso){
			if($permissaoAcesso != null){
				foreach ($permissaoAcesso as $value) {
					if($value == -1){
						$value = null;	
					} 
					$query->orWhere('conta_pagars.filial_id', $value);
				}
			}
		})
		->when($filial_id, function ($query) use ($filial_id) {
			$filial_id = $filial_id == -1 ? null : $filial_id;
			return $query->where('conta_pagars.filial_id', $filial_id);
		});
		
		if($fornecedorId != "null"){
			// $c->join('compras', 'compras.id' , '=', 'conta_pagars.compra_id')
			// ->join('fornecedors', 'fornecedors.id' , '=', 'compras.fornecedor_id')
			// ->where('fornecedors.razao_social', 'LIKE', "%$fornecedor%");

			$c->join('compras', 'compras.id' , '=', 'conta_pagars.compra_id')
			->where('compras.fornecedor_id', $fornecedorId);
		}
		if($dataInicial && $dataFinal){
			if($request->tipo_filtro_data == 1){
				$c->whereBetween('conta_pagars.data_vencimento', 
					[
						$this->parseDate($dataInicial),
						$this->parseDate($dataFinal)
					]
				);
			}if($request->tipo_filtro_data == 2){
				$c->whereBetween('conta_pagars.created_at', 
					[
						$this->parseDate($dataInicial),
						$this->parseDate($dataFinal, true)
					]
				);
			}else{
				$c->whereBetween('conta_pagars.data_pagamento', 
					[
						$this->parseDate($dataInicial),
						$this->parseDate($dataFinal, true)
					]
				);
			}
		}
		if($status != 'todos'){
			if($status == 'pago'){
				$c->where('status', true);
			} else if($status == 'pendente'){
				$c->where('status', false);
			}else if($status == 'vencido'){
				$c->where('status', false)
				->whereDate('data_vencimento', '<=', date('Y-m-d'));
			}
		}
		if($request->tipo_filtro_data == 3){
			$c->where('status', true);
		}
		if($request->categoria != 'todos'){
			$c->where('categoria_id', $request->categoria);
		}
		if($request->tipo_pagamento){
			$c->where('tipo_pagamento', $request->tipo_pagamento);
		}
		if($request->numero_nota_fiscal){
			$c->where('conta_pagars.numero_nota_fiscal', $request->numero_nota_fiscal);
		}
		$c->where('conta_pagars.empresa_id', $this->empresa_id);
		$temp = $c->get();
		foreach($temp as $t){
			if(!$this->validaInArray($t, $contas)){
				array_push($contas, $t);
			}
		}


		$p = view('relatorios/relatorio_contas_pagar')
		->with('data_inicial', $request->data_inicial)
		->with('data_final', $request->data_final)
		->with('contas', $contas);

		// return $p;

		$domPdf = new Dompdf(["enable_remote" => true]);
		$domPdf->loadHtml($p);

		$pdf = ob_get_clean();

		$domPdf->setPaper("A4");
		$domPdf->render();
		$domPdf->stream("Relatório Contas a Pagar.pdf", array("Attachment" => false));

	}

	public function pagarMultiplos($ids){
		$ids = explode(",", $ids);
		foreach($ids as $id){
			$conta = ContaPagar::find($id);
			if($conta){
				$conta->status = true;
				$conta->valor_pago = $conta->valor_integral;
				$conta->data_pagamento = date('Y-m-d H:i:s');
				$conta->save();
			}
		}
		session()->flash('mensagem_sucesso', 'Conta(s) paga(s)!');
		return redirect()->back();
	}

}
