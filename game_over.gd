extends Control


func _ready() -> void:
	pass


func _on_respawn_but_pressed() -> void:
	GameManager.saved_state()
	GameManager.respawn.emit()
	pass # Replace with function body.


func _on_quit_but_pressed() -> void:
	GameManager.quit()
	pass # Replace with function body.
