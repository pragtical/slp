## Flat 2D polygon shape for use with occlusion culling in `OccluderInstance3D`.
class PolygonOccluder3D extends Occluder3D:

  ## The polygon to use for occlusion culling. The polygon can be convex or concave, but it should have as few points as possible to maximize performance.
  var polygon: PackedVector2Array
