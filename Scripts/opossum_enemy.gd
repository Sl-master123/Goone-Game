extends CharacterBody2D

@export var speed: float = 65.0
@export var damage: int = 25
@export var start_direction: int = -1

var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")
var direction: int = -1
var defeated: bool = false

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var floor_ray: RayCast2D = $FloorRay


func _ready() -> void:
	direction = -1 if start_direction <= 0 else 1
	_update_facing()
	sprite.play("Run")


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta

	if defeated:
		velocity.x = 0
		move_and_slide()
		return

	velocity.x = direction * speed
	move_and_slide()

	if is_on_floor() and (is_on_wall() or not floor_ray.is_colliding()):
		direction *= -1
		_update_facing()


func _update_facing() -> void:
	sprite.flip_h = direction > 0
	floor_ray.position.x = direction * 14.0


func _on_enemy_death_body_entered(body: Node2D) -> void:
	if body.name == "Player" and not defeated:
		defeated = true
		sprite.play("Death")
		await sprite.animation_finished
		queue_free()


func _on_player_damage_body_entered(body: Node2D) -> void:
	if body.name == "Player" and not defeated:
		defeated = true
		body.health = maxi(body.health - damage, 0)
		sprite.play("Death")
		await sprite.animation_finished
		queue_free()
