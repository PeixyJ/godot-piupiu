extends Node

## YAML 配置加载器
## 用于加载和解析简单的 YAML 配置文件

## 加载 YAML 配置文件
## 参数: file_path - YAML 文件路径
## 返回: Dictionary - 解析后的配置字典
static func load_config(file_path: String) -> Dictionary:
	var config = {}

	if not FileAccess.file_exists(file_path):
		push_error("配置文件不存在: " + file_path)
		return config

	var file = FileAccess.open(file_path, FileAccess.READ)
	if file == null:
		push_error("无法打开配置文件: " + file_path)
		return config

	var current_section = ""
	var indent_stack = []

	while not file.eof_reached():
		var line = file.get_line().strip_edges(false, true)  # 只去除右侧空格

		# 跳过空行和注释
		if line.is_empty() or line.begins_with("#"):
			continue

		# 获取缩进级别
		var indent_level = _get_indent_level(line)
		line = line.strip_edges()

		# 解析键值对
		if ":" in line:
			var parts = line.split(":", true, 1)
			var key = parts[0].strip_edges()
			var value = parts[1].strip_edges() if parts.size() > 1 else ""

			# 如果值为空，说明是一个节点
			if value.is_empty():
				current_section = key
				config[key] = {}
			else:
				# 解析值
				var parsed_value = _parse_value(value)

				if current_section.is_empty():
					config[key] = parsed_value
				else:
					config[current_section][key] = parsed_value

	file.close()
	return config


## 获取行的缩进级别
static func _get_indent_level(line: String) -> int:
	var indent = 0
	for c in line:
		if c == ' ':
			indent += 1
		elif c == '\t':
			indent += 2  # 将制表符视为 2 个空格
		else:
			break
	return indent


## 解析值类型
static func _parse_value(value: String):
	# 去除注释
	if "#" in value:
		value = value.split("#")[0].strip_edges()

	# 布尔值
	if value.to_lower() == "true":
		return true
	if value.to_lower() == "false":
		return false

	# null/nil
	if value.to_lower() == "null" or value.to_lower() == "nil":
		return null

	# 数字（浮点数）
	if value.is_valid_float():
		return float(value)

	# 数字（整数）
	if value.is_valid_int():
		return int(value)

	# 字符串（去除引号）
	if (value.begins_with('"') and value.ends_with('"')) or \
	   (value.begins_with("'") and value.ends_with("'")):
		return value.substr(1, value.length() - 2)

	# 默认作为字符串返回
	return value
