extends Area2D

var speed = 30
var direction = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position.x = get_parent().player.position.x
	position.y = get_parent().player.position.y
	scale.x = 2
	scale.y = 2
	$BombSprite.play()
	$BombColl.disabled = true
	
func set_dir(d:int):
	direction = d
	print("dir:",d)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $BombSprite.frame == 5:
		speed = 0
		scale.x = 6
		scale.y = 6
		$BombColl.disabled = false
	if $BombSprite.frame == 9:
		queue_free()
	#This may be the worst code in the
	
func _physics_process(delta: float) -> void:
	if (direction == 90):
		position += transform.x * speed * delta
	elif (direction == 270):
		position -= transform.x * speed * delta
	elif (direction == 180):
		position += transform.y * speed * delta
	elif (direction == 0):
		position -= transform.y * speed * delta


func _on_body_entered(body: Node2D) -> void:
	if (body.get_collision_layer() == 2):
		body.queue_free()
		get_parent().a_hit()
	
