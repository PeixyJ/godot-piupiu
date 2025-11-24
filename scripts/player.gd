extends CharacterBody2D


var BASE_SPEED = 300.0
var current_speed = BASE_SPEED


func _ready() -> void:
	_load_config()


func _load_config() -> void:
	var config_path = "res://config/player_config.yaml"

	# 从 yaml_config_loader.gd 脚本加载静态函数
	var loader_script = load("res://scripts/yaml_config_loader.gd")
	if loader_script == null:
		push_warning("无法加载 YAML 配置加载器，使用默认速度: ", BASE_SPEED)
		return

	var config = loader_script.load_config(config_path)

	if config != null and config.has("player") and config["player"].has("base_speed"):
		BASE_SPEED = config["player"]["base_speed"]
		current_speed = BASE_SPEED
		print("玩家配置已加载：基础速度 = ", BASE_SPEED)
	else:
		push_warning("无法从配置文件加载玩家速度，使用默认值: ", BASE_SPEED)


func _process(_delta: float) -> void:
	# 角色朝向跟随鼠标
	var mouse_position = get_global_mouse_position()
	look_at(mouse_position)


func _physics_process(_delta: float) -> void:
	# 检测当前所在的地块并更新速度
	update_speed_based_on_terrain()

	# 获取输入方向
	var direction := Vector2.ZERO

	if Input.is_action_pressed("move_left"):
		direction.x -= 1
	if Input.is_action_pressed("move_right"):
		direction.x += 1
	if Input.is_action_pressed("move_up"):
		direction.y -= 1
	if Input.is_action_pressed("move_down"):
		direction.y += 1

	# 归一化方向向量，防止斜向移动速度过快
	direction = direction.normalized()

	# 应用移动
	if direction != Vector2.ZERO:
		velocity = direction * current_speed
	else:
		velocity = velocity.move_toward(Vector2.ZERO, current_speed)

	move_and_slide()


func update_speed_based_on_terrain() -> void:
	# 获取 TileMapLayer 节点（需要根据你的场景结构调整路径）
	var tilemap = get_parent().get_node_or_null("TileMapLayer")

	if tilemap == null:
		current_speed = BASE_SPEED
		return

	# 获取玩家当前位置对应的瓦片坐标
	var tile_pos = tilemap.local_to_map(global_position)

	# 获取瓦片的自定义数据（需要在 TileSet 中设置自定义数据层 "resistance"）
	var terrain_data = tilemap.get_cell_tile_data(tile_pos)

	if terrain_data == null:
		current_speed = BASE_SPEED
		return

	# 从瓦片的自定义数据中获取阻力值（默认为 1.0）
	var resistance = terrain_data.get_custom_data("resistance") if terrain_data.get_custom_data("resistance") else 1.0

	# 实际速度 = 默认速度 × 阻力
	current_speed = BASE_SPEED * resistance
