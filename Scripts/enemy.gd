extends CharacterBody2D

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var player
var chase=false
var speed=50
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_node("AnimatedSprite2D").play("Idle")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	velocity.y +=gravity*delta
	move_and_slide()
	player=get_node("../Player")
	var direction=(player.position-self.position).normalized()
	if chase==true:
		if get_node("AnimatedSprite2D").animation != "Death":
			get_node("AnimatedSprite2D").play("Jump")
		if direction.x>0:
			get_node("AnimatedSprite2D").flip_h=true
		else:
			get_node("AnimatedSprite2D").flip_h=false
			
		velocity.x=direction.x*speed
	else:
		velocity.x=0
		if get_node("AnimatedSprite2D").animation != "Death":
			get_node("AnimatedSprite2D").play("Idle")
	

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name=="Player":
		chase=true
		print("Player Entered")



func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name=="Player":
		chase=false
		print("Player Exit")


func _on_enemy_death_body_entered(body: Node2D) -> void:
	if body.name=="Player":
		chase=false
		get_node("AnimatedSprite2D").play("Death")
		await get_node("AnimatedSprite2D").animation_finished
		self.queue_free()
		


func _on_player_damage_body_entered(body: Node2D) -> void:
		if body.name=="Player":
			body.health=body.health-20
			chase=false
			get_node("AnimatedSprite2D").play("Death")
			await get_node("AnimatedSprite2D").animation_finished
			self.queue_free()
