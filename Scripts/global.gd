extends Node

signal mistake_made

var current_mistakes: int = 0:
	set(value):
		current_mistakes = value
		mistake_made.emit()

var max_mistakes: int = 3
