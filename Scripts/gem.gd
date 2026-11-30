extends Area2D
var collected=false
@onready var gamemanager=%GameManager
@onready var anim=get_node("AnimationPlayer")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.name=="Player" && collected==false:
		collected=true
		self.visible=false
		print("Gem")
		gamemanager.Score +=1
		anim.play("Gem")
		
