import cosas2.*

object camion {
    const cosasCargadas = []
    
    method cargarCosa(cosa) {
    cosasCargadas.add(cosa)
    cosa.consecuenciaDeLaCarga()
    }

    method cargar(unaCosa) {cosasCargadas.add(unaCosa)} 
    method descargar(unaCosa) {cosasCargadas.rem(unaCosa)}
    method cargarCosas(listaDeCosas) { listaDeCosas.forEach({c => self.cargarCosa(c)})}      

    method peso() = 1000 + cosasCargadas.sum({c => c.peso()})
    method todosLosPesosSonPares() = cosasCargadas.all({c => c.peso().even()})
    method hayAlGunaCargaQuePesa(peso) = cosasCargadas.any({c => c.peso() == peso})
    method primeraCargaQueTieneNivelDePeligrosidadIgualA(peligrosidad) = cosasCargadas.findOrDefault({c => c.nivelDePeligrosidad() == peligrosidad}, "No hay cosa")
    // method primeraCargaQueTieneNivelDePeligrosidadIgual(peligrosidad) = cosasCargadas.find({c => c.nivelDePeligrosidad() == peligrosidad}) 
    method cosasCargadasQueSuperanNivelDePeligrosidad(peligrosidad) = cosasCargadas.filter({c => c.nivelDePeligrosidad() > peligrosidad}) 
    method cosasQueSuperanPeligrosidad(cosa) = self.cosasCargadasQueSuperanNivelDePeligrosidad(cosa.nivelDePeligrosidad())
    method estaExcedidoDePeso() = self.peso() > 2500
    method puedeCircularEnRuta(nivelMaximo) = !self.estaExcedidoDePeso() and self.cosasQueSuperanPeligrosidad(nivelMaximo).isEmpty()
    method algunaCargaPasaEntre(min,max) = cosasCargadas.any({c => c.peso().between(min, max)}) 
    method cargaMasPesada() = cosasCargadas.max({c => c.peso()}) 
    method cantidadTotalDeBultos() = cosasCargadas.sum({c => c.bultos()})
}