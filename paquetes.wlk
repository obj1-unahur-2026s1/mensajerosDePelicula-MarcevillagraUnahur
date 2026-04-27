import destinos.*

object paquete {
  var property estaPago = false
  var property destino = puenteDeBrooklyn

  method precio() = 50
  method puedeSerEntregadoPor(mensajero) = self.estaPago() and destino.dejaPasar(mensajero)
}

object paquetito {
  var property destino = puenteDeBrooklyn
  
  method precio() = 0
  method estaPago() = true
  method puedeSerEntregadoPor(mensajero) = true
}

object paquetonViajero {
  const property destinos = []
  var property montoPagado = 0

  method agregarDestino(destino) {
    destinos.add(destino)
  }
  
  method limpiarDestinos() {
    destinos.clear()
  }

  method precio() = 100 * destinos.size()
  method estaPago() = montoPagado >= self.precio()
  method puedeSerEntregadoPor(mensajero) = self.estaPago() and destinos.all({ d => d.dejaPasar(mensajero) })
}

object paqueteMagico {
  var property estaPago = false
  var property destino = laMatrix

  method precio() = 150
  method puedeSerEntregadoPor(mensajero) = self.estaPago() and destino.dejaPasar(mensajero)
}
