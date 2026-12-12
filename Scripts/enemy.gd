extends CharacterBody2D

@export var speed: float = 50.0
@export var damage: int = 20

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var player
var chase = false
var defeated = false


func _ready() -> void:
	get_node("AnimatedSprite2D").play("Idle")


func _process(delta: float) -> void:
	velocity.y += gravity * delta
	move_and_slide()
	if defeated:
		velocity.x = 0
		return
	player = get_node_or_null("../Player")
	if player == null:
		velocity.x = 0
		return
	var direction = (player.position - self.position).normalized()
	if chase == true:
		if get_node("AnimatedSprite2D").animation != "Death":
			get_node("AnimatedSprite2D").play("Jump")
		if direction.x > 0:
			get_node("AnimatedSprite2D").flip_h = true
		else:
			get_node("AnimatedSprite2D").flip_h = false

		velocity.x = direction.x * speed
	else:
		velocity.x = 0
		if get_node("AnimatedSprite2D").animation != "Death":
			get_node("AnimatedSprite2D").play("Idle")


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player" and not defeated:
		chase = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		chase = false


func _on_enemy_death_body_entered(body: Node2D) -> void:
	if body.name == "Player" and not defeated:
		defeated = true
		chase = false
		get_node("AnimatedSprite2D").play("Death")
		await get_node("AnimatedSprite2D").animation_finished
		self.queue_free()


func _on_player_damage_body_entered(body: Node2D) -> void:
	if body.name == "Player" and not defeated:
		defeated = true
		body.health = maxi(body.health - damage, 0)
		chase = false
		get_node("AnimatedSprite2D").play("Death")
		await get_node("AnimatedSprite2D").animation_finished
		self.queue_free()
