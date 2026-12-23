## A 2D physics body that can't be moved by external forces. When moved manually, it affects other bodies in its path.
class AnimatableBody2D extends StaticBody2D:

  ## If `true`, the body's movement will be synchronized to the physics frame. This is useful when animating movement via `AnimationPlayer`, for example on moving platforms. Do not use together with `PhysicsBody2D.move_and_collide`.
  var sync_to_physics: bool
