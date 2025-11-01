extends Area2D

@export var speed = 150
var dir = 270
var direction

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position.x = get_parent().player.position.x
	position.y = get_parent().player.position.y
	
	show()
	#set_rotation(deg_to_rad(dir))
	$GunColl.disabled = false
	if (dir == 90):
		direction = 1
	elif (dir == 270):
		direction = 2
	elif (dir == 180):
		direction = 3
	elif (dir == 0):
		direction = 4
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	if (direction == 1):
		position += transform.x * speed * delta
	elif (direction == 2):
		position -= transform.x * speed * delta
	elif (direction == 3):
		position += transform.y * speed * delta
	elif (direction == 4):
		position -= transform.y * speed * delta

func _on_body_entered(body: Node2D) -> void:
	if (body.get_collision_layer() == 2):
		body.queue_free()
		get_parent().a_hit()
		queue_free()
		
func set_dir(d:int):
	dir = d
		
