object luisa {
    var personjeActivo = mario
  
    method aparece(unElemento) {
        personjeActivo.encontrar(unElemento)
    }

    method cambiarJugador(otroPersonaje) {
        personjeActivo = otroPersonaje
    }
}

object floki {
    var armaActual = ballesta

    method cambiarDeArma(armaNueva) {armaActual = armaNueva}

    method encontrar(elemento) {
        if (armaActual.estaCargada()) {
            elemento.recibirAtaque(armaActual.potencia())
            armaActual.registrarUso()
        }
    } 
}

object mario {
    var valorRecolectado = 0
    var ultimoElementoEncontrado = aurora
    
    method encontrar(elemento) {
        valorRecolectado = valorRecolectado + elemento.valorQueOtorga()
        elemento.recibirTrabajo()
        ultimoElementoEncontrado = elemento
    } 

    method estaFeliz() = valorRecolectado >= 50 || ultimoElementoEncontrado.altura() >= 10
}

// Armas
object ballesta {
    var cantidadDeFlechas = 10

    method estaCargada() = cantidadDeFlechas > 0

    method registrarUso(){
        cantidadDeFlechas = cantidadDeFlechas - 1
    }

    method potencia() = 4
}

object jabalina {
    var cargada = true
    
    method estaCargada() = cargada

    method registrarUso(){
        cargada = false
    }

    method potencia() = 30
}

// Elementos
object castillo {
    var altura = 20
    var nivelDeDefesa = 150

    method altura() = altura

    method nivelDeDefesa() = nivelDeDefesa

    method recibirTrabajo() {
        nivelDeDefesa = (nivelDeDefesa + 20).min(200)
    }

    method valorQueOtorga() = nivelDeDefesa / 5

    method recibirAtaque(unaPotencia) {
        nivelDeDefesa = nivelDeDefesa - unaPotencia
    }
}

object aurora {
    var altura = 1
    var viva = true  

    method altura() = altura

    method estaViva() = viva

    method recibirTrabajo() {

    }

    method valorQueOtorga() = 15

    method recibirAtaque(unaPotencia) {
        viva = viva && unaPotencia < 10
    }
}

object tipa {
    var altura = 8  

    method altura() = altura

    method recibirTrabajo() {
        altura = altura + 1
    } 

    method valorQueOtorga() = altura * 2

    method recibirAtaque(unaPotencia) {
      
    }
}