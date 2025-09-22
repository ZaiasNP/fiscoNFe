$(".btn-delete").on("click", function(e) {
    e.preventDefault();
    var form = $(this)
    .parents("form")
    .attr("id");
    swal({
        title: "Você está certo?",
        text:
        "Uma vez deletado, você não poderá recuperar esse item novamente!",
        icon: "warning",
        buttons: true,
        buttons: ["Cancelar", "Excluir"],
        dangerMode: true
    }).then(isConfirm => {
        if (isConfirm) {
            document.getElementById(form).submit();
        } else {
            swal("Este item está salvo!");
        }
    });
});

$(function () {
    getAlertasSuper()
})

function getAlertasSuper(){
    $.get(path + 'alertas/all')
    .done((data) => {

        if(data.size > 0){
            $('.notifica-super').removeClass('d-none')
            $('.notifica-rows').html(data.view)
        }
    })
    .fail((err) => {
        console.log(err)
    })
}



