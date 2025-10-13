import wollok.game.*
import cultivos.*

object personaje {
	var property position = game.center()
	const property image = "fplayer.png"
	var dineroDisponible = 0

	method sembrar(cultivo) {
	  cultivo.crear()
	}
	method regar() {
	 	self.validarSiHayPlantaParaRegar()
	 	game.uniqueCollider(self).crecer()
	}
	method validarSiHayPlantaParaRegar(){
	 	if (game.colliders(self).isEmpty()) { 
			self.error("No hay plantas que regar!")
		}
	}
	method cosechar() {
	  self.validarSiHayPlantaParaCosechar()
	  game.uniqueCollider(self).cosechar()
	}
	method validarSiHayPlantaParaCosechar() {

	  if (game.colliders(self).isEmpty()){
		self.error("no hay plantas para cosechar")
	  }
	  /*
	  else if (game.colliders(self).all{objeto => objeto.className() != "cultivos.Tomaco" && objeto.className() != "cultivos.Maiz"}){
		self.error("no hay plantas para cosechar")
	  }
	  */
	}
	method vender() {
	  dineroDisponible += granja.plantasCosechadas().sum({planta => planta.precio()})
	  granja.plantasCosechadas().clear()
	}
	method decirDinero() {
	  game.say(self, "tengo " + dineroDisponible + " monedas y " + granja.plantasCosechadas().size().toString() +" plantas para vender")
	}
	method ponerAspersor() {
	  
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

