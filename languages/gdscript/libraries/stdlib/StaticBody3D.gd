## A 3D physics body that can't be moved by external forces. When moved manually, it doesn't affect other bodies in its path.
class StaticBody3D extends PhysicsBody3D:

  ## The body's constant angular velocity. This does not rotate the body, but affects touching bodies, as if it were rotating.
  var constant_angular_velocity: Vector3

  ## The body's constant linear velocity. This does not move the body, but affects touching bodies, as if it were moving.
  var constant_linear_velocity: Vector3

  ## The physics material override for the body.
  var physics_material_override: PhysicsMaterial
