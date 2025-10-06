import wollok.game.*
import cultivos.*

object personaje {
	var property position = game.center()
	const property image = "fplayer.png"

	method sembrar(cultivo) {
	  if (cultivo == "M"){
	  	game.addVisual(new Maiz(position = position))
	  }
	  else if (cultivo == "T"){
		game.addVisual(new Trigo(position = position))
	  }
	  else{
		game.addVisual(new Tomaco(position = position))
	  }
	}
	method regar() {
	  
	}
}