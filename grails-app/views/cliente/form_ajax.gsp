<style>
.form-switch .form-check-input {
    width: 3em;
    height: 1.5em;
    cursor: pointer;
    transition: background-color 0.2s ease-in-out;
}

.form-switch .form-check-input:checked {
    background-color: #198754;
    border-color: #198754;
}

.form-switch .form-check-input:focus {
    box-shadow: 0 0 0 0.25rem rgba(25, 135, 84, 0.25);
}

.form-switch .form-check-label {
    cursor: pointer;
    margin-left: 0.5rem;
    font-weight: 500;
}

</style>

<div class="container-fluid px-3 py-2">
    <g:form name="frmCliente" role="form" action="guardarCliente_ajax" method="POST">
        <g:hiddenField name="id" value="${cliente?.id}"/>
        <div class="row g-3 mb-3">
            <div class="col-md-8">
                <label for="codigo" class="form-label fw-semibold text-secondary">
                    <i class="fa fa-list-numeric me-1"></i> Código
                </label>
                <g:textField name="codigo" id="codigo"
                             class="form-control required" maxlength="31" minlength="1"
                             value="${cliente?.codigo}"/>
            </div>
            <div class="col-md-4">
                <label class="form-label fw-semibold text-secondary">
                    <i class="fa fa-eye me-1"></i> Estado
                </label>
                <div class="form-check form-switch">
                    <g:checkBox name="enabled" value="${cliente?.activo}"
                                checked="${cliente?.activo == 'A'}"
                                class="form-check-input"
                                id="enabledSwitch"/>
                    <label class="form-check-label" for="enabledSwitch">
                        <span id="estadoTexto">
                            ${cliente?.activo == 'A' ? 'ACTIVO' : 'INACTIVO'}
                        </span>
                    </label>
                </div>
            </div>
        </div>
        <div class="row g-3 mb-3">
            <div class="col-md-12">
                <label for="nombre" class="form-label fw-semibold text-secondary">
                    <i class="fa fa-user me-1"></i> Nombre
                </label>
                <g:textArea name="nombre" id="nombre"
                            class="form-control required" maxlength="127" minlength="3"
                            value="${cliente?.nombre}" style="resize: none"/>
            </div>
        </div>
        <div class="row g-3 mb-3">
            <div class="col-md-12">
                <label for="ruc" class="form-label fw-semibold text-secondary">
                    <i class="bi bi-pass me-1"></i> RUC
                </label>
                <g:textField name="ruc" id="ruc"
                             class="form-control required" maxlength="13"
                             value="${cliente?.ruc}"/>
            </div>
        </div>
        <div class="row g-3 mb-3">
            <div class="col-md-12">
                <label for="licencia" class="form-label fw-semibold text-secondary">
                    <i class="fa fa-unlock me-1"></i> Licencia
                </label>
                <g:textArea name="licencia" id="licencia"
                            class="form-control" maxlength="64"
                            value="${cliente?.licencia}" style="resize: none"/>
            </div>
        </div>
%{--        <div class="row g-3 mb-3">--}%
%{--            <div class="col-md-6">--}%
%{--                <label for="fechaDesde" class="form-label fw-semibold text-secondary">--}%
%{--                    <i class="bi bi-calendar-event me-1"></i> Fecha de inicio--}%
%{--                </label>--}%
%{--                <input type="text" name="fechaDesde" id="fechaDesde"--}%
%{--                       class="form-control datepicker"--}%
%{--                       placeholder="dd/mm/aaaa"--}%
%{--                       autocomplete="off"--}%
%{--                       value="${cliente?.fechaDesde ? cliente.fechaDesde : ''}"/>--}%
%{--            </div>--}%
%{--            <div class="col-md-6">--}%
%{--                <label for="fechaHasta" class="form-label fw-semibold text-secondary">--}%
%{--                    <i class="bi bi-calendar-check me-1"></i> Fecha de fin--}%
%{--                </label>--}%
%{--                <input type="text" name="fechaHasta" id="fechaHasta"--}%
%{--                       class="form-control datepicker"--}%
%{--                       placeholder="dd/mm/aaaa"--}%
%{--                       autocomplete="off"--}%
%{--                       value="${cliente?.fechaHasta ? cliente.fechaHasta : ''}"/>--}%
%{--            </div>--}%
%{--        </div>--}%
        <div class="row g-3 mb-3">
            <div class="col-md-6">
                <label for="fechaDesde" class="form-label fw-semibold text-secondary">
                    <i class="bi bi-calendar-event me-1"></i> Fecha desde
                </label>
                <input type="date"
                       name="fechaDesde"
                       id="fechaDesde"
                       class="form-control"
                       value="${cliente?.fechaDesde ? cliente.fechaDesde.toLocalDateTime().toLocalDate().format(java.time.format.DateTimeFormatter.ofPattern('yyyy-MM-dd')) : ''}"
                />

            </div>
            <div class="col-md-6">
                <label for="fechaHasta" class="form-label fw-semibold text-secondary">
                    <i class="bi bi-calendar-check me-1"></i> Fecha hasta
                </label>
                <input type="date"
                       name="fechaHasta"
                       id="fechaHasta"
                       class="form-control"
                       value="${cliente?.fechaHasta ? cliente.fechaHasta.toLocalDateTime().toLocalDate().format(java.time.format.DateTimeFormatter.ofPattern('yyyy-MM-dd')) : ''}" />
            </div>
        </div>
    </g:form>
</div>

<script type="text/javascript">

    $(function() {
        $('#enabledSwitch').on('change', function() {
            $('#estadoTexto').text(this.checked ? 'ACTIVO' : 'INACTIVO');
        });
    });

    var validator = $("#frmCliente").validate({
        errorClass: "help-block",
        errorPlacement: function (error, element) {
            if (element.parent().hasClass("input-group")) {
                error.insertAfter(element.parent());
            } else {
                error.insertAfter(element);
            }
            element.parents(".grupo").addClass('has-error');
        },
        success: function (label) {
            label.parents(".grupo").removeClass('has-error');
        }
    });

    $(".form-control").keydown(function (ev) {
        if (ev.keyCode === 13) {
            guardarCLiente();
            return false;
        }
        return true;
    });

    $(document).on('keydown', '#ruc', function(ev) {
        if (!validarSoloNumeros(ev)) {
            ev.preventDefault();
            return false;
        }
    });

</script>

