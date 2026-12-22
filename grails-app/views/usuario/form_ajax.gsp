<style>
/* Toggle switch más grande y con color personalizado */
.form-switch .form-check-input {
    width: 3em;
    height: 1.5em;
    cursor: pointer;
    transition: background-color 0.2s ease-in-out;
}

.form-switch .form-check-input:checked {
    background-color: #198754;   /* verde para "activo" */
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
    <g:form name="frmUsuario" role="form" action="save_ajax" method="POST" autocomplete="off">
        <g:hiddenField name="id" value="${usuario?.id}"/>
        <div class="row g-3 mb-3">
            <div class="col-md-8">
                <label for="nombre" class="form-label fw-semibold text-secondary">
                    <i class="fa fa-user me-1"></i> Nombre
                </label>
                <g:textField name="nombre" id="nombre"
                             class="form-control required" maxlength="100" minlength="3"
                             value="${usuario?.nombre ?: ''}"/>
            </div>
            <div class="col-md-4">
                <label class="form-label fw-semibold text-secondary">
                    <i class="fa fa-eye me-1"></i> Estado
                </label>
                <div class="form-check form-switch">
                    <g:checkBox name="enabled" value="${usuario?.enabled}"
                                class="form-check-input"
                                id="enabledSwitch"/>
                    <label class="form-check-label" for="enabledSwitch">
                        <span id="estadoTexto">
                            ${usuario?.enabled ? 'ACTIVO' : 'INACTIVO'}
                        </span>
                    </label>
                </div>
            </div>
        </div>
        <div class="row g-3 mb-3">
            <div class="col-md-12">
                <label for="username" class="form-label fw-semibold text-secondary">
                    <i class="fa fa-cogs me-1"></i> Usuario
                </label>
                <g:textField name="username" id="username"
                             class="form-control required" maxlength="50" minlength="3"
                             value="${usuario?.username ?: ''}"/>
            </div>
        </div>
        <div class="row g-3 mb-3">
            <div class="col-md-12">
                <label for="password" class="form-label fw-semibold text-secondary">
                    <i class="bi bi-pass me-1"></i> Password
                </label>
                <input type="password" class="form-control" id="password" name="password"
                       minlength="6" value=""
                       placeholder="${usuario?.id ? 'Dejar en blanco para no cambiar' : 'Contraseña'}"
                       autocomplete="new-password"/>
            </div>
        </div>
        <div class="row g-3 mb-3">
            <div class="col-md-12">
                <label for="confirmarPassword" class="form-label fw-semibold text-secondary">
                    <i class="bi bi-pass me-1"></i> Confirmar Password
                </label>
                <input type="password" class="form-control" id="confirmarPassword" name="confirmarPassword"
                       minlength="6" value=""
                       placeholder="${usuario?.id ? 'Dejar en blanco para no cambiar' : 'Contraseña'}"
                       autocomplete="new-password"/>
            </div>
        </div>
        <div class="row g-3 mb-3">
            <div class="col-md-12">
                <label for="email" class="form-label fw-semibold text-secondary">
                    <i class="bi bi-mailbox me-1"></i> Email
                </label>
                <g:textField name="email" id="email"
                             class="form-control required" maxlength="255"
                             value="${usuario?.email}"/>
            </div>
        </div>
        <div class="row g-3 mb-3">
            <div class="col-md-12">
                <label for="cliente" class="form-label fw-semibold text-secondary">
                    <i class="bi bi-building me-1"></i> Cliente
                </label>
                <g:select name="cliente" from="${clientes}" optionKey="id" optionValue="nombre" value="${usuario?.cliente?.id}" class="form-control"/>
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

    var validator = $("#frmUsuario").validate({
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
            guardarUsuario();
            return false;
        }
        return true;
    });

</script>

