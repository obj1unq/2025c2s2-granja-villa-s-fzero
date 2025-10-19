import wollok.mirror.*
import wollok.game.*
import cultivos.*

object personaje {
	var property position = game.center()
	const property image = "fplayer.png"
	var dineroDisponible = 0

	method dineroDisponible() {
	  return dineroDisponible
	}
	method sembrar(cultivo) {
	  self.validarSiPuedeSembrar()
	  cultivo.crear()
	}
	method regar() {
	 	self.validarSiHayPlantaParaRegar()
	 	game.uniqueCollider(self).crecer()
	}
	method cosechar() {
	  self.validarSiHayPlantaParaCosechar()
	  game.uniqueCollider(self).cosechar()
	}
	method ponerAspersor() {
	  self.validarSiPuedeColocarAspersor()
	  aspersorFactory.crear()
	}
	method vender() {
	  const objetosEnPosicion = game.getObjectsIn(position).filter({objeto => objeto.className() == "personaje.Mercado"})
	  const dineroDeCosechas = granja.plantasCosechadas().sum({planta => planta.precio()})
	  self.validarSiPuedeVenderEnMercado(objetosEnPosicion, dineroDeCosechas)
	  const mercado = objetosEnPosicion.uniqueElement()
	  dineroDisponible += dineroDeCosechas
	  mercado.gastar(dineroDeCosechas)
	  mercado.plantasCompradas().addAll(granja.plantasCosechadas())
	  granja.plantasCosechadas().clear()
	}
	method decirDinero() {
	  game.say(self, "tengo " + dineroDisponible + " monedas y " + granja.plantasCosechadas().size().toString() +" plantas para vender")
	}

	//  VALIDACIONES 
	method validarSiHayPlantaParaRegar(){
	 	if (game.colliders(self).isEmpty()) { 
			self.error("No hay plantas que regar!")
		}
	}
	method validarSiPuedeSembrar() {
	  if (!game.colliders(self).isEmpty()){
		self.error("No puedes sembrar aqui")
	  }
	}
	method validarSiPuedeColocarAspersor() {
	  if (!game.colliders(self).isEmpty()){
		self.error("No puedes sembrar aqui")
	  }
	}
	method validarSiHayPlantaParaCosechar() {

	  if (game.colliders(self).isEmpty()){
		self.error("no hay plantas para cosechar")
	  }
	}
	method validarSiPuedeVenderEnMercado(mercado, dineroDeCosechas) {
	  if (mercado.isEmpty()){
		self.error("No estas sobre un mercado para vender las cosechas.")
	  }
	  else if (granja.plantasCosechadas().sum({planta => planta.precio()}) > mercado.uniqueElement().dineroDisponible()){
		self.error("El mercado no tiene suficiente dinero para pagar las cosechas.")
	  }
	}
}


object granja {
  const property plantasSembradas = #{}
  const property plantasCosechadas = #{}
  
  
  
  method agregarAPlantasSembradas(planta) {
	plantasSembradas.add(planta)
  }
  method agregarAPlantasCosechadas(planta) {
	plantasCosechadas.add(planta)
  }
}

class Mercado {
  const position
  var dineroDisponible 
  const property plantasCompradas = #{}
  method dineroDisponible() {
	return dineroDisponible
  }
  method gastar(dineroAGastar) {
	dineroDisponible -= dineroAGastar
  }
  method position() {
	return position
  }
  method image() {
	return "market.png"
  }
}
