## A virtual joystick control for touchscreen devices.
class VirtualJoystick extends Control:

  ## Emitted when the tip enters the deadzone after being outside of it.
  signal flick_canceled()

  ## Emitted when the tip moved outside the deadzone and the joystick is released. The `input_vector` contains the last input direction and strength before release. Its length is between `0.0` and `1.0`.
  signal flicked(input_vector: Vector2)

  ## Emitted when the joystick is pressed.
  signal pressed()

  ## Emitted when the joystick is released. The `input_vector` is the final input direction and strength, with a length between `0.0` and `1.0`.
  signal released(input_vector: Vector2)

  ## Emitted when the joystick is released without moving the tip.
  signal tapped()

  ## The action to trigger when the joystick is moved down.
  var action_down: StringName

  ## The action to trigger when the joystick is moved left.
  var action_left: StringName

  ## The action to trigger when the joystick is moved right.
  var action_right: StringName

  ## The action to trigger when the joystick is moved up.
  var action_up: StringName

  ## The multiplier applied to the joystick's radius that defines the clamp zone.
  var clampzone_ratio: float

  ## The ratio of the joystick size that defines the joystick deadzone. The joystick tip must move beyond this ratio before being considered active.
  var deadzone_ratio: float

  ## The initial position of the joystick as a ratio of the control's size. `(0, 0)` is top-left and `(1, 1)` is bottom-right.
  var initial_offset_ratio: Vector2

  ## The joystick mode to use.
  var joystick_mode: int

  ## The size of the joystick in pixels.
  var joystick_size: float

  ## The size of the joystick tip in pixels.
  var tip_size: float

  ## The visibility mode to use.
  var visibility_mode: int

  ## The joystick doesn't move.
  const JOYSTICK_FIXED = 0

  ## The joystick is moved to the initial touch position as long as it's within the joystick's bounds. It moves back to its original position when released.
  const JOYSTICK_DYNAMIC = 1

  ## The joystick is moved to the initial touch position as long as it's within the joystick's bounds. It will follow the touch input if it goes outside the joystick's range. It moves back to its original position when released.
  const JOYSTICK_FOLLOWING = 2

  ## The joystick is always visible.
  const VISIBILITY_ALWAYS = 0

  ## The joystick is only visible when being touched.
  const VISIBILITY_WHEN_TOUCHED = 1
