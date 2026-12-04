extends Node

const FOCUSED_FPS = 60
const UNFOCUSED_FPS = 5


func _ready() -> void:
	Engine.max_fps = FOCUSED_FPS


func _notification(what: int) -> void:
	match what:
		NOTIFICATION_APPLICATION_FOCUS_IN:
			Engine.max_fps = FOCUSED_FPS
		NOTIFICATION_APPLICATION_FOCUS_OUT:
			Engine.max_fps = UNFOCUSED_FPS
