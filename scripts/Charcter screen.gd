extends Node2D

@onready var line_edit: LineEdit =$LineEdit
@onready var label: Label = $Label
func _ready():
	line_edit.text_submitted.connect(_on_LineEdit_text_entered)
	_ready2()
func _on_LineEdit_text_entered(new_text: String) -> void:
	label.text = "Your name is:" + new_text
	print(new_text)

@onready var line_edit_2: LineEdit = $LineEdit2
@onready var label_2: Label = $Label2
var x: String
func _ready2():
	line_edit_2.text_submitted.connect(_on_LineEdit2_text_entered)
	print()
func _on_LineEdit2_text_entered(new_text: String) -> void:
	label_2.text = "Your cafe name is:" + new_text
	print(new_text)

	pass # Replace with function body.
