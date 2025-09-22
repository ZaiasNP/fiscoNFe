@extends('default.layout')
@section('content')
<div class="card card-custom gutter-b">
	<input type="hidden" id="pass" value="{{ $config->senha_remover ?? '' }}">
	<div class="card-body @if(getenv('ANIMACAO')) animate__animated @endif animate__backInLeft">
		<div class="col-sm-12 col-lg-12 col-md-12 col-xl-12">
			<div class="card card-custom gutter-b example example-compact">
				<div class="card-body">

					<div class="col-xl-12">
						<form class="row" method="post" action="/transferencia/set">
							@csrf
							<div class="form-group validated col-sm-6 col-lg-6 col-12 col-sm-12">
								<label class="col-form-label">Produto</label>
								<div class="input-group">

									<div class="input-group-prepend">
										<span class="input-group-text" id="focus-codigo">
											<li class="la la-search"></li>
										</span>
									</div>


									<select required class="form-control select2 produto-search select-search" style="width: 90%" id="kt_select2_1" name="produto">
										<option value="">Digite para buscar o produto</option>
									</select>

								</div>
							</div>

							<div class="form-group validated col-sm-2 col-lg-2 col-5 col-sm-5">
								<div class="">
									<label class="col-form-label">Quantidade</label>
									<input required id="quantidade" placeholder="QTD" type="text" class="form-control" name="quantidade">
								</div>
							</div>

							{!! __view_locais_select_transfencia("Origem", 'saida') !!}

							{!! __view_locais_select_transfencia("Destino", 'entrada') !!}

							<div class="form-group validated col-sm-2 col-lg-2 col-5 col-sm-5">
								<div class="">
									<br>
									<br>
									<button class="btn btn-danger">Salvar Transferencia</button>
								</div>
							</div>
						</form>
					</div>

				</div>

			</div>
			<a class="btn btn-info" href="/transferencia/list">
				<i class="la la-refresh"></i>
				Ver histórico de transferencias
			</a>

		</div>
	</div>
</div>

@endsection

@section('javascript')
<script type="text/javascript">

	$(function(){
		setTimeout(() => {
			$("#kt_select2_1").select2({
				minimumInputLength: 2,
				language: "pt-BR",
				placeholder: "Digite para buscar o produto",
				width: "90%",
				ajax: {
					cache: true,
					url: path + 'produtos/autocomplete',
					dataType: "json",
					data: function(params) {
						console.clear()
						var query = {
							pesquisa: params.term,
						};
						return query;
					},
					processResults: function(response) {
						console.log("response", response)
						var results = [];

						$.each(response, function(i, v) {
							var o = {};
							o.id = v.id;

							o.text = v.nome + (v.grade ? " "+v.str_grade : "") + " | R$ " + parseFloat(v.valor_venda).toFixed(2).replace(".", ",")
							+ (v.referencia != "" ? " - Ref: " + v.referencia: "");
							o.value = v.id;
							results.push(o);
						});
						return {
							results: results
						};
					}
				}
			});

			$('.select2-selection__arrow').addClass('select2-selection__arroww')
			$('.select2-selection__arrow').removeClass('select2-selection__arrow')

		}, 200);
	});
</script>
@endsection
