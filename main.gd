
extends Node2D

@onready var musica = $musica

func _ready():
	var audio_mp3 = musica.stream as AudioStreamMP3

	if audio_mp3:
		audio_mp3.loop = true

	musica.play()
