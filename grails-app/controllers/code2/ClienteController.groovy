package code2

import grails.gorm.transactions.Transactional

import java.sql.Timestamp
import java.text.SimpleDateFormat
import java.time.LocalDate
import java.time.ZoneId
import java.time.format.DateTimeFormatter

class ClienteController {

    def list(){

    }

    def tablaClientes_ajax(){
        def clientes = Cliente.list().sort{it.nombre}
        return [clientes: clientes]
    }

    def form_ajax(){
        def cliente

        if(params.id){
            cliente = Cliente.get(params.id)
        }else{
            cliente = new Cliente()
        }
        return [cliente: cliente]
    }

    @Transactional
    def guardarCliente_ajax(){
//        println("params gc " + params)
        def cliente

        def sdf = new SimpleDateFormat("yyyy-MM-dd")
        def fechaDesde = params.fechaDesde ? sdf.parse(params.fechaDesde) : null
        def fechaHasta = params.fechaHasta ? sdf.parse(params.fechaHasta) : null
        def activo = params.enabled ? 'A' : 'I'

        if(params.id){
            cliente = Cliente.get(params.id)
        }else{
            cliente = new Cliente()
        }

        def existeRuc = Cliente.findByRucAndIdNotEqual(params.ruc, cliente?.id)

        if(existeRuc){
            render "no_El RUC ya existe"
            return
        }

        cliente.codigo = params.codigo
        cliente.nombre = params.nombre
        cliente.ruc = params.ruc
        cliente.licencia = params.licencia
        cliente.fecha = new Timestamp(new Date().time)
        cliente.activo = activo
        cliente.fechaDesde = fechaDesde
        cliente.fechaHasta = fechaHasta

        if(!cliente.save(flush:true)){
            println("Error al guardar el cliente" +  cliente.errors)
            render "no_Error al guardar el cliente"
        }else{
            render "ok_Cliente guardado correctamente"
        }
    }

    @Transactional
    def borrarCliente_ajax(){

        def cliente = Cliente.get(params.id)

        if(cliente){
            try{
                cliente.delete(flush: true)
                render "ok_Cliente borrado correctamente"
            }catch (e){
                println("Error al borrar el cliente " + cliente.errors + e)
                render "no_Error al borrar el cliente"
            }
        }else{
            render "no_El cliente no existe"
        }

    }
}
