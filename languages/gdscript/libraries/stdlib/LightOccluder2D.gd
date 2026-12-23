## Occludes light cast by a Light2D, casting shadows.
class LightOccluder2D extends Node2D:

  ## The `OccluderPolygon2D` used to compute the shadow.
  var occluder: OccluderPolygon2D

  ## The LightOccluder2D's occluder light mask. The LightOccluder2D will cast shadows only from Light2D(s) that have the same light mask(s).
  var occluder_light_mask: int

  ## If enabled, the occluder will be part of a real-time generated signed distance field that can be used in custom shaders.
  var sdf_collision: bool
