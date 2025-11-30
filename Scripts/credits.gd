extends Control


func _ready() -> void:
	for l in $Control.get_children():
		if l is Label:
			l.modulate = 0
	$CreditAnimation.play('Flyout')
	await $CreditAnimation.animation_finished
	
	$CreditAnimation.play("Developer")
	await $CreditAnimation.animation_finished
	$CreditAnimation.play("RestOf")
	await $CreditAnimation.animation_finished
