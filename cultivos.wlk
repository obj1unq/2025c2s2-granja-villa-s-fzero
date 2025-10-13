import wollok.game.*
import personaje.*

class Maiz {
	const position
	var esAdulto = 0
	var property image = "corn_baby.png"
	method position() {
		// TODO: hacer que aparezca donde lo plante Hector
		return position
	}
	method crecer() {
		esAdulto = 1
		self.image("corn_adult.png")
	}
	method cosechar() {
	  if (esAdulto == 1){
		game.removeVisual(self)
		granja.agregarAPlantasCosechadas(self)
	  }
	}
	method precio() {
	  return 150
	}
}


object maizFactory {
  method crear() {
	game.addVisual(new Maiz(position = personaje.position()))
  }
}

object trigoFactory {
  method crear() {
	game.addVisual(new Trigo(position = personaje.position()))
  }
}
object tomacoFactory {
	
  method crear() {
	game.addVisual(new Tomaco(position = personaje.position()))
  }
}

class Trigo{
	const position
	var estado = 0 

	method position() {
		// TODO: hacer que aparezca donde lo plante Hector
		return position
	}
	method image() {
		// TODO: hacer que devuelva la imagen que corresponde
		if (estado ==1){
			return "wheat_1.png"
		}
		else if (estado == 2){
			return "wheat_2.png"
		}
		else if (estado == 3){
			return "wheat_3.png"
		}
		else {
			return "wheat_0.png"
		}
	}
	method crecer() {
		if (!(estado <= 3)){
			estado = 0
		}else {
			estado += 1
		}
	}
	method cosechar() {
	  if (estado >= 2){
		game.removeVisual(self)
		granja.agregarAPlantasCosechadas(self)
	  }
	}
	method precio() {
	  if (estado < 2){
		return 0
	  }else{
		return (estado - 1) * 100
	  }
	}
}

class Tomaco{
	var position

	method position() {
		// TODO: hacer que aparezca donde lo plante Hector
		return position
	}
	method image() {
		// TODO: hacer que devuelva la imagen que corresponde
		return "tomaco.png"
	}
	method crecer() {
	  if (position.y() == game.height()-1){
		position = game.at(position.x(), 0)
	  }else{
		position = game.at(position.x(), position.y()+1)
	  }
	}
	method cosechar() {
	  game.removeVisual(self)
	  granja.agregarAPlantasCosechadas(self)
	}
	method precio() {
	  return 80
	}
}