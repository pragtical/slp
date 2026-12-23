## A modification that rotates two bones using the law of cosines to reach the target.
class SkeletonModification2DTwoBoneIK extends SkeletonModification2D:

  ## Returns the `Bone2D` node that is being used as the first bone in the TwoBoneIK modification.
  func get_joint_one_bone2d_node() -> NodePath: pass

  ## Returns the index of the `Bone2D` node that is being used as the first bone in the TwoBoneIK modification.
  func get_joint_one_bone_idx() -> int: pass

  ## Returns the `Bone2D` node that is being used as the second bone in the TwoBoneIK modification.
  func get_joint_two_bone2d_node() -> NodePath: pass

  ## Returns the index of the `Bone2D` node that is being used as the second bone in the TwoBoneIK modification.
  func get_joint_two_bone_idx() -> int: pass

  ## Sets the `Bone2D` node that is being used as the first bone in the TwoBoneIK modification.
  func set_joint_one_bone2d_node(bone2d_node: NodePath) -> void: pass

  ## Sets the index of the `Bone2D` node that is being used as the first bone in the TwoBoneIK modification.
  func set_joint_one_bone_idx(bone_idx: int) -> void: pass

  ## Sets the `Bone2D` node that is being used as the second bone in the TwoBoneIK modification.
  func set_joint_two_bone2d_node(bone2d_node: NodePath) -> void: pass

  ## Sets the index of the `Bone2D` node that is being used as the second bone in the TwoBoneIK modification.
  func set_joint_two_bone_idx(bone_idx: int) -> void: pass

  ## If `true`, the bones in the modification will bend outward as opposed to inwards when contracting. If `false`, the bones will bend inwards when contracting.
  var flip_bend_direction: bool

  ## The maximum distance the target can be at. If the target is farther than this distance, the modification will solve as if it's at this maximum distance. When set to `0`, the modification will solve without distance constraints.
  var target_maximum_distance: float

  ## The minimum distance the target can be at. If the target is closer than this distance, the modification will solve as if it's at this minimum distance. When set to `0`, the modification will solve without distance constraints.
  var target_minimum_distance: float

  ## The NodePath to the node that is the target for the TwoBoneIK modification. This node is what the modification will use when bending the `Bone2D` nodes.
  var target_nodepath: NodePath
