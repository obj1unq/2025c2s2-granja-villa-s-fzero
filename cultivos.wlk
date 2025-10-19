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
		if (estado < 3){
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
		self.validarSiPuedeMover()
		position = game.at(position.x(), 0)
	  }else{
		self.validarSiPuedeMover()
		position = position.up(1)
	  }
	}
	method validarSiPuedeMover() {
	  if (!game.getObjectsIn(game.at(position.x(), 0)).copyWithout(personaje).copyWithout(self).isEmpty()){
		self.error("")
	  }
	  else if (!game.getObjectsIn(position.up(1)).copyWithout(personaje).isEmpty()){
		self.error("")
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


class Aspersor {
	const position 

	method position() {
	  return position
	}
	method image() {
	  return "aspersor.png"
	}
	method comenzarARegar() {
	  game.onTick(1000, "regarA", {self.regarDirecciones()})
	}
	method regarDirecciones() {
	  direcciones.izquierda(position)
	  direcciones.derecha(position)
	  direcciones.arriba(position)
	  direcciones.arribaIzquierda(position)
	  direcciones.arribaDerecha(position)
	  direcciones.abajo(position)
	  direcciones.abajoIzquierda(position)
	  direcciones.abajoDerecha(position)
	}
}

object aspersorFactory {
  method crear() {
	const aspersor = new Aspersor(position = personaje.position())
	game.addVisual(aspersor)
	aspersor.comenzarARegar()
  }
}

object direcciones{
	method izquierda(posicion) {
      const objetosEn = game.getObjectsIn(posicion.left(1)).filter({objeto => objeto.className() == "cultivos.Tomaco" || objeto.className() == "cultivos.Maiz" || objeto.className() == "cultivos.Trigo"})
		objetosEn.forEach({objeto => objeto.crecer()})
	}
	method arribaIzquierda(posicion) {
      const objetosEn = game.getObjectsIn(posicion.left(1).up(1)).filter({objeto => objeto.className() == "cultivos.Tomaco" || objeto.className() == "cultivos.Maiz" || objeto.className() == "cultivos.Trigo"})
		objetosEn.forEach({objeto => objeto.crecer()})
	}
	method derecha(posicion) {
      const objetosEn = game.getObjectsIn(posicion.right(1)).filter({objeto => objeto.className() == "cultivos.Tomaco" || objeto.className() == "cultivos.Maiz" || objeto.className() == "cultivos.Trigo"})
		objetosEn.forEach({objeto => objeto.crecer()})
	}
	method arribaDerecha(posicion) {
      const objetosEn = game.getObjectsIn(posicion.right(1).up(1)).filter({objeto => objeto.className() == "cultivos.Tomaco" || objeto.className() == "cultivos.Maiz" || objeto.className() == "cultivos.Trigo"})
		objetosEn.forEach({objeto => objeto.crecer()})
	}
	method arriba(posicion) {
      const objetosEn = game.getObjectsIn(posicion.up(1)).filter({objeto => objeto.className() == "cultivos.Tomaco" || objeto.className() == "cultivos.Maiz" || objeto.className() == "cultivos.Trigo"})
		objetosEn.forEach({objeto => objeto.crecer()})
	}
	method abajo(posicion) {
      const objetosEn = game.getObjectsIn(posicion.down(1)).filter({objeto => objeto.className() == "cultivos.Tomaco" || objeto.className() == "cultivos.Maiz" || objeto.className() == "cultivos.Trigo"})
		objetosEn.forEach({objeto => objeto.crecer()})
	}
	method abajoDerecha(posicion) {
      const objetosEn = game.getObjectsIn(posicion.right(1).down(1)).filter({objeto => objeto.className() == "cultivos.Tomaco" || objeto.className() == "cultivos.Maiz" || objeto.className() == "cultivos.Trigo"})
		objetosEn.forEach({objeto => objeto.crecer()})
	}
	method abajoIzquierda(posicion) {
      const objetosEn = game.getObjectsIn(posicion.left(1).down(1)).filter({objeto => objeto.className() == "cultivos.Tomaco" || objeto.className() == "cultivos.Maiz" || objeto.className() == "cultivos.Trigo"})
		objetosEn.forEach({objeto => objeto.crecer()})
	}
}
