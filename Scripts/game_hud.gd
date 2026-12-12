extends CanvasLayer

signal next_level_requested
signal replay_requested
signal main_menu_requested

@onready var level_label: Label = $HudPanel/MarginContainer/VBoxContainer/LevelLabel
@onready var gem_progress: ProgressBar = $HudPanel/MarginContainer/VBoxContainer/GemsRow/GemProgress
@onready var gem_label: Label = $HudPanel/MarginContainer/VBoxContainer/GemsRow/GemLabel
@onready var health_progress: ProgressBar = $HudPanel/MarginContainer/VBoxContainer/HealthRow/HealthProgress
@onready var health_label: Label = $HudPanel/MarginContainer/VBoxContainer/HealthRow/HealthLabel

@onready var win_layer: CanvasLayer = $WinLayer
@onready var subtitle_label: Label = $WinLayer/Backdrop/CenterContainer/WinCard/MarginContainer/VBoxContainer/SubtitleLabel
@onready var stats_label: Label = $WinLayer/Backdrop/CenterContainer/WinCard/MarginContainer/VBoxContainer/StatsLabel
@onready var next_level_button: Button = $WinLayer/Backdrop/CenterContainer/WinCard/MarginContainer/VBoxContainer/ButtonsBox/NextLevelButton

var _health_fill_style: StyleBoxFlat
var _level_num: int = 1
var _total_levels: int = 10
var _gems_collected: int = 0
var _gems_total: int = 1
var _health_current: int = 100
var _health_max: int = 100


func _ready() -> void:
	win_layer.visible = false
	var fill_style := health_progress.get_theme_stylebox("fill")
	if fill_style is StyleBoxFlat:
		_health_fill_style = fill_style.duplicate()
		health_progress.add_theme_stylebox_override("fill", _health_fill_style)
	_apply_level_info()
	_apply_gems()
	_apply_health()


func set_level_info(level_num: int, total_levels: int) -> void:
	_level_num = level_num
	_total_levels = total_levels
	if is_node_ready():
		_apply_level_info()


func update_gems(collected: int, total: int) -> void:
	_gems_collected = collected
	_gems_total = total
	if is_node_ready():
		_apply_gems()


func update_health(current: int, max_health: int) -> void:
	_health_current = current
	_health_max = max_health
	if is_node_ready():
		_apply_health()


func _apply_level_info() -> void:
	level_label.text = "LEVEL %d / %d" % [_level_num, _total_levels]


func _apply_gems() -> void:
	var safe_total := maxi(_gems_total, 1)
	gem_progress.max_value = safe_total
	gem_progress.value = clampi(_gems_collected, 0, safe_total)
	gem_label.text = "%d / %d" % [_gems_collected, _gems_total]


func _apply_health() -> void:
	var safe_max := maxi(_health_max, 1)
	var clamped := clampi(_health_current, 0, safe_max)
	health_progress.max_value = safe_max
	health_progress.value = clamped
	health_label.text = "%d / %d" % [clamped, _health_max]
	if _health_fill_style != null:
		var ratio := float(clamped) / float(safe_max)
		if ratio > 0.5:
			_health_fill_style.bg_color = Color(0.133, 0.773, 0.369, 1.0)
		elif ratio > 0.25:
			_health_fill_style.bg_color = Color(0.961, 0.620, 0.043, 1.0)
		else:
			_health_fill_style.bg_color = Color(0.937, 0.267, 0.267, 1.0)


func show_congratulations(level_num: int, collected: int, total: int, has_next_level: bool) -> void:
	subtitle_label.text = "Level %d Complete!" % level_num
	if has_next_level:
		stats_label.text = "Gems Collected: %d / %d\nHealth resets to 100 in Level %d." % [collected, total, level_num + 1]
		next_level_button.visible = true
	else:
		stats_label.text = "Gems Collected: %d / %d\nMore levels (3-10) coming soon!" % [collected, total]
		next_level_button.visible = false
	win_layer.visible = true
	if has_next_level:
		next_level_button.grab_focus()


func _on_next_level_button_pressed() -> void:
	next_level_requested.emit()


func _on_replay_button_pressed() -> void:
	replay_requested.emit()


func _on_menu_button_pressed() -> void:
	main_menu_requested.emit()
