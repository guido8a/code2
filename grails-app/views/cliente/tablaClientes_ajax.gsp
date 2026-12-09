<div class="mx-auto" style="width: 80%;">
    <div class="table-responsive" style="max-height: 600px; overflow-y: auto;">
        <table class="table table-hover align-middle mb-0" style="table-layout: fixed; width: 100%;">
            <thead class="table-dark sticky-top">
            <tr style="width: 100%">
                <th scope="col" style="width: 10%;">Código</th>
                <th scope="col" style="width: 15%;">Nombre</th>
                <th scope="col" style="width: 15%;">RUC</th>
                <th scope="col" style="width: 10%;">F. Desde</th>
                <th scope="col" style="width: 10%;">F. Hasta</th>
                <th scope="col" style="width: 15%; text-align: center">Licencia</th>
                <th scope="col" style="width: 10%;">Estado</th>
                <th scope="col" style="width: 15%;" class="text-center">Acciones</th>
            </tr>
            </thead>
            <tbody>
            <g:each in="${clientes}" var="cliente" status="i">
                <tr>
                    <td class="fw-bold text-muted">${cliente?.codigo}</td>
                    <td class="fw-semibold">${cliente.nombre}</td>
                    <td class="text-muted">${cliente?.ruc}</td>
                    <td class="text-muted"><g:formatDate date="${cliente?.fechaDesde}" format="dd-MM-yyyy"/></td>
                    <td class="text-muted"><g:formatDate date="${cliente?.fechaHasta}" format="dd-MM-yyyy"/></td>
                    <td class="text-muted" style="text-align: center">${cliente?.licencia}</td>
                    <td style="text-align: center">
                        <g:if test="${cliente?.activo == 'A'}">
                            <span class="badge bg-success bg-opacity-10 text-success border border-success">
                                ACTIVO
                            </span>
                        </g:if>
                        <g:else>
                            <span class="badge bg-warning bg-opacity-10 text-success border border-warning">
                                INACTIVO
                            </span>
                        </g:else>
                    </td>
                    <td class="text-center">
                        <div class="btn-group btn-group-sm" role="group">
                            <button type="button" class="btn btn-primary"
                                    onclick="verCliente(${cliente.id}, '${cliente?.nombre}')" title="Ver">
                                <i class="fa fa-search"></i>
                            </button>
                            <button type="button" class="btn btn-success"
                                    onclick="editarCliente(${cliente.id}, '${cliente?.nombre}')" title="Editar">
                                <i class="fa fa-edit"></i>
                            </button>
                            <button type="button" class="btn btn-danger"
                                    onclick="deleteCliente(${cliente.id}, '${cliente?.nombre}')" title="Eliminar">
                                <i class="fa fa-trash"></i>
                            </button>
                        </div>
                    </td>
                </tr>
            </g:each>
            <g:if test="${!clientes}">
                <tr>
                    <td colspan="8" class="text-center text-muted py-4">
                        <i class="bi bi-person fs-3 d-block mb-2"></i>
                        No hay clientes registrados.
                    </td>
                </tr>
            </g:if>
            </tbody>
        </table>
    </div>
</div>

<script type="text/javascript">

    function verCliente(id, nombre) {
        $.ajax({
            type: "POST",
            url: "${createLink(controller: 'seccion', action:'show_ajax')}",
            data: {
                id: id
            },
            success: function (msg) {
                var va = bootbox.dialog({
                    id: "dlgVerSeccion",
                    title: "<i class='fa fa-edit text-bg-success'></i> Sección: " + nombre,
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

    function deleteCliente(id, nombre) {
        bootbox.confirm({
            message: "<i class='fa fa-2x fa-trash text-danger'></i> <strong style='font-size: 14px'>  Está seguro que desea borrar el cliente: </strong> " + nombre + " ?",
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
                if (result) {
                    $.ajax({
                        type: 'POST',
                        url: '${createLink(controller: 'cliente', action: 'borrarCliente_ajax')}',
                        data: {
                            id: id
                        },
                        success: function (msg) {
                            var parts = msg.split("_");
                            if (parts[0] === 'ok') {
                                resultado(parts[1], "success");
                                cargarTablaClientes();
                            } else {
                                resultado(parts[1], 'error')
                            }
                        }
                    });
                }
            }
        });
    }
</script>