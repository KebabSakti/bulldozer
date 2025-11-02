extends CharacterBody2D

const SPEED = 50.0
var attacking := false
var direction := Vector2.RIGHT.x

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var animation: AnimationPlayer = $AnimationPlayer
@onready var hitbox: Area2D = $AnimatedSprite2D/Hitbox
@onready var hurtbox: Area2D = $AnimatedSprite2D/Hurtbox

func _physics_process(delta: float) -> void:
	apply_direction()
	apply_gravity(delta)
	#apply_movement()
	#detect_object()
	finish()
	
func apply_direction():
	if direction > 0 :
		sprite.scale.x = -1
	elif direction < 0:
		sprite.scale.x = 1
		
func apply_gravity(delta : float):
	if not is_on_floor():
		velocity += get_gravity() * delta
		move_and_slide()
		
func apply_movement():
	if not attacking:
		if direction:
			velocity.x = direction * SPEED
			animation.play('walk')
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			animation.play('idle')
		move_and_slide()
		
func detect_object():
	var bodies = hitbox.get_overlapping_bodies()
	if bodies.size() > 0:
		attacking = true
		animation.play('attack')
	else:
		attacking = false
		
func patrol():
	if self.global_position.x <= 50:
		direction = Vector2.RIGHT.x
	elif self.global_position.x >= 2000:
		direction = Vector2.LEFT.x
		
func finish():
	if self.global_position.x >= 1900:
		direction = Vector2.ZERO.x

func _on_hurtbox_body_entered(body: Node2D) -> void:
	body.destroyed = true
