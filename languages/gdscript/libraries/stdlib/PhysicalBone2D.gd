## A `RigidBody2D`-derived node used to make `Bone2D`s in a `Skeleton2D` react to physics.
class PhysicalBone2D extends RigidBody2D:

  ## Returns the first `Joint2D` child node, if one exists. This is mainly a helper function to make it easier to get the `Joint2D` that the `PhysicalBone2D` is autoconfiguring.
  func get_joint() -> Joint2D: pass

  ## Returns a boolean that indicates whether the `PhysicalBone2D` is running and simulating using the Godot 2D physics engine. When `true`, the PhysicalBone2D node is using physics.
  func is_simulating_physics() -> bool: pass

  ## If `true`, the `PhysicalBone2D` will automatically configure the first `Joint2D` child node. The automatic configuration is limited to setting up the node properties and positioning the `Joint2D`.
  var auto_configure_joint: bool

  ## The index of the `Bone2D` that this `PhysicalBone2D` should simulate.
  var bone2d_index: int

  ## The `NodePath` to the `Bone2D` that this `PhysicalBone2D` should simulate.
  var bone2d_nodepath: NodePath

  ## If `true`, the `PhysicalBone2D` will keep the transform of the bone it is bound to when simulating physics.
  var follow_bone_when_simulating: bool

  ## If `true`, the `PhysicalBone2D` will start simulating using physics. If `false`, the `PhysicalBone2D` will follow the transform of the `Bone2D` node.
  var simulate_physics: bool
