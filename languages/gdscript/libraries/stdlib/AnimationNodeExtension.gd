## Base class for extending `AnimationRootNode`s from GDScript, C#, or C++.
class AnimationNodeExtension extends AnimationNode:

  ## A version of the `AnimationNode._process` method that is meant to be overridden by custom nodes. It returns a `PackedFloat32Array` with the processed animation data.
  func _process_animation_node(playback_info: PackedFloat64Array, test_only: bool) -> PackedFloat32Array: pass

  ## Returns the animation's remaining time for the given node info. For looping animations, it will only return the remaining time if `break_loop` is `true`, a large integer value will be returned otherwise.
  static func get_remaining_time(node_info: PackedFloat32Array, break_loop: bool) -> float: pass

  ## Returns `true` if the animation for the given `node_info` is looping.
  static func is_looping(node_info: PackedFloat32Array) -> bool: pass
