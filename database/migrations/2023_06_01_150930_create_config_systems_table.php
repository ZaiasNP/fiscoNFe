<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateConfigSystemsTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('config_systems', function (Blueprint $table) {
            $table->increments('id');

            $table->string('cor', 10);

            $table->string('mensagem_plano_indeterminado', 250)->nullable();
            $table->integer('inicio_mensagem_plano')->nullable();
            $table->integer('fim_mensagem_plano')->nullable();

            // alter table config_systems add column mensagem_plano_indeterminado varchar(255) default null;
            // alter table config_systems add column inicio_mensagem_plano integer default null;
            // alter table config_systems add column fim_mensagem_plano integer default null;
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
        Schema::dropIfExists('config_systems');
    }
}
