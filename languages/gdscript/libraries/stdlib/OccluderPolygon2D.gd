## Defines a 2D polygon for LightOccluder2D.
class OccluderPolygon2D extends Resource:

  ## If `true`, closes the polygon. A closed OccluderPolygon2D occludes the light coming from any direction. An opened OccluderPolygon2D occludes the light only at its outline's direction.
  var closed: bool

  ## The culling mode to use.
  var cull_mode: int

  ## A `Vector2` array with the index for polygon's vertices positions.
  var polygon: PackedVector2Array

  ## Culling is disabled. See `cull_mode`.
  const CULL_DISABLED = 0

  ## Culling is performed in the clockwise direction. See `cull_mode`.
  const CULL_CLOCKWISE = 1

  ## Culling is performed in the counterclockwise direction. See `cull_mode`.
  const CULL_COUNTER_CLOCKWISE = 2
