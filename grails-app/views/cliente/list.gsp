<html>
<head>
    <meta name="layout" content="main">
    <title>Lista de Clientes</title>
</head>
<body>

<ui:toolbar/>

<div class="d-flex justify-content-center mb-3 mt-3">
    <div class="btn-group col-md-2 ms-4">
        <button type="button" class="btn btn-primary"
                onclick="editarCliente(null, '${se?.titulo}')" title="Crear nuevo cliente">
            <i class="fa fa-file-text"></i> Crear Cliente
        </button>
    </div>
</div>

<div class="justify-content-center mb-3 mt-3" id="divClientes">

</div>

<script type="text/javascript">
    var ec;

    cargarTablaClientes();

    function editarCliente(id, nombre) {
        var titulo = nombre ? ('<i class="fa fa-edit text-bg-success"></i>  Cliente: ' + nombre) : ('<i class="fa fa-file text-success"></i>  Nuevo cliente ')
        $.ajax({
            type: "POST",
            url: "${createLink(controller: 'cliente', action:'form_ajax')}",
            data: {
                id: id
            },
            success: function (msg) {
                ec = bootbox.dialog({
                    id: "dlgCreateEditCliente",
                    title: titulo,
                    // className: 'modal-xl',
                    closeButton: false,
                    message: msg,
                    buttons: {
                        cancelar: {
                            label: "<i class='fa fa-times'></i>  Cancelar",
                            className: "btn-info",
                            callback: function () {
                            }
                        },
                        guardar: {
                            label: "<i class='fa fa-save'></i>  Guardar",
                            className: "btn-success",
                            callback: function () {
                                return guardarCliente();
                            }
                        }
                    } //buttons
                }); //dialog
            } //success
        }); //ajax
    }

    function guardarCliente(){
        var $form = $("#frmCliente");
        var data = $form.serialize();
        if ($form.valid()) {
            var l = cargarLoader("Guardando...")
            $.ajax({
                type: 'POST',
                url: "${createLink(controller: 'cliente', action: 'guardarCliente_ajax')}",
                data: data,
                success: function (msg) {
                    cerrarLoader(l);
                    var parts = msg.split("_");
                    if (parts[0] === 'ok') {
                        resultado(parts[1], "success");
                        cerrarEditarCliente();
                        cargarTablaClientes();
                    } else {
                        resultado(parts[1], "error");
                    }
                }
            });
        }
        return false
    }

    function cerrarEditarCliente(){
        ec.modal("hide");
    }

    function cargarTablaClientes() {
        $.ajax({
            type: "POST",
            url: "${createLink(controller: 'cliente' ,action:'tablaClientes_ajax')}",
            data: {
            },
            success: function (msg) {
                $("#divClientes").html(msg)
            } //success
        }); //ajax
    }



</script>

</body>
</html>
