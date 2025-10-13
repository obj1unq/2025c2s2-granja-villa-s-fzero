import wollok.game.*
import cultivos.*

object personaje {
	var property position = game.center()
	const property image = "fplayer.png"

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

}
