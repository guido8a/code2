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
    <g:form name="frmPerfiles" role="form" action="savePerfiles_ajax" method="POST">
        <g:hiddenField name="id" value="${usuario?.id}"/>

        <table class="table table-hover align-middle mb-0" style="table-layout: fixed; width: 100%;">
            <thead class="table-dark sticky-top">
            <tr style="width: 100%">
                <th scope="col" style="width: 40%;" class="text-center">Perfil</th>
                <th scope="col" style="width: 30%;" class="text-center">Activar</th>
                <th scope="col" style="width: 30%;" class="text-center">Estado</th>
            </tr>
            </thead>
            <tbody>
            <g:each in="${perfiles}" var="perfil">
                <g:set var="perfilActual" value="${perfilesUsuario.contains(perfil)}" />
                <tr>
                    <td class="fw-bold text-muted">${perfil?.nombre}</td>
                    <td class="text-center">
                        <div class="form-check form-switch text-center">
                            <g:checkBox name="perfiles"
                                        value="${perfil?.id}"
                                        checked="${perfilActual}"
                                        class="form-check-input estado-switch"
                                        id="perfilSwitch_${perfil?.id}"
                                        data-perfil="${perfil?.id}"/>
                        </div>
                    </td>
                    <td class="text-center">
                        <label class="form-check-label" for="perfilSwitch_${perfil?.id}">
                            <span class="estado-texto" id="estadoTexto_${perfil?.id}">
                                ${perfilActual ? 'ACTIVO' : 'INACTIVO'}
                            </span>
                        </label>
                    </td>
                </tr>
            </g:each>
            </tbody>
        </table>
    </g:form>
</div>

<script type="text/javascript">
    $(function() {
        function actualizarTexto($checkbox) {
            var perfilId = $checkbox.data('perfil');
            var $texto = $('#estadoTexto_' + perfilId);
            $texto.text($checkbox.is(':checked') ? 'ACTIVO' : 'INACTIVO');
        }
        // Inicializar todos
        $('.estado-switch').each(function() {
            actualizarTexto($(this));
        });
        // Escuchar cambios
        $('.estado-switch').on('change', function() {
            actualizarTexto($(this));
        });
    });
</script>