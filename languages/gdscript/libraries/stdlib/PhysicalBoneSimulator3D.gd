## Node that can be the parent of `PhysicalBone3D` and can apply the simulation results to `Skeleton3D`.
class PhysicalBoneSimulator3D extends SkeletonModifier3D:

  ## Returns a boolean that indicates whether the `PhysicalBoneSimulator3D` is running and simulating.
  func is_simulating_physics() -> bool: pass

  ## Adds a collision exception to the physical bone.
  func physical_bones_add_collision_exception(exception: RID) -> void: pass

  ## Removes a collision exception to the physical bone.
  func physical_bones_remove_collision_exception(exception: RID) -> void: pass

  ## Tells the `PhysicalBone3D` nodes in the Skeleton to start simulating and reacting to the physics world.
  func physical_bones_start_simulation(bones: StringName[] = []) -> void: pass

  ## Tells the `PhysicalBone3D` nodes in the Skeleton to stop simulating.
  func physical_bones_stop_simulation() -> void: pass
