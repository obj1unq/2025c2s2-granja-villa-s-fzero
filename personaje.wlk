import wollok.game.*
import cultivos.*

object personaje {
	var property position = game.center()
	const property image = "fplayer.png"

	method sembrar(cultivo) {
	  cultivo.crear()
	}
	method regar() {
	  
	}
}
