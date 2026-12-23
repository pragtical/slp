## A modification that jiggles `Bone2D` nodes as they move towards a target.
class SkeletonModification2DJiggle extends SkeletonModification2D:

  ## Returns the collision mask used by the Jiggle modifier when collisions are enabled.
  func get_collision_mask() -> int: pass

  ## Returns the `Bone2D` node assigned to the Jiggle joint at `joint_idx`.
  func get_jiggle_joint_bone2d_node(joint_idx: int) -> NodePath: pass

  ## Returns the index of the `Bone2D` node assigned to the Jiggle joint at `joint_idx`.
  func get_jiggle_joint_bone_index(joint_idx: int) -> int: pass

  ## Returns the amount of damping of the Jiggle joint at `joint_idx`.
  func get_jiggle_joint_damping(joint_idx: int) -> float: pass

  ## Returns a `Vector2` representing the amount of gravity the Jiggle joint at `joint_idx` is influenced by.
  func get_jiggle_joint_gravity(joint_idx: int) -> Vector2: pass

  ## Returns the amount of mass of the jiggle joint at `joint_idx`.
  func get_jiggle_joint_mass(joint_idx: int) -> float: pass

  ## Returns a boolean that indicates whether the joint at `joint_idx` is overriding the default Jiggle joint data defined in the modification.
  func get_jiggle_joint_override(joint_idx: int) -> bool: pass

  ## Returns the stiffness of the Jiggle joint at `joint_idx`.
  func get_jiggle_joint_stiffness(joint_idx: int) -> float: pass

  ## Returns a boolean that indicates whether the joint at `joint_idx` is using gravity or not.
  func get_jiggle_joint_use_gravity(joint_idx: int) -> bool: pass

  ## Returns whether the jiggle modifier is taking physics colliders into account when solving.
  func get_use_colliders() -> bool: pass

  ## Resets the internal jiggle simulation state to the current bone positions, clearing velocity, acceleration, and accumulated forces.
  func reset() -> void: pass

  ## Sets the collision mask that the Jiggle modifier will use when reacting to colliders, if the Jiggle modifier is set to take colliders into account.
  func set_collision_mask(collision_mask: int) -> void: pass

  ## Sets the `Bone2D` node assigned to the Jiggle joint at `joint_idx`.
  func set_jiggle_joint_bone2d_node(joint_idx: int, bone2d_node: NodePath) -> void: pass

  ## Sets the bone index, `bone_idx`, of the Jiggle joint at `joint_idx`. When possible, this will also update the `bone2d_node` of the Jiggle joint based on data provided by the linked skeleton.
  func set_jiggle_joint_bone_index(joint_idx: int, bone_idx: int) -> void: pass

  ## Sets the amount of damping of the Jiggle joint at `joint_idx`.
  func set_jiggle_joint_damping(joint_idx: int, damping: float) -> void: pass

  ## Sets the gravity vector of the Jiggle joint at `joint_idx`.
  func set_jiggle_joint_gravity(joint_idx: int, gravity: Vector2) -> void: pass

  ## Sets the of mass of the Jiggle joint at `joint_idx`.
  func set_jiggle_joint_mass(joint_idx: int, mass: float) -> void: pass

  ## Sets whether the Jiggle joint at `joint_idx` should override the default Jiggle joint settings. Setting this to `true` will make the joint use its own settings rather than the default ones attached to the modification.
  func set_jiggle_joint_override(joint_idx: int, override: bool) -> void: pass

  ## Sets the of stiffness of the Jiggle joint at `joint_idx`.
  func set_jiggle_joint_stiffness(joint_idx: int, stiffness: float) -> void: pass

  ## Sets whether the Jiggle joint at `joint_idx` should use gravity.
  func set_jiggle_joint_use_gravity(joint_idx: int, use_gravity: bool) -> void: pass

  ## If `true`, the Jiggle modifier will take colliders into account, keeping them from entering into these collision objects.
  func set_use_colliders(use_colliders: bool) -> void: pass

  ## The default amount of damping applied to the Jiggle joints, if they are not overridden. Higher values lead to more of the calculated velocity being applied.
  var damping: float

  ## The default amount of gravity applied to the Jiggle joints, if they are not overridden.
  var gravity: Vector2

  ## The amount of Jiggle joints in the Jiggle modification.
  var jiggle_data_chain_length: int

  ## The default amount of mass assigned to the Jiggle joints, if they are not overridden. Higher values lead to faster movements and more overshooting.
  var mass: float

  ## The default amount of stiffness assigned to the Jiggle joints, if they are not overridden. Higher values act more like springs, quickly moving into the correct position.
  var stiffness: float

  ## The NodePath to the node that is the target for the Jiggle modification. This node is what the Jiggle chain will attempt to rotate the bone chain to.
  var target_nodepath: NodePath

  ## Whether the gravity vector, `gravity`, should be applied to the Jiggle joints, assuming they are not overriding the default settings.
  var use_gravity: bool
