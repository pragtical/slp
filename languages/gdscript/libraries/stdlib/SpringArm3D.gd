## A 3D raycast that dynamically moves its children near the collision point.
class SpringArm3D extends Node3D:

  ## Adds the `PhysicsBody3D` object with the given `RID` to the list of `PhysicsBody3D` objects excluded from the collision check.
  func add_excluded_object(RID: RID) -> void: pass

  ## Clears the list of `PhysicsBody3D` objects excluded from the collision check.
  func clear_excluded_objects() -> void: pass

  ## Returns the spring arm's current length.
  func get_hit_length() -> float: pass

  ## Removes the given `RID` from the list of `PhysicsBody3D` objects excluded from the collision check.
  func remove_excluded_object(RID: RID) -> bool: pass

  ## The layers against which the collision check will be done. See [url=$DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks]Collision layers and masks[/url] in the documentation for more information.
  var collision_mask: int

  ## When the collision check is made, a candidate length for the SpringArm3D is given.
  var margin: float

  ## The `Shape3D` to use for the SpringArm3D.
  var shape: Shape3D

  ## The maximum extent of the SpringArm3D. This is used as a length for both the ray and the shape cast used internally to calculate the desired position of the SpringArm3D's child nodes.
  var spring_length: float
