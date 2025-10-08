import wollok.game.*
import personaje.*

class Maiz {
	const position

	method position() {
		// TODO: hacer que aparezca donde lo plante Hector
		return position
	}
	method image() {
		// TODO: hacer que devuelva la imagen que corresponde
		return "corn_baby.png"
	}

}

object maizFactory {
  method crear() {
	return game.addVisual(new Maiz(position = personaje.position()))
  }
}

object trigoFactory {
  method crear() {
	return game.addVisual(new Trigo(position = personaje.position()))
  }
}
object tomacoFactory {
  method crear() {
	return game.addVisual(new Tomaco(position = personaje.position()))
  }
}

class Trigo{
	const position

	method position() {
		// TODO: hacer que aparezca donde lo plante Hector
		return position
	}
	method image() {
		// TODO: hacer que devuelva la imagen que corresponde
		return "wheat_0.png"
	}
}

class Tomaco{
	const position

	method position() {
		// TODO: hacer que aparezca donde lo plante Hector
		return position
	}
	method image() {
		// TODO: hacer que devuelva la imagen que corresponde
		return "tomaco.png"
	}
}