## A joint used with `Skeleton2D` to control and animate other nodes.
class Bone2D extends Node2D:

  ## Resets the bone to the rest pose. This is equivalent to setting `Node2D.transform` to `rest`.
  func apply_rest() -> void: pass

  ## Returns whether this `Bone2D` is going to autocalculate its length and bone angle using its first `Bone2D` child node, if one exists. If there are no `Bone2D` children, then it cannot autocalculate these values and will print a warning.
  func get_autocalculate_length_and_angle() -> bool: pass

  ## Returns the angle of the bone in the `Bone2D`.
  func get_bone_angle() -> float: pass

  ## Returns the node's index as part of the entire skeleton. See `Skeleton2D`.
  func get_index_in_skeleton() -> int: pass

  ## Returns the length of the bone in the `Bone2D` node.
  func get_length() -> float: pass

  ## Returns the node's `rest` `Transform2D` if it doesn't have a parent, or its rest pose relative to its parent.
  func get_skeleton_rest() -> Transform2D: pass

  ## When set to `true`, the `Bone2D` node will attempt to automatically calculate the bone angle and length using the first child `Bone2D` node, if one exists. If none exist, the `Bone2D` cannot automatically calculate these values and will print a warning.
  func set_autocalculate_length_and_angle(auto_calculate: bool) -> void: pass

  ## Sets the bone angle for the `Bone2D`. This is typically set to the rotation from the `Bone2D` to a child `Bone2D` node.
  func set_bone_angle(angle: float) -> void: pass

  ## Sets the length of the bone in the `Bone2D`.
  func set_length(length: float) -> void: pass

  ## Rest transform of the bone. You can reset the node's transforms to this value using `apply_rest`.
  var rest: Transform2D
