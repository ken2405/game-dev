extends KinematicBody2D

var motion = Vector2(0,0)
const SPEED = 500

func _ready():
	pass 

func _physics_process(delta):
	if Input.is_action_pressed("move_right") and not Input.is_action_pressed("move_left"):
		motion.x = SPEED
		$AnimatedSprite.play("walk_side")
		$AnimatedSprite.flip_h= false
	elif Input.is_action_pressed("move_left") and not Input.is_action_pressed("move_right"):
		motion.x = -SPEED
		$AnimatedSprite.play("walk_side")
		$AnimatedSprite.flip_h= true
	elif Input.is_action_pressed("move_up") and not Input.is_action_pressed("move_down"):
		motion.y = -SPEED
		$AnimatedSprite.play("walk_up")
	elif Input.is_action_pressed("move_down") and not Input.is_action_pressed("move_up"):
		motion.y = SPEED
		$AnimatedSprite.play("walk_down")
	else:
		motion.x =0
		motion.y =0
		$AnimatedSprite.play("idle")
	move_and_slide(motion)
	
	

