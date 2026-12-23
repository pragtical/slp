## A modification that rotates a `Bone2D` node to look at a target.
class SkeletonModification2DLookAt extends SkeletonModification2D:

  ## Returns the amount of additional rotation that is applied after the LookAt modification executes.
  func get_additional_rotation() -> float: pass

  ## Returns whether the constraints to this modification are inverted or not.
  func get_constraint_angle_invert() -> bool: pass

  ## Returns the constraint's maximum allowed angle.
  func get_constraint_angle_max() -> float: pass

  ## Returns the constraint's minimum allowed angle.
  func get_constraint_angle_min() -> float: pass

  ## Returns `true` if the LookAt modification is using constraints.
  func get_enable_constraint() -> bool: pass

  ## Sets the amount of additional rotation that is to be applied after executing the modification. This allows for offsetting the results by the inputted rotation amount.
  func set_additional_rotation(rotation: float) -> void: pass

  ## When `true`, the modification will use an inverted joint constraint.
  func set_constraint_angle_invert(invert: bool) -> void: pass

  ## Sets the constraint's maximum allowed angle.
  func set_constraint_angle_max(angle_max: float) -> void: pass

  ## Sets the constraint's minimum allowed angle.
  func set_constraint_angle_min(angle_min: float) -> void: pass

  ## Sets whether this modification will use constraints or not. When `true`, constraints will be applied when solving the LookAt modification.
  func set_enable_constraint(enable_constraint: bool) -> void: pass

  ## The `Bone2D` node that the modification will operate on.
  var bone2d_node: NodePath

  ## The index of the `Bone2D` node that the modification will operate on.
  var bone_index: int

  ## The NodePath to the node that is the target for the LookAt modification. This node is what the modification will rotate the `Bone2D` to.
  var target_nodepath: NodePath
