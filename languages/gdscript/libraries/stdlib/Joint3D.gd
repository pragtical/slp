## Abstract base class for all 3D physics joints.
class Joint3D extends Node3D:

  ## Returns the joint's internal `RID` from the `PhysicsServer3D`.
  func get_rid() -> RID: pass

  ## If `true`, the two bodies bound together do not collide with each other.
  var exclude_nodes_from_collision: bool

  ## Path to the first node (A) attached to the joint. The node must inherit `PhysicsBody3D`.
  var node_a: NodePath

  ## Path to the second node (B) attached to the joint. The node must inherit `PhysicsBody3D`.
  var node_b: NodePath

  ## The priority specifies how accurately a joint is solved. Generally, higher values improve accuracy. This has very different implementations between Godot Physics and Jolt Physics:
  var solver_priority: int
