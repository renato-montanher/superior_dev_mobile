# Player.gd — Movimentação Top-Down com AnimatedSprite2D
extends CharacterBody2D

signal pickup 
signal hurt

# ─── Constantes ───────────────────────────────────────
const SPEED := 400.0   # pixels por segundo

# ─── Referências ──────────────────────────────────────
@onready var animated_sprite := $AnimatedSprite2D

# Guarda a última direção para o idle
var last_direction := "down"

# ─── Loop de Física ───────────────────────────────────
func _physics_process(_delta: float) -> void:
	var direction := Vector2.ZERO

	# Lê as entradas e monta o vetor de direção
	direction.x = Input.get_axis("ui_left", "ui_right")
	direction.y = Input.get_axis("ui_up", "ui_down")

	# Normaliza para movimento diagonal consistente
	if direction != Vector2.ZERO:
		direction = direction.normalized()
		velocity = direction * SPEED
		_update_animation(direction, true)
	else:
		velocity = Vector2.ZERO
		_update_animation(Vector2.ZERO, false)

	move_and_slide()


# ─── Animações ────────────────────────────────────────
func _update_animation(dir: Vector2, moving: bool) -> void:

	if moving:
		# Determina a direção dominante
		if abs(dir.y) >= abs(dir.x):
			if dir.y > 0:
				last_direction = "down"
				#animated_sprite.play("w_down")
			else:
				last_direction = "up"
				#animated_sprite.play("w_up")
		else:
			if dir.x > 0:
				last_direction = "right"
				#animated_sprite.play("w_right")
			else:
				last_direction = "left"
				#animated_sprite.play("w_left")

		animated_sprite.play("w_" + last_direction)
	else:
		animated_sprite.play("idle")
		#animated_sprite.play("idle_" + last_direction)
