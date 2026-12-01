<html>
<head>
    <meta name="layout" content="main">
    <title>Lista de Usuarios</title>
</head>
<body>

<div class="d-flex justify-content-center mb-3 mt-3">
    <div class="btn-toolbar" role="toolbar">
        <div class="btn-group" role="group">
            <g:link controller="seccion" action="list"
                    class="btn ${controllerName == 'seccion' ? 'btn-primary' : 'btn-outline-primary'}"
                    style="margin-right: 2px;">
                <i class="bi bi-folder"></i> Secciones
            </g:link>
            <g:link controller="articulo" action="list"
                    class="btn ${controllerName == 'articulo' ? 'btn-primary' : 'btn-outline-primary'}"
                    style="margin-right: 2px;">
                <i class="bi bi-file-earmark-text"></i> Artículos
            </g:link>
            <g:link controller="usuario" action="list"
                    class="btn ${controllerName == 'usuario' ? 'btn-primary' : 'btn-outline-primary'}"
                    style="margin-right: 2px;">
                <i class="bi bi-person"></i> Usuarios
            </g:link>
        </div>
    </div>
</div>

<div class="d-flex justify-content-center mb-3 mt-3">
    <div class="btn-group col-md-2 ms-4">
        <button type="button" class="btn btn-primary"
                onclick="editarCrearUsuario()" title="Crear nuevo usuario">
            <i class="fa fa-file-text"></i> Crear Usuario
        </button>
    </div>
</div>

<div class="justify-content-center mb-3 mt-3" id="divUsuarios">

</div>

<script type="text/javascript">
    var ceu;

    cargarTablaUsuarios();

    function editarCrearUsuario(id, nombre) {
        var titulo = nombre ? ('<i class="fa fa-edit text-bg-success"></i>  Usuario: ' + nombre) : ('<i class="fa fa-file text-success"></i>  Nuevo usuario ')
        $.ajax({
            type: "POST",
            url: "${createLink(controller: 'usuario', action:'form_ajax')}",
            data: {
                id: id
            },
            success: function (msg) {
                ceu = bootbox.dialog({
                    id: "dlgCreateEditUsuario",
                    title: titulo,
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
                                return guardarUsuario();
                            }
                        }
                    } //buttons
                }); //dialog
            } //success
        }); //ajax
    }

    function guardarUsuario(){
        var $form = $("#frmUsuario");
        var data = $form.serialize();
        if ($form.valid()) {
            var l = cargarLoader("Guardando...")
            $.ajax({
                type: 'POST',
                url: "${createLink(controller: 'usuario', action: 'save_ajax')}",
                data: data,
                success: function (msg) {
                    cerrarLoader(l);
                    var parts = msg.split("_");
                    if (parts[0] === 'ok') {
                        resultado(parts[1], "success");
                        cerrarEditarUsuario();
                        cargarTablaUsuarios();
                    } else {
                        resultado(parts[1], "error");
                    }
                }
            });
        }
        return false
    }

    %{--    function deleteRow(itemId) {--}%
    %{--        bootbox.dialog({--}%
    %{--            title   : "Alerta",--}%
    %{--            message : "<i class='fa fa-trash-o fa-3x pull-left text-danger text-shadow'></i><p>¿Está seguro que desea eliminar el Articulo seleccionado? Esta acción no se puede deshacer.</p>",--}%
    %{--            buttons : {--}%
    %{--                cancelar : {--}%
    %{--                    label     : "Cancelar",--}%
    %{--                    className : "btn-primary",--}%
    %{--                    callback  : function () {--}%
    %{--                    }--}%
    %{--                },--}%
    %{--                eliminar : {--}%
    %{--                    label     : "<i class='fa fa-trash-o'></i> Eliminar",--}%
    %{--                    className : "btn-danger",--}%
    %{--                    callback  : function () {--}%
    %{--                        $.ajax({--}%
    %{--                            type    : "POST",--}%
    %{--                            url     : '${createLink(action:'delete_ajax')}',--}%
    %{--                            data    : {--}%
    %{--                                id : itemId--}%
    %{--                            },--}%
    %{--                            success : function (msg) {--}%
    %{--                                var parts = msg.split("_");--}%
    %{--                                log(parts[1], parts[0] === "OK" ? "success" : "error"); // log(msg, type, title, hide)--}%
    %{--                                if (parts[0] === "OK") {--}%
    %{--                                    location.reload();--}%
    %{--                                }--}%
    %{--                            }--}%
    %{--                        });--}%
    %{--                    }--}%
    %{--                }--}%
    %{--            }--}%
    %{--        });--}%
    %{--    }--}%

    function cargarTablaUsuarios() {
        $.ajax({
            type: "POST",
            url: "${createLink(controller: 'usuario' ,action:'tablaUsuarios_ajax')}",
            data: {
            },
            success: function (msg) {
                $("#divUsuarios").html(msg)
            } //success
        }); //ajax
    }

    function cerrarEditarUsuario(){
        ceu.modal("hide")
    }

</script>
</body>
</html>
