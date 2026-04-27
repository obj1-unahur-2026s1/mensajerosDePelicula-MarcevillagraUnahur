object empresaDeMensajeria {
  const property mensajeros = []
  const property paquetesPendientes = []
  var property facturacion = 0

  method contratar(mensajero) {
    mensajeros.add(mensajero)
  }

  method despedir(mensajero) {
    mensajeros.remove(mensajero)
  }

  method despedirATodos() {
    mensajeros.clear()
  }

  method esGrande() = mensajeros.size() > 2

  method primerEmpleadoPuedeEntregar(paquete) = 
    paquete.puedeSerEntregadoPor(mensajeros.first())

  method pesoDelUltimo() = mensajeros.last().peso()

  method puedeEntregar(paquete) = 
    mensajeros.any({ m => paquete.puedeSerEntregadoPor(m) })

  method mensajerosQuePuedenLlevar(paquete) = 
    mensajeros.filter({ m => paquete.puedeSerEntregadoPor(m) })

  method tieneSobrepeso() {
    if (mensajeros.isEmpty()) return false
    return (mensajeros.sum({ m => m.peso() }) / mensajeros.size()) > 500
  }

  method enviar(paquete) {
    if (self.puedeEntregar(paquete)) {
      self.facturacion (self.facturacion() + paquete.precio())
    } else {
      paquetesPendientes.add(paquete)
    }
  }

  method enviarPaquetes(paquetes) {
    paquetes.forEach({ p => self.enviar(p) })
  }

  method enviarPendienteMasCaro() {
    if (not paquetesPendientes.isEmpty()) {
      const elMasCaro = paquetesPendientes.max({ p => p.precio() })
      if (self.puedeEntregar(elMasCaro)) {
         self.facturacion (self.facturacion() + elMasCaro.precio())
         paquetesPendientes.remove(elMasCaro)
      }
    }
  }

  method reiniciar() {
    mensajeros.clear()
    paquetesPendientes.clear()
    self.facturacion (0)
  }
}
