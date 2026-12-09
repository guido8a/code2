package code2

class ToolbarTagLib {
    static namespace = "ui"

    def toolbar = { attrs, body ->
        def controladorActual = controllerName

        def botones = attrs.botones ?: [
                [ctrl: 'seccion',  accion: 'list', texto: 'Secciones', icono: 'bi bi-folder'],
                [ctrl: 'articulo', accion: 'list', texto: 'Artículos',  icono: 'bi bi-file-earmark-text'],
                [ctrl: 'usuario',  accion: 'list', texto: 'Usuarios',   icono: 'fa fa-gear'],
                [ctrl: 'cliente',  accion: 'list', texto: 'Clientes',   icono: 'fa fa-users']
        ]

        out << '<div class="d-flex justify-content-center mb-3 mt-3">'
        out << '<div class="btn-toolbar" role="toolbar">'
        out << '<div class="btn-group" role="group">'

        botones.each { b ->
            def activo = (b.ctrl == controladorActual)
            def clases = 'btn ' + (activo ? 'btn-primary' : 'btn-outline-primary')

            out << g.link(
                    controller: b.ctrl,
                    action: b.accion,
                    class: clases,
                    style: 'margin-right: 2px;'
            ) {
                out << "<i class='${b.icono}'></i> ${b.texto}"
            }
        }

        out << '</div>'
        out << '</div>'
        out << '</div>'
    }


}
