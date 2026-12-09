package code2

import java.sql.Timestamp

class Acceso {

    Cliente cliente
    String maquina
    String ip
    Timestamp fecha
    String resultado

    static mapping = {
        table 'accs'
        cache usage:'read-write', include:'non-lazy'
        id generator:'identity'
        version false
        columns {
            id              column: 'accs__id'
            cliente          column: 'clnt__id'
            maquina          column: 'accsmaqn'
            ip             column: 'accs__ip'
            fecha           column: 'accsfcvf'
            resultado        column: 'accsrslt'
        }
    }

    static constraints = {
        maquina (blank: false, nullable: false, maxSize: 127)
        ip (blank: false, nullable: false, maxSize: 63)
        fecha (blank: true, nullable: true)
        resultado (blank: true, nullable: true, maxSize: 20)
    }

}
