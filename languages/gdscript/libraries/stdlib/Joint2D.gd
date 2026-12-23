## Abstract base class for all 2D physics joints.
class Joint2D extends Node2D:

  ## Returns the joint's internal `RID` from the `PhysicsServer2D`.
  func get_rid() -> RID: pass

  ## When `node_a` and `node_b` move in different directions the `bias` controls how fast the joint pulls them back to their original position. The lower the `bias` the more the two bodies can pull on the joint.
  var bias: float

  ## If `true`, the two bodies bound together do not collide with each other.
  var disable_collision: bool

  ## Path to the first body (A) attached to the joint. The node must inherit `PhysicsBody2D`.
  var node_a: NodePath

  ## Path to the second body (B) attached to the joint. The node must inherit `PhysicsBody2D`.
  var node_b: NodePath
