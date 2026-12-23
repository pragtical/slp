## An OpenXR action.
class OpenXRAction extends Resource:

  ## The type of action.
  var action_type: int

  ## The localized description of this action.
  var localized_name: String

  ## A collections of toplevel paths to which this action can be bound.
  var toplevel_paths: PackedStringArray

  ## This action provides a boolean value.
  const OPENXR_ACTION_BOOL = 0

  ## This action provides a float value between `0.0` and `1.0` for any analog input such as triggers.
  const OPENXR_ACTION_FLOAT = 1

  ## This action provides a `Vector2` value and can be bound to embedded trackpads and joysticks.
  const OPENXR_ACTION_VECTOR2 = 2

  ## Select a pose action to track position and orientation.
  const OPENXR_ACTION_POSE = 3
