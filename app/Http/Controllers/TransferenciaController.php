<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Filial;
use App\Models\Estoque;
use App\Models\Transferencia;
use App\Helpers\StockMove;
use DB;
use App\Prints\ComprovanteTransferencia;

class TransferenciaController extends Controller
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

        $filiais = Filial::where('empresa_id', $this->empresa_id)
        ->where('status',1)->get();

        if(sizeof($filiais) == 0){
            session()->flash('mensagem_erro', 'É necessário ter ao menos uma filial ativa!');
            return redirect()->back();
        }

        return view('transferencias.index', compact('filiais'))
        ->with('title', 'Transferência de estoque');
    }

    public function set(Request $request){
        $entrada = $request->entrada;
        $saida = $request->saida;
        $produto = $request->produto;
        $quantidade = __replace($request->quantidade);

        if($entrada == $saida){
            session()->flash('mensagem_erro', 'Selecione corretamente os locais!');
            return redirect()->back();
        }

        $estoqueAtual = Estoque
        ::where('produto_id', $produto)
        ->when($saida != -1, function ($query) use ($saida) {
            return $query->where('filial_id', $saida);
        })
        ->first();

        if($estoqueAtual == null || $estoqueAtual->quantidade < $quantidade){
            session()->flash('mensagem_erro', 'Estoque insuficiente!');
            return redirect()->back();
        }

        $p = $estoqueAtual->produto;
        $locais = json_decode($p->locais);
        array_push($locais, $entrada);

        if(!in_array($entrada, $locais)){
            array_push($locais, $entrada);
        }
        $p->locais = $locais;
        $p->save();
        
        try{
            DB::transaction(function () use ($request) {

                $entrada = $request->entrada;
                $saida = $request->saida;
                $produto = $request->produto;
                $quantidade = __replace($request->quantidade);

                $stockMove = new StockMove();

                $stockMove->downStock($produto, $quantidade, $saida);
                $stockMove->pluStock($produto, $quantidade, -1, $entrada);

                $entrada = $request->entrada > 0 ? $request->entrada : null;
                $saida = $request->saida > 0 ? $request->saida : null;
                Transferencia::create([
                    'empresa_id' => $this->empresa_id,
                    'filial_saida_id' => $saida,
                    'filial_entrada_id' => $entrada,
                    'produto_id' => $produto,
                    'quantidade' => $quantidade,
                    'usuario_id' => get_id_user()
                ]);
            });
            session()->flash("mensagem_sucesso", "Transferência realizada!");

        }catch(\Exception $e){
            __saveError($e, $this->empresa_id);
            session()->flash("mensagem_erro", "Algo deu errado: " . $e->getMessage());
        }

        return redirect()->back();

    }

    public function list(){
        $data = Transferencia::where('empresa_id', $this->empresa_id)
        ->orderBy('id', 'desc')
        ->paginate(50);

        return view('transferencias.list', compact('data'))
        ->with('links', 1)
        ->with('title', 'Lista de transferências');
    }

    public function search(Request $request){
        $pesquisa = $request->pesquisa;
        $data = Transferencia::where('transferencias.empresa_id', $this->empresa_id)
        ->select('transferencias.*')
        ->orderBy('id', 'desc')
        ->join('produtos', 'produtos.id', '=', 'transferencias.produto_id')
        ->when($pesquisa, function ($query) use ($pesquisa) {
            return $query->where('produtos.nome', 'like', "%$pesquisa%");
        })
        ->get();

        return view('transferencias.list', compact('data'))
        ->with('pesquisa', $pesquisa)
        ->with('title', 'Lista de transferências');
    }

    public function print($id){
        $item = Transferencia::findOrFail($id);

        $cupom = new ComprovanteTransferencia($item);
        $cupom->monta();
        $pdf = $cupom->render();

        return response($pdf)
        ->header('Content-Type', 'application/pdf');

    }
}
