<?php

namespace App\Http\Controllers\Contador;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Empresa;
use App\Models\Cliente;
use App\Models\Fornecedor;
use App\Models\Produto;
use App\Models\Venda;
use App\Models\VendaCaixa;

class ContadorController extends Controller
{
    public function index(){

        return view('painel_contador.index')
        ->with('title', 'Pagina Inicial');
    }

    public function setEmpresa(Request $request){
        session()->forget('empresa_selecionada');
        $item = Empresa::findOrFail($request->empresa);

        $emp = [
            'empresa_id' => $item->id,
            'nome' => $item->nome,
            'documento' => $item->cnpj,
        ];
        session(['empresa_selecionada' => $emp]);
        session()->flash("mensagem_sucesso", "Empresa selecionada");
        return redirect()->back();
    }

    public function clientes(Request $request){
        $emp = session('empresa_selecionada');
        if($emp == null){
            session()->flash("mensagem_erro", "Selecione a empresa no menu superior!");
            return redirect('/contador');
        }
        $data = Cliente::where('empresa_id', $emp['empresa_id'])
        ->when(!empty($request->razao_social), function ($q) use ($request) {
            return $q->where('razao_social', 'LIKE', "%$request->razao_social%");
        })
        ->orderBy('razao_social', 'asc')
        ->paginate(40);

        return view('painel_contador.clientes', compact('data'))
        ->with('razao_social', $request->razao_social)
        ->with('title', 'Clientes');
    }

    public function fornecedores(Request $request){
        $emp = session('empresa_selecionada');
        if($emp == null){
            session()->flash("mensagem_erro", "Selecione a empresa no menu superior!");
            return redirect('/contador');
        }
        $data = Fornecedor::where('empresa_id', $emp['empresa_id'])
        ->when(!empty($request->razao_social), function ($q) use ($request) {
            return $q->where('razao_social', 'LIKE', "%$request->razao_social%");
        })
        ->orderBy('razao_social', 'asc')
        ->paginate(40);

        return view('painel_contador.fornecedores', compact('data'))
        ->with('razao_social', $request->razao_social)
        ->with('title', 'Fornecedores');
    }

    public function produtos(Request $request){
        $emp = session('empresa_selecionada');
        if($emp == null){
            session()->flash("mensagem_erro", "Selecione a empresa no menu superior!");
            return redirect('/contador');
        }
        $data = Produto::where('empresa_id', $emp['empresa_id'])
        ->when(!empty($request->nome), function ($q) use ($request) {
            return $q->where('nome', 'LIKE', "%$request->nome%");
        })
        ->when(!empty($request->cfop), function ($q) use ($request) {
            return $q->where('CFOP_saida_estadual', 'LIKE', "%$request->cfop%")
            ->orWhere('CFOP_saida_inter_estadual', 'LIKE', "%$request->cfop%");
        })
        ->orderBy('nome', 'asc')
        ->paginate(40);
        return view('painel_contador.produtos', compact('data'))
        ->with('nome', $request->nome)
        ->with('cfop', $request->cfop)
        ->with('title', 'Produtos');
    }

    public function vendas(Request $request){
        $data_inicio = $request->data_inicio;
        $data_fim = $request->data_fim;
        $estado = $request->estado;
        $emp = session('empresa_selecionada');
        if($emp == null){
            session()->flash("mensagem_erro", "Selecione a empresa no menu superior!");
            return redirect('/contador');
        }
        $data = Venda::where('vendas.empresa_id', $emp['empresa_id'])
        ->select('vendas.*')
        ->join('clientes', 'clientes.id', '=', 'vendas.cliente_id')
        ->when(!empty($request->cliente), function ($q) use ($request) {
            return $q->where('clientes.razao_social', 'LIKE', "%$request->cliente%");
        })
        ->when(!empty($data_inicio), function ($query) use ($data_inicio) {
            return $query->whereDate('vendas.created_at', '>=', $data_inicio);
        })
        ->when(!empty($data_fim), function ($query) use ($data_fim) {
            return $query->whereDate('vendas.created_at', '<=', $data_fim);
        })
        ->when($estado != '' && $estado != 'TODOS', function ($query) use ($estado) {
            return $query->where('vendas.estado', $estado);
        })
        ->orderBy('vendas.created_at', 'desc')
        ->paginate(40);

        return view('painel_contador.vendas', compact('data'))
        ->with('cliente', $request->cliente)
        ->with('data_inicio', $data_inicio)
        ->with('data_fim', $data_fim)
        ->with('estado', $estado)
        ->with('title', 'Vendas NFe');
    }

    public function downloadXmlNfe($id){
        $venda = Venda::findOrFail($id);
        if(file_exists(public_path('xml_nfe/').$venda->chave.'.xml')){

            return response()->download(public_path('xml_nfe/').$venda->chave.'.xml');
        }else{
            echo "Arquivo XML não encontrado!!";
        }

    }

    public function pdv(Request $request){
        $data_inicio = $request->data_inicio;
        $data_fim = $request->data_fim;
        $estado = $request->estado;
        $emp = session('empresa_selecionada');
        if($emp == null){
            session()->flash("mensagem_erro", "Selecione a empresa no menu superior!");
            return redirect('/contador');
        }
        $data = VendaCaixa::where('venda_caixas.empresa_id', $emp['empresa_id'])
        ->select('venda_caixas.*')
        ->when(!empty($request->cliente), function ($q) use ($request) {
            return $q->where('clientes.razao_social', 'LIKE', "%$request->cliente%")
            ->join('clientes', 'clientes.id', '=', 'venda_caixas.cliente_id');
        })
        ->when(!empty($data_inicio), function ($query) use ($data_inicio) {
            return $query->whereDate('venda_caixas.created_at', '>=', $data_inicio);
        })
        ->when(!empty($data_fim), function ($query) use ($data_fim) {
            return $query->whereDate('venda_caixas.created_at', '<=', $data_fim);
        })
        ->when($estado != '' && $estado != 'TODOS', function ($query) use ($estado) {
            return $query->where('venda_caixas.estado', $estado);
        })
        ->orderBy('venda_caixas.created_at', 'desc')
        ->paginate(40);

        return view('painel_contador.pdv', compact('data'))
        ->with('cliente', $request->cliente)
        ->with('data_inicio', $data_inicio)
        ->with('data_fim', $data_fim)
        ->with('estado', $estado)
        ->with('title', 'PDV NFCe');
    }

    public function downloadXmlPdv($id){
        $venda = VendaCaixa::findOrFail($id);
        if(file_exists(public_path('xml_nfce/').$venda->chave.'.xml')){
            return response()->download(public_path('xml_nfce/').$venda->chave.'.xml');
        }else{
            echo "Arquivo XML não encontrado!!";
        }

    }
}
