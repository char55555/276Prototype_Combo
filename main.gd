extends Node
var attack_count
var gun_scene = preload("res://gun.tscn")
var enemy_scene = preload("res://enemy.tscn")
var slash_scene = preload("res://slash.tscn")
var bomb_scene = preload("res://bomb.tscn")
var powerup_scene = preload("res://powerup.tscn")
var a2_used
var a3_used
var a4_used
var enemy_kills
var a_slash
var a_bomb
var player_health:int

@export var player:CharacterBody2D

signal game_over

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	attack_count = 0;
	a_slash = false
	enemy_kills = 0
	a2_used = false
	a3_used = false
	a4_used = false
	a_bomb = false
	player_health = 3




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if enemy_kills >= 10:
		if a_slash == false:
			a_slash = true
			unlock("Slash")
	if enemy_kills >= 20 && a_bomb == false:
		a_bomb = true
		unlock("Bomb")
	$HUD.set_values(enemy_kills,attack_count,player_health)
	if player_health <= 0:
		game_over.emit()

func shoot(dir:int):
	var instance = gun_scene.instantiate()
	instance.set_dir(dir)
	add_child(instance)


func _on_attack_time_out_timeout() -> void:
	attack_count = 0


func _on_player_enemy_hit() -> void:
		attack_count +=1
		a2_used = false
		a3_used = false
		a4_used = false
		enemy_kills += 1
		$AttackTimeOut.start()
		
		
func a_hit():
	$AttackTimeOut.start()
	enemy_kills += 1




func _on_player_attack_2(dir:int) -> void:
	if a2_used == false:
		shoot(dir)
		a2_used = true

func _on_player_attack_3() -> void:
	if a3_used == false && a_slash == true:
		var instance = slash_scene.instantiate()
		add_child(instance)
		a3_used = true
		
func _on_player_attack_4(dir: int) -> void:
	if a4_used == false && a_bomb == true:#
		var instance = bomb_scene.instantiate()
		instance.set_dir(dir)
		add_child(instance)
		a4_used = true
	
	

#Enemy spawning logic
func _on_enemy_spawn_timeout() -> void:
	var enemy = enemy_scene.instantiate()
	#spawning logic taken from godot first 2D game tutorial
	var enemy_spawn_location = $EnemyPath/EnemySpawnPoint
	enemy_spawn_location.progress_ratio = randf()
	enemy.set_player(player)
	enemy.position = enemy_spawn_location.position
	enemy.player = player
	add_child(enemy)


func _on_enemy_spawn_increase_timeout() -> void:
	if $EnemySpawn.wait_time > 0.3:
		$EnemySpawn.wait_time *= 0.8
	
func player_hurt():
	player_health -= 1
	
func unlock(upgrade:String):
	$HUD/UnlockC/UnlockL.text = upgrade + " unlocked!"
	await get_tree().create_timer(3).timeout
	$HUD/UnlockC/UnlockL.text = " "
	
	
func powerup_spawn(x:int,y:int):
	if randi_range(0,20) == 1:
			var instance = powerup_scene.instantiate() 
			instance.position.x = x
			instance.position.y = y
			add_child(instance)


func powerup():
	player_health += 1
