extends Level



func _ready() -> void:
	GameManager.upgrade.connect(upgrade_animate)
	$visUp.modulate = 0


func _on_level_end_component_change_level(i: int) -> void:
	level_end.emit(self, i)
	pass # Replace with function body.

func upgrade_animate() -> void:
	$upgradeAnimation.play('upgrade')
	await $upgradeAnimation.animation_finished
	$upgradeAnimation.play('origin')
