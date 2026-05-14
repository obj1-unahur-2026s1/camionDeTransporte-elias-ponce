
object knightRider {
    method peso() = 500
    method nivelDePeligrosidad() = 10
    method bultos() = 1
    method consecuenciaDeLaCarga() {}
}

object bumblebee {
    //Solo puede ser auto o robot
    var formaActual = auto

    method peso() = 800
    method nivelDePeligrosidad() = formaActual.nivel()
    method cammbiarForma(forma) {formaActual = forma}
    method bultos() = 2
    method consecuenciaDeLaCarga() {
      formaActual = robot
    }
}

object auto {method nivel() = 15}
object robot {method nivel() = 30}


object paqueteDeLadrillos {
    var cantidadDeLadrillos = 10

    method peso() = 2 * cantidadDeLadrillos
    method nivelDePeligrosidad() = 2
    method cambiarCantidad(cantidad) {cantidadDeLadrillos = cantidad}
    
    method bultos(){ 
      if(cantidadDeLadrillos <= 100) {
        return 1
      }else if (cantidadDeLadrillos.between(101, 300)){
        return 2
      }else{
        return 5
      }
    }

     method consecuenciaDeLaCarga() {
      cantidadDeLadrillos += 12
     }
}


object arena {
    var property peso = 10

    method nivelDePeligrosidad() = 1
    method bultos() = 1
    method consecuenciaDeLaCarga() {peso = (peso - 10).max(0)}
}


object bateria {
  var estaConMisiles = false

  method peso() = if(estaConMisiles) 300 else 200
  method nivelDePeligrosidad() = if(estaConMisiles) 100 else 0
  method cargarYDescargarMisiles() {estaConMisiles = !estaConMisiles}
  method bultos(){
    if(estaConMisiles){
        return 2
    }else{
        return 1
    }
  }

  method consecuenciaDeLaCarga() {estaConMisiles = true}
}

object contenedor {
  const cosasContenidas = []

  method peso() = 100 + self.pesoDeCosasContenidas()
  method pesoDeCosasContenidas() = cosasContenidas.sum({c =>c.peso()}) 
  //method nivelDePeligrosidad() = cosasContenidas.max({c => c.nivelDePeligrosidad()}).nivelDePeligrosidad()
  method nivelDePeligrosidad() = if (not cosasContenidas.isEmpty()) self.cosasContenidaMasPeligrosa().nivelDePeligrosidad()
  method cosasContenidaMasPeligrosa() = cosasContenidas.max({c => c.nivelDePeligrosidad()}) 

  method meterElementos(listaDeElementos){cosasContenidas.addAll(listaDeElementos)}
  method bultosDeCosasContenidas() = cosasContenidas.sum({c => c.bultos()})
  method bultos() = 1 + self.bultosDeCosasContenidas()
  method consecuenciaDeLaCarga() {cosasContenidas.forEach({c => c.consecuenciaDeLaCarga()})}
}

object residuos {
  var property peso = 10
  
  method nivelDePeligrosidad() = 200
  method bultos() = 1
  method consecuenciaDeLaCarga() {peso += 15}
}

object embalaje {
  var cosaQueEnvuelve = residuos

  method peso() = cosaQueEnvuelve.peso()
  method nivelDePeligrosidad() = cosaQueEnvuelve.nivelDePeligrosidad() * 0.5
  method cambiarLoQueEnvuelve(cosaNueva) {cosaQueEnvuelve = cosaNueva}
  method bultos() = 2
  method consecuenciaDeLaCarga() {}
}