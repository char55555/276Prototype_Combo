extends CharacterBody2D


var speed = 400.0
var screen_size
signal enemy_hit
signal attack_2(dir:int)
signal attack_3
signal attack_4(dir:int)


func _ready() -> void:
	speed = 400
	screen_size = get_viewport_rect().size
	$Attack.hide()
	$Attack/AttackColl.disabled = true
	$PlayerColl.disabled = false


func _physics_process(delta: float) -> void:
	var velocity = Vector2.ZERO
	#var collision_info = move_and_collide(velocity * delta)
	#if collision_info:
	#	velocity = velocity.bounce(collision_info.get_normal())
		
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1 
		
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size) 

	
	

func _process(delta:float) -> void:
		if Input.is_action_just_pressed("attack"):
			var rotation = 0
			if Input.is_action_pressed("attack_right"):
				rotation = 90
			elif Input.is_action_pressed("attack_left"):
				rotation = 270
			elif Input.is_action_pressed("attack_down"):
				rotation = 180
			elif Input.is_action_pressed("attack_up"):
				rotation = 0
			
			$Attack.set_rotation(deg_to_rad(rotation))
			$Attack.show()
			$Attack/AttackColl.disabled = false
			$Attack/AttackTimer.start()
						
			#This code is so fucking bad	
			if get_parent().attack_count % 2 == 0:
				attack_2.emit(rotation)
			if get_parent().attack_count % 3 == 0:
				attack_3.emit()
			if get_parent().attack_count % 4 == 0:
				attack_4.emit(rotation)
				
#This should be moved to the attack's own script
func _on_attack_timer_timeout() -> void:
	$Attack.hide()
	$Attack/AttackColl.disabled = true

#This should also be moved to attacks own script
func _on_attack_body_entered(body: Node2D) -> void:
	if (body.get_collision_layer() == 2):
		body.queue_free()
		enemy_hit.emit()
		$Attack.hide()
		$Attack/AttackColl.disabled = true


func _on_main_game_over() -> void:
	speed = 0
	$PlayerColl.disabled = true
	$Attack/AttackColl.disabled = true
	
	
