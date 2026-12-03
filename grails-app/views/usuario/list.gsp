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
    var ceu, pfu;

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

    function deleteUsuario(id, nombre){
        bootbox.confirm({
            message: "<i class='fa fa-2x fa-trash text-danger'></i> <b style='font-size: 14px'>  Está seguro que desea borrar el usuario: </b> " +  nombre  + " ?",
            buttons: {
                confirm: {
                    label: '<i class="fa fa-trash"></i> Borrar',
                    className: 'btn-danger'
                },
                cancel: {
                    label: '<i class="fa fa-times"></i> Cancelar',
                    className: 'btn-info'
                }
            },
            callback: function (result) {
                if(result){
                    var l = cargarLoader("Borrando...")
                    $.ajax({
                        type: 'POST',
                        url: '${createLink(controller: 'usuario', action: 'delete_ajax')}',
                        data:{
                            id: id
                        },
                        success: function (msg) {
                            cerrarLoader(l);
                            var parts = msg.split("_");
                            if(parts[0] === 'ok'){
                                resultado(parts[1],"success");
                                cargarTablaUsuarios()
                            }else{
                                resultado(parts[1], 'error')
                            }
                        }
                    });
                }
            }
        });
    }

    function verUsuario(id, nombre) {
        $.ajax({
            type: "POST",
            url: "${createLink(controller: 'usuario', action:'show_ajax')}",
            data: {
                id: id
            },
            success: function (msg) {
                var va = bootbox.dialog({
                    id: "dlgVerSeccion",
                    title: "<i class='fa fa-edit text-bg-success'></i> Usuario: " + nombre,
                    closeButton: false,
                    message: msg,
                    buttons: {
                        cancelar: {
                            label: "<i class='fa fa-times'></i>  Cancelar",
                            className: "btn-info",
                            callback: function () {
                            }
                        }
                    } //buttons
                }); //dialog
            } //success
        }); //ajax
    }

    function perfiles(id, nombre) {
        $.ajax({
            type: "POST",
            url: "${createLink(controller: 'usuario', action:'perfiles_ajax')}",
            data: {
                id: id
            },
            success: function (msg) {
                pfu = bootbox.dialog({
                    id: "dlgPerfilesUsuario",
                    title: '<i class="fa fa-user-gear text-bg-success"></i> Perfiles del usuario: ' + nombre,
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
                                return guardarPerfiles();
                            }
                        }
                    } //buttons
                }); //dialog
            } //success
        }); //ajax
    }

    function guardarPerfiles(){
        var $form = $("#frmPerfiles");
        // var data = $form.serialize();
        var formData = new FormData($form[0]);
            var l = cargarLoader("Guardando...")
            $.ajax({
                type: 'POST',
                url: "${createLink(controller: 'usuario', action: 'savePerfiles_ajax')}",
                // data: data,
                data: formData,
                processData: false,   // ← NO procesar el FormData
                contentType: false,   // ← NO establecer Content-Type
                success: function (msg) {
                    cerrarLoader(l);
                    var parts = msg.split("_");
                    if (parts[0] === 'ok') {
                        resultado(parts[1], "success");
                        cerrarPerfiles();
                    } else {
                        resultado(parts[1], "error");
                    }
                }
            });
        return false
    }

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

    function cerrarPerfiles(){
        pfu.modal("hide")
    }

</script>
</body>
</html>
