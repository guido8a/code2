<div class="mx-auto" style="width: 80%;">
    <div class="table-responsive" style="max-height: 600px; overflow-y: auto;">
        <table class="table table-hover align-middle mb-0" style="table-layout: fixed; width: 100%;">
            <thead class="table-dark sticky-top">
            <tr style="width: 100%">
                <th scope="col" style="width: 20%;">Nombre</th>
                <th scope="col" style="width: 25%;">Usuario</th>
                <th scope="col" style="width: 20%;">Email</th>
                <th scope="col" style="width: 10%;">Fecha</th>
                <th scope="col" style="width: 10%;">Estado</th>
                <th scope="col" style="width: 15%;" class="text-center">Acciones</th>
            </tr>
            </thead>
            <tbody>
            <g:each in="${usuarios}" var="usuario" status="i">
                <tr>
                    <td class="fw-bold text-muted">${usuario?.nombre}</td>
                    <td class="fw-semibold">${usuario.username}</td>
                    <td class="text-muted">${usuario.email}</td>
                    <td class="text-muted"><g:formatDate date="${usuario.dateCreated}" format="dd/MM/yyyy"/> </td>
                    <td style="text-align: center">
                        <g:if test="${usuario?.enabled}">
                            <span class="badge bg-success bg-opacity-10 text-success border border-success">
                                Activo
                            </span>
                        </g:if>
                        <g:else>
                            <span class="badge bg-warning bg-opacity-10 text-success border border-warning">
                                Inactivo
                            </span>
                        </g:else>
                    </td>
                    <td class="text-center">
                        <div class="btn-group btn-group-sm" role="group">
                            <button type="button" class="btn btn-primary"
                                    onclick="verUsuario(${usuario.id}, '${usuario?.nombre}')" title="Ver">
                                <i class="fa fa-search"></i>
                            </button>
                            <button type="button" class="btn btn-success"
                                    onclick="editarCrearUsuario(${usuario.id}, '${usuario?.nombre}')" title="Editar">
                                <i class="fa fa-edit"></i>
                            </button>
                            <button type="button" class="btn btn-danger"
                                    onclick="deleteUsuario(${usuario.id})" title="Eliminar">
                                <i class="fa fa-trash"></i>
                            </button>
                        </div>
                    </td>
                </tr>
            </g:each>
            <g:if test="${!usuarios}">
                <tr>
                    <td colspan="5" class="text-center text-muted py-4">
                        <i class="bi bi-person fs-3 d-block mb-2"></i>
                        No hay usuarios registrados.
                    </td>
                </tr>
            </g:if>
            </tbody>
        </table>
    </div>
</div>

<script type="text/javascript">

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

    %{--function deleteSeccion(id, nombre) {--}%
    %{--    bootbox.confirm({--}%
    %{--        message: "<i class='fa fa-3x fa-trash text-danger'></i> <strong style='font-size: 14px'>  Está seguro que desea borrar la sección: </strong> " + nombre + " ?",--}%
    %{--        buttons: {--}%
    %{--            confirm: {--}%
    %{--                label: '<i class="fa fa-trash"></i> Borrar',--}%
    %{--                className: 'btn-danger'--}%
    %{--            },--}%
    %{--            cancel: {--}%
    %{--                label: '<i class="fa fa-times"></i> Cancelar',--}%
    %{--                className: 'btn-info'--}%
    %{--            }--}%
    %{--        },--}%
    %{--        callback: function (result) {--}%
    %{--            if (result) {--}%
    %{--                $.ajax({--}%
    %{--                    type: 'POST',--}%
    %{--                    url: '${createLink(controller: 'seccion', action: 'borrarSeccion_ajax')}',--}%
    %{--                    data: {--}%
    %{--                        id: id--}%
    %{--                    },--}%
    %{--                    success: function (msg) {--}%
    %{--                        var parts = msg.split("_");--}%
    %{--                        if (parts[0] === 'ok') {--}%
    %{--                            resultado(parts[1], "success");--}%
    %{--                            cargarTablaSeccion();--}%
    %{--                        } else {--}%
    %{--                            resultado(parts[1], 'error')--}%
    %{--                        }--}%
    %{--                    }--}%
    %{--                });--}%
    %{--            }--}%
    %{--        }--}%
    %{--    });--}%
    %{--}--}%
</script>