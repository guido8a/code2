package code2

import grails.gorm.transactions.Transactional
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder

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

        if(params.id){
            usuario = Usuario.get(params.id)
        }else{
            usuario = new Usuario()
        }
        return [usuario: usuario]
    }

    @Transactional
    def save_ajax(){
//        println("params save usuario " + params)
        def usuario

        def usuarioExiste = Usuario.findByUsername(params.username.trim())
        if (usuarioExiste && usuarioExiste.id != (params.id ? params.id.toLong() : null)) {
            render "no_El usuario '${params.username}' ya existe"
            return
        }

        if(params.id){
            usuario = Usuario.get(params.id)
            usuario.password = params.password
        }else{
            usuario = new Usuario()
            usuario.password =  new BCryptPasswordEncoder().encode(params.password)
        }

        usuario.username = params.username
        usuario.nombre = params.nombre
        usuario.email = params.email
        usuario.enabled = params.enabled

        if(!usuario?.save(flush:true)){
            println("error al guardar el usuario " + usuario.errors)
            render "no_Error al guardar el usuario"
        }else{
            render "ok_Usuario guardado correctamente"
        }
    }

    def delete_ajax(){

    }
}
