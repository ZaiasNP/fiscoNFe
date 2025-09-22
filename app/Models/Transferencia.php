<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Transferencia extends Model
{
    use HasFactory;

    protected $fillable = [
        'empresa_id', 'filial_saida_id', 'filial_entrada_id', 'produto_id', 'quantidade', 'usuario_id'
    ];

    public function filial_saida(){
        return $this->belongsTo(Filial::class, 'filial_saida_id');
    }

    public function filial_entrada(){
        return $this->belongsTo(Filial::class, 'filial_entrada_id');
    }

    public function produto(){
        return $this->belongsTo(Produto::class, 'produto_id');
    }

    public function usuario(){
        return $this->belongsTo(Usuario::class, 'usuario_id');
    }

}
