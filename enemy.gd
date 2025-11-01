extends RigidBody2D
@export var player:CharacterBody2D
var speed = 400
var max_speed = 10

var velocity = Vector2(250, 250)
# Called when the node enters the scene tree for the first time.



func _ready() -> void:
	gravity_scale = 0;
	contact_monitor = true;
	max_contacts_reported = 3

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func set_player(p:CharacterBody2D):
	player = p 
	
func _physics_process(delta):
	velocity += player.position - position 
	velocity.normalized()
	velocity = velocity.limit_length(max_speed)
	apply_force(velocity * delta * speed) 
	#move_and_collide(velocity * delta * speed)


func _on_body_entered(body: Node) -> void:
	if body == player:
		get_parent().player_hurt()

func _notification(what):
	if (what == NOTIFICATION_PREDELETE):
		get_parent().powerup_spawn(position.x, position.y)
