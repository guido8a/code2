package code2

class UsuarioController {

    def list() {

    }

    def tablaUsuarios_ajax(){
        def usuarios = Usuario.list().sort{it.nombre}
        return [usuarios: usuarios]
    }

    def show_ajax(){
        def usuario = Usuario.get(params.id)
        return [usuario: usuario]
    }

    def form_ajax(){
        def usuario
    }
}
