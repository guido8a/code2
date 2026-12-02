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

    @Transactional
    def delete_ajax(){
        def usuario = Usuario.get(params.id)

        if(usuario){
                try{
                    usuario.delete(flush: true)
                    render "ok_Usuario borrado correctamente"
                }catch (e){
                    println("Error al borrar el usuario " + usuario.errors + e)
                    render "no_Error al borrar el usuario"
                }
        }else{
            render "no_No se encontró el usuario"
        }
    }

    def perfiles_ajax(){
        def usuario = Usuario.get(params.id)
        def perfiles = Perfil.list().sort{it.nombre}
        def perfilesUsuario = usuario.perfiles
        return [usuario: usuario, perfiles: perfiles, perfilesUsuario: perfilesUsuario]
    }

    @Transactional
    def savePerfiles_ajax(){
        println("params --> prfl " + params)
        def usuario = Usuario.get(params.id)
        if(params.perfiles){

            // 1. Normalizar a lista (1 solo, varios o ninguno)
            def listaPerfiles = params.perfiles ? (params.perfiles instanceof List ? params.perfiles : [params.perfiles]) : []

            println("--- " + listaPerfiles)

//            // 2. Convertir a Long y filtrar inválidos
//            def idsValidos = listaPerfiles
//                    .findAll { it != null && it.toString().trim() != '' }
//                    .collect { it.toString().toLong() }
//
//            // 3. Borrar los actuales
//            usuario.perfiles.clear()
//
//            // 4. Añadir los nuevos
//            idsValidos.each { perfilId ->
//                def perfil = Perfil.get(perfilId)
//                if (perfil) {
//                    usuario.addToPerfiles(perfil)
//                }
//            }

        }else{
            usuario.perfiles.clear()
        }

        if (!usuario.save(flush: true)) {
            println("Error al guardar los perfiles " + usuario.errors)
            render "no_Error al guardar los perfiles"
        }else{
            render "ok_Perfiles guardados correctamente"
        }

    }
}
