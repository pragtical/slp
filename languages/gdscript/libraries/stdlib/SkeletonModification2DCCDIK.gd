## A modification that uses CCDIK to manipulate a series of bones to reach a target in 2D.
class SkeletonModification2DCCDIK extends SkeletonModification2D:

  ## Returns the `Bone2D` node assigned to the CCDIK joint at `joint_idx`.
  func get_ccdik_joint_bone2d_node(joint_idx: int) -> NodePath: pass

  ## Returns the index of the `Bone2D` node assigned to the CCDIK joint at `joint_idx`.
  func get_ccdik_joint_bone_index(joint_idx: int) -> int: pass

  ## Returns whether the CCDIK joint at `joint_idx` uses an inverted joint constraint. See `set_ccdik_joint_constraint_angle_invert` for details.
  func get_ccdik_joint_constraint_angle_invert(joint_idx: int) -> bool: pass

  ## Returns the maximum angle constraint for the joint at `joint_idx`.
  func get_ccdik_joint_constraint_angle_max(joint_idx: int) -> float: pass

  ## Returns the minimum angle constraint for the joint at `joint_idx`.
  func get_ccdik_joint_constraint_angle_min(joint_idx: int) -> float: pass

  ## Returns whether angle constraints on the CCDIK joint at `joint_idx` are enabled.
  func get_ccdik_joint_enable_constraint(joint_idx: int) -> bool: pass

  ## Returns whether the joint at `joint_idx` is set to rotate from the joint, `true`, or to rotate from the tip, `false`. The default is to rotate from the tip.
  func get_ccdik_joint_rotate_from_joint(joint_idx: int) -> bool: pass

  ## Sets the `Bone2D` node assigned to the CCDIK joint at `joint_idx`.
  func set_ccdik_joint_bone2d_node(joint_idx: int, bone2d_nodepath: NodePath) -> void: pass

  ## Sets the bone index, `bone_idx`, of the CCDIK joint at `joint_idx`. When possible, this will also update the `bone2d_node` of the CCDIK joint based on data provided by the linked skeleton.
  func set_ccdik_joint_bone_index(joint_idx: int, bone_idx: int) -> void: pass

  ## Sets whether the CCDIK joint at `joint_idx` uses an inverted joint constraint.
  func set_ccdik_joint_constraint_angle_invert(joint_idx: int, invert: bool) -> void: pass

  ## Sets the maximum angle constraint for the joint at `joint_idx`.
  func set_ccdik_joint_constraint_angle_max(joint_idx: int, angle_max: float) -> void: pass

  ## Sets the minimum angle constraint for the joint at `joint_idx`.
  func set_ccdik_joint_constraint_angle_min(joint_idx: int, angle_min: float) -> void: pass

  ## Determines whether angle constraints on the CCDIK joint at `joint_idx` are enabled. When `true`, constraints will be enabled and taken into account when solving.
  func set_ccdik_joint_enable_constraint(joint_idx: int, enable_constraint: bool) -> void: pass

  ## Sets whether the joint at `joint_idx` is set to rotate from the joint, `true`, or to rotate from the tip, `false`.
  func set_ccdik_joint_rotate_from_joint(joint_idx: int, rotate_from_joint: bool) -> void: pass

  ## The number of CCDIK joints in the CCDIK modification.
  var ccdik_data_chain_length: int

  ## The NodePath to the node that is the target for the CCDIK modification. This node is what the CCDIK chain will attempt to rotate the bone chain to.
  var target_nodepath: NodePath

  ## The end position of the CCDIK chain. Typically, this should be a child of a `Bone2D` node attached to the final `Bone2D` in the CCDIK chain.
  var tip_nodepath: NodePath
