## Provides parameters for `PhysicsServer3D.body_test_motion`.
class PhysicsTestMotionParameters3D extends RefCounted:

  ## If set to `true`, shapes of type `PhysicsServer3D.SHAPE_SEPARATION_RAY` are used to detect collisions and can stop the motion. Can be useful when snapping to the ground.
  var collide_separation_ray: bool

  ## Optional array of body `RID` to exclude from collision. Use `CollisionObject3D.get_rid` to get the `RID` associated with a `CollisionObject3D`-derived node.
  var exclude_bodies: RID[]

  ## Optional array of object unique instance ID to exclude from collision. See `Object.get_instance_id`.
  var exclude_objects: int[]

  ## Transform in global space where the motion should start. Usually set to `Node3D.global_transform` for the current body's transform.
  var from: Transform3D

  ## Increases the size of the shapes involved in the collision detection.
  var margin: float

  ## Maximum number of returned collisions, between `1` and `32`. Always returns the deepest detected collisions.
  var max_collisions: int

  ## Motion vector to define the length and direction of the motion to test.
  var motion: Vector3

  ## If set to `true`, any depenetration from the recovery phase is reported as a collision; this is used e.g. by `CharacterBody3D` for improving floor detection during floor snapping.
  var recovery_as_collision: bool
