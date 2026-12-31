extends "res://scripts/Charcter screen.gd"

func _on_button_ezri_2_pressed():
	Global.set_character("ButtonEzri2") 
	get_tree().change_scene_to_file("res://scenes/Gameplay.tscn")

func _on_button_ezri_3_pressed():
	Global.set_character("ButtonEzri3")
	get_tree().change_scene_to_file("res://scenes/Gameplay.tscn")


func _on_texture_button_pressed():
	Global.set_character("TextureButton")
	get_tree().change_scene_to_file("res://scenes/Gameplay.tscn")

