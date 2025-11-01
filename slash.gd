extends Area2D



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position.x = get_parent().player.position.x
	position.y = get_parent().player.position.y
	$SlashTime.start()
	



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotation += deg_to_rad(10)
	position.x = get_parent().player.position.x
	position.y = get_parent().player.position.y
	

	
func _on_body_entered(body: Node2D) -> void:
	if (body.get_collision_layer() == 2):
		body.queue_free()
		get_parent().a_hit()
	


func _on_slash_time_timeout() -> void:
	queue_free()
