extends Node2D

@export var weapon_data: WeaponData
@onready var shoot_sound_player: AudioStreamPlayer2D = $ShootSoundPlayer
@onready var muzzle: AnimatedSprite2D = $Muzzle

var current_ammo: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_ammo = weapon_data.ammo_capacity


func shoot():
	if current_ammo > 0:
		current_ammo -= 1
		shoot_sound_player.stream = weapon_data.shoot_sound
		shoot_sound_player.play()
		spawn_bullet()
	else:
		print("Out of ammo!")

func reload():
	current_ammo = weapon_data.ammo_capacity
	shoot_sound_player.stream = weapon_data.reload_sound
	shoot_sound_player.play()

func spawn_bullet():
	var bullet = preload("res://scenes/projectiles/Bullet.tscn").instantiate()
	bullet.global_position = muzzle.global_position
	get_tree().current_scene.add_child(bullet)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
