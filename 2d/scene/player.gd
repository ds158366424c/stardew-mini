extends CharacterBody2D

const NORMAL_ANIMATION_PREFIX := &"normal"

@onready var body_sprite : AnimatedSprite2D = $BodySprite

var facing_suffix: StringName = &"right"

#玩家移动速度 单位是像素/秒
@export var move_speed: float = 120.0

func _ready() -> void:
	_update_animation()

func _physics_process(_delta: float) -> void:
	#读取四方向输入，并得到标准八方向输入变量
	var move_input := Input.get_vector("move_left","move_right","move_up","move_down")
	velocity = move_input * move_speed
	move_and_slide()
	
	if move_input != Vector2.ZERO:
		facing_suffix = _vector_to_facing_suffix(move_input)
	_update_animation()

func  _update_animation() -> void:
	var animation_name := StringName("%s_%s" % [NORMAL_ANIMATION_PREFIX, facing_suffix])
	
	if not body_sprite.sprite_frames.has_animation(animation_name):
		push_warning("missing player animation: %s" % animation_name)
		return
	if body_sprite.animation != animation_name:
		body_sprite.play(animation_name)
		
func _vector_to_facing_suffix(direction: Vector2) -> StringName:
	if abs(direction.x) >= abs(direction.y):
		return &"right" if direction.x > 0.0 else &"left"
		
	return &"down" if direction.y > 0.0 else &"up"
 
