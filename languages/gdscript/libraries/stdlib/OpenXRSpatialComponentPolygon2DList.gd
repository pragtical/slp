## Object for storing the queries polygon2d result data.
class OpenXRSpatialComponentPolygon2DList extends OpenXRSpatialComponentData:

  ## Returns the transform for positioning our polygon for the entity at this `index`.
  func get_transform(index: int) -> Transform3D: pass

  ## Returns the polygon vertices for the entity at this `index`.
  func get_vertices(snapshot: RID, index: int) -> PackedVector2Array: pass
