<?php

use Illuminate\Support\Facades\Schema;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Database\Migrations\Migration;

class CreateOrdemServicoTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('ordem_servicos', function (Blueprint $table) {
            $table->increments('id');

            $table->integer('empresa_id')->unsigned();
            $table->foreign('empresa_id')->references('id')
            ->on('empresas')->onDelete('cascade');

            $table->integer('cliente_id')->unsigned();
            $table->foreign('cliente_id')->references('id')
            ->on('clientes')->onDelete('cascade');

            $table->integer('numero_sequencial')->deafult(0);

            $table->integer('usuario_id')->unsigned();
            $table->foreign('usuario_id')->references('id')
            ->on('usuarios')->onDelete('cascade');

            $table->string('estado', 2)->default("pd");

            $table->string('descricao');
            $table->string('forma_pagamento', 30)->nullable();
            $table->decimal('valor', 10,2)->default(0);
            $table->timestamp('data_registro')->useCurrent();
            $table->date('data_prevista_finalizacao')->default("1981-01-01");
            $table->integer('NfNumero')->default(0);

            $table->decimal('desconto', 10,2)->nullable();
            $table->decimal('acrescimo', 10,2)->nullable();
            $table->string('observacao', 100)->nullable();

            $table->integer('venda_id')->default(0);
            $table->integer('nfse_id')->default(0);

            // alter table ordem_servicos add column desconto decimal(10,2) default null;
            // alter table ordem_servicos add column acrescimo decimal(10,2) default null;
            // alter table ordem_servicos add column observacao varchar(100) default null;
            // alter table ordem_servicos modify column forma_pagamento varchar(30) default null;

            // alter table ordem_servicos add column venda_id integer default 0;
            // alter table ordem_servicos add column nfse_id integer default 0;
            // alter table ordem_servicos add column numero_sequencial integer default 0
            
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('ordem_servicos');
    }
}
