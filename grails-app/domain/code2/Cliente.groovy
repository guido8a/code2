package code2

import java.sql.Timestamp

class Cliente {

    String codigo
    String nombre
    String ruc
    Timestamp fecha
    Date fechaDesde
    Date fechaHasta
    String activo
    String licencia

    static mapping = {
        table 'clnt'
        cache usage:'read-write', include:'non-lazy'
        id generator:'identity'
        version false
        columns {
            id              column: 'clnt__id'
            codigo          column: 'clntcdgo'
            nombre          column: 'clntnmbr'
            ruc             column: 'clnt_ruc'
            fecha           column: 'clntfcha'
            fechaDesde      column: 'clntfcds'
            fechaHasta      column: 'clntfchs'
            activo          column: 'clntactv'
            licencia        column: 'clnt_lic'
        }
    }

    static constraints = {
        codigo (blank: false, nullable: false, maxSize: 31)
        nombre (blank: false, nullable: false, maxSize: 127)
        ruc (blank: false, nullable: false, maxSize: 13)
        fecha (blank: true, nullable: true)
        fechaDesde (blank: true, nullable: true)
        fechaHasta (blank: true, nullable: true)
        activo (blank: true, nullable: true, maxSize: 1)
        licencia (blank: true, nullable: true, maxSize: 64)
    }

}
