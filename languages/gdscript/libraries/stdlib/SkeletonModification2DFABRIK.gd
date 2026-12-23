## A modification that uses FABRIK to manipulate a series of `Bone2D` nodes to reach a target.
class SkeletonModification2DFABRIK extends SkeletonModification2D:

  ## Returns the `Bone2D` node assigned to the FABRIK joint at `joint_idx`.
  func get_fabrik_joint_bone2d_node(joint_idx: int) -> NodePath: pass

  ## Returns the index of the `Bone2D` node assigned to the FABRIK joint at `joint_idx`.
  func get_fabrik_joint_bone_index(joint_idx: int) -> int: pass

  ## Returns the magnet position vector for the joint at `joint_idx`.
  func get_fabrik_joint_magnet_position(joint_idx: int) -> Vector2: pass

  ## Returns whether the joint is using the target's rotation rather than allowing FABRIK to rotate the joint. This option only applies to the tip/final joint in the chain.
  func get_fabrik_joint_use_target_rotation(joint_idx: int) -> bool: pass

  ## Sets the `Bone2D` node assigned to the FABRIK joint at `joint_idx`.
  func set_fabrik_joint_bone2d_node(joint_idx: int, bone2d_nodepath: NodePath) -> void: pass

  ## Sets the bone index, `bone_idx`, of the FABRIK joint at `joint_idx`. When possible, this will also update the `bone2d_node` of the FABRIK joint based on data provided by the linked skeleton.
  func set_fabrik_joint_bone_index(joint_idx: int, bone_idx: int) -> void: pass

  ## Sets the magnet position vector for the joint at `joint_idx`.
  func set_fabrik_joint_magnet_position(joint_idx: int, magnet_position: Vector2) -> void: pass

  ## Sets whether the joint at `joint_idx` will use the target node's rotation rather than letting FABRIK rotate the node.
  func set_fabrik_joint_use_target_rotation(joint_idx: int, use_target_rotation: bool) -> void: pass

  ## The number of FABRIK joints in the FABRIK modification.
  var fabrik_data_chain_length: int

  ## The NodePath to the node that is the target for the FABRIK modification. This node is what the FABRIK chain will attempt to rotate the bone chain to.
  var target_nodepath: NodePath
