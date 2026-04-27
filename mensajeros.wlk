import vehiculos.*

object roberto {
  var property pesoPropio = 90
  var property vehiculo = bicicleta

  method peso() = pesoPropio + vehiculo.peso()
  method puedeLlamar() = false
}

object chuckNorris {
  method peso() = 80
  method puedeLlamar() = true
}

object neo {
  var property tieneCredito = true
  
  method peso() = 0
  method puedeLlamar() = tieneCredito
}

object maria {
  var property pesoPropio = 60
  method peso() = pesoPropio
  method puedeLlamar() = true
}
