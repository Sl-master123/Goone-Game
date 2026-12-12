extends Node

@export var level_number: int = 1
@export var total_levels: int = 10
@export var next_level_scene: String = ""
@export var hud_path: NodePath = NodePath("../GameHUD")
@export var gems_container_path: NodePath = NodePath("../Gems")
@export var player_path: NodePath = NodePath("../Player")

var Score: int = 0
var total_gems: int = 0
var level_completed: bool = false

var scoreLabel: Label
var hud: Node
var player: Node

var _last_score: int = -1
var _last_health: int = -1


func _ready() -> void:
	get_tree().paused = false
	scoreLabel = get_node_or_null("Label")
	if scoreLabel != null:
		scoreLabel.visible = false

	var gems_node := get_node_or_null(gems_container_path)
	if gems_node != null:
		total_gems = gems_node.get_child_count()

	player = get_node_or_null(player_path)
	if player != null and "MAX_HEALTH" in player:
		player.health = player.MAX_HEALTH

	hud = get_node_or_null(hud_path)
	if hud != null:
		hud.set_level_info(level_number, total_levels)
		hud.next_level_requested.connect(_on_next_level_requested)
		hud.replay_requested.connect(_on_replay_requested)
		hud.main_menu_requested.connect(_on_main_menu_requested)

	_sync_hud()


func _process(_delta: float) -> void:
	_sync_hud()
	if not level_completed and total_gems > 0 and Score >= total_gems:
		level_completed = true
		get_tree().paused = true
		if hud != null:
			hud.show_congratulations(level_number, Score, total_gems, next_level_scene != "")


func _sync_hud() -> void:
	if Score != _last_score:
		_last_score = Score
		if scoreLabel != null:
			scoreLabel.text = "Gems: %d / %d" % [Score, total_gems]
		if hud != null:
			hud.update_gems(Score, total_gems)

	if is_instance_valid(player):
		var current_hp: int = int(player.health)
		var max_hp: int = int(player.MAX_HEALTH) if "MAX_HEALTH" in player else 100
		if current_hp != _last_health:
			_last_health = current_hp
			if hud != null:
				hud.update_health(current_hp, max_hp)


func _on_next_level_requested() -> void:
	get_tree().paused = false
	if next_level_scene != "":
		get_tree().change_scene_to_file(next_level_scene)


func _on_replay_requested() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_main_menu_requested() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/Main.tscn")
