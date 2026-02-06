extends Node


@export var enemy_scenes: Array[PackedScene]
var score = 0
var best_score = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	
	
	
	
	pass


func _on_timer_nemico_timeout() -> void:
	var enemy_scene = enemy_scenes.pick_random()
	var enemy_instance = enemy_scene.instantiate()
	enemy_instance.position = Vector2(148 , 180)
	if enemy_instance.name == "aquila":
		enemy_instance.position.y -= 40
	
	add_child(enemy_instance)
	pass # Replace with function body.


func _on_player_hit() -> void:
	$punteggio_timer.stop()
	$HUD/punteggio.hide()
	$"HUD/messaggio finale".show()
	$"HUD/score".text = str(score)
	$"HUD/score".show()
	$HUD/GAMEOVER.show()
	$HUD/Retry.show()
	$"HUD/retry (hard)".show()
	$AudioStreamPlayer2D.pitch_scale = 0.4
	Engine.time_scale = 0.1

	

	pass # Replace with function body.


func _on_punteggio_timer_timeout() -> void:
	score += 1
	
	$HUD/punteggio.text = str(score)
	pass # Replace with function body.


func _on_difficulty_timer_timeout() -> void:
	
	Engine.time_scale += 0.3
	pass # Replace with function body.


func _on_button_pressed() -> void:
	
	get_tree().change_scene_to_file("res://scene/Menu.tscn")
	pass # Replace with function body.


func _on_retry_pressed() -> void:
	Engine.time_scale = 1
	get_tree().reload_current_scene()
	pass # Replace with function body.


func _on_retry_hard_pressed() -> void:
	Engine.time_scale = 3
	get_tree().reload_current_scene()
	pass # Replace with function body.
