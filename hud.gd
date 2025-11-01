extends Node
var enemies_killed:int
var hit_combo:int
var health:int
#var nextAttack:String


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func set_values(E:int, C:int, HP:int):
	enemies_killed = E
	hit_combo = C
	health = HP
	#nextAttack = N

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$EnemiesKilledC/EnemiesKilledL.text = "Kills: " + str(enemies_killed)
	$HitComboC/HitComboL.text = ("Hit Combo: " + str(hit_combo))
	$HealthC/HealthL.text = ("hp: "+str(health))
	#$NextAttackC/NextAttackL.text = nextAttack 


func _on_main_game_over() -> void:
	$GameOver.visible = true
