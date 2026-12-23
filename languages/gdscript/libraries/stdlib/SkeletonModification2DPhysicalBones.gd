## A modification that applies the transforms of `PhysicalBone2D` nodes to `Bone2D` nodes.
class SkeletonModification2DPhysicalBones extends SkeletonModification2D:

  ## Empties the list of `PhysicalBone2D` nodes and populates it with all `PhysicalBone2D` nodes that are children of the `Skeleton2D`.
  func fetch_physical_bones() -> void: pass

  ## Returns the `PhysicalBone2D` node at `joint_idx`.
  func get_physical_bone_node(joint_idx: int) -> NodePath: pass

  ## Sets the `PhysicalBone2D` node at `joint_idx`.
  func set_physical_bone_node(joint_idx: int, physicalbone2d_node: NodePath) -> void: pass

  ## Tell the `PhysicalBone2D` nodes to start simulating and interacting with the physics world.
  func start_simulation(bones: StringName[] = []) -> void: pass

  ## Tell the `PhysicalBone2D` nodes to stop simulating and interacting with the physics world.
  func stop_simulation(bones: StringName[] = []) -> void: pass

  ## The number of `PhysicalBone2D` nodes linked in this modification.
  var physical_bone_chain_length: int
