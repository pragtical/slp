## A 2D physics body that can't be moved by external forces. When moved manually, it doesn't affect other bodies in its path.
class StaticBody2D extends PhysicsBody2D:

  ## The body's constant angular velocity. This does not rotate the body, but affects touching bodies, as if it were rotating.
  var constant_angular_velocity: float

  ## The body's constant linear velocity. This does not move the body, but affects touching bodies, as if it were moving.
  var constant_linear_velocity: Vector2

  ## The physics material override for the body.
  var physics_material_override: PhysicsMaterial
