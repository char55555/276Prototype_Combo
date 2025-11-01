extends Area2D
signal enemy_near

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if (body.get_collision_layer() == 2):
		body.max_speed = 2
		body.apply_impulse(body.linear_velocity * -0.6)


func _on_body_exited(body: Node2D) -> void:
	if (body.get_collision_layer() == 2):
		body.max_speed = 10
		body.speed = 400
		
