extends Control



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func carregar_com_feedback() -> void:
	var tween = create_tween()
	tween.tween_property($NinePatchRect, "size", 100, 2.0).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_SINE)
	# Executa uma função quando a animação terminar
	tween.tween_callback(ao_completar)

func ao_completar() -> void:
	print("Carregamento concluído! 🎉")

func _on_button_pressed() -> void:
	var tween = create_tween()
	tween.tween_property($NinePatchRect, "size", Vector2(randi_range(10, 1000), randi_range(10, 800)), 3.0).set_ease(tween.EASE_IN_OUT).set_trans(tween.TRANS_QUINT)
	# Executa uma função quando a animação terminar
	tween.tween_callback(ao_completar)
	pass # Replace with function body.
