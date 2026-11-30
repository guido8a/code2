
<div class="container-fluid px-3 py-2">
    <div class="row mb-3">
        <div class="col-12">
            <span class="text-muted small d-block">Nombre</span>
            <p class="fw-semibold mb-0">${usuario.nombre}</p>
        </div>
    </div>

    <div class="row mb-4">
        <div class="col-md-4">
            <span class="text-muted small d-block">Usuario</span>
            <span class="fw-semibold">${usuario.username}</span>
        </div>
    </div>

    <g:if test="${usuario.email}">
        <div class="row mb-3">
            <div class="col-12">
                <span class="text-muted small d-block mb-1">Email</span>
                <p class="mb-0">${usuario.email}</p>
            </div>
        </div>
    </g:if>

    <g:if test="${usuario.lastUpdated}">
        <div class="row mb-3">
            <div class="col-12">
                <span class="text-muted small d-block mb-2">Fecha modificación</span>
                <div class="border rounded p-3 bg-light">
                    ${formatDate(date: usuario?.lastUpdated, format: 'dd-MM-yyyy')}
                </div>
            </div>
        </div>
    </g:if>

    <g:if test="${usuario.dateCreated}">
        <div class="row mb-3">
            <div class="col-12">
                <span class="text-muted small d-block mb-2">Fecha creación</span>
                <div class="border rounded p-3 bg-light">
                    ${formatDate(date: usuario?.dateCreated, format: 'dd-MM-yyyy')}
                </div>
            </div>
        </div>
    </g:if>

    <g:if test="${usuario.enabled}">
        <div class="row mb-3">
            <div class="col-12">
                <span class="text-muted small d-block mb-1">Estado</span>
                <g:if test="${usuario.enabled}">
                    <span class="badge bg-success bg-opacity-10 text-success border border-success">Activo</span>
                </g:if>
                <g:else>
                    <span class="badge bg-warning bg-opacity-10 text-success border border-warning">Inactivo</span>
                </g:else>
            </div>
        </div>
    </g:if>

</div>