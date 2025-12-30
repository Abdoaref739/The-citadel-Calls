extends CharacterBody2D

const SPEED = 100.0
const JUMP_VELOCITY = -200.0

func _ready() -> void:
	print("done")
	$AnimatedSprite2D.play("gain_consiousness");
	
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		$AnimatedSprite2D.play("idle");

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		$AnimatedSprite2D.play("run");
		if velocity.x < 0:
			$AnimatedSprite2D.flip_h = true;
		elif velocity.x > 0:
			$AnimatedSprite2D.flip_h = false;
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		$AnimatedSprite2D.play("idle")

	move_and_slide()
var i = 0
func _on_attackbox_area_entered(area: Area2D) -> void:
	var enemy = area.get_parent() as AnimatedSprite2D
	if area.name == "enemy_area":
		if enemy:
			enemy.play("hit")
			i += 1
			print(i)
			if i == 2:
				enemy.queue_free()
				
				
var coin_count = 0
func _on_area_2d_area_entered(area: Area2D) -> void:
	var _coin = area.get_parent() as AnimatedSprite2D
	if area.name == "Area2D":
		coin_count += 1
		print("U have collected ", coin_count,  "coins")
