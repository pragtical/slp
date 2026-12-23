## Holds physics-related properties of a surface, namely its roughness and bounciness.
class PhysicsMaterial extends Resource:

  ## If `true`, subtracts the bounciness from the colliding object's bounciness instead of adding it.
  var absorbent: bool

  ## The body's bounciness. Values range from `0` (no bounce) to `1` (full bounciness).
  var bounce: float

  ## The body's friction. Values range from `0` (frictionless) to `1` (maximum friction).
  var friction: float

  ## If `true`, the physics engine will use the friction of the object marked as "rough" when two objects collide. If `false`, the physics engine will use the lowest friction of all colliding objects instead. If `true` for both colliding objects, the physics engine will use the highest friction.
  var rough: bool
