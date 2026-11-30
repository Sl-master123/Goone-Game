extends Node

var Score=0;
var scoreLabel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	scoreLabel=get_node("Label")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	scoreLabel.text="Score: " + str(Score)
