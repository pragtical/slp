## Object for storing the queries bounded2d result data.
class OpenXRSpatialComponentBounded2DList extends OpenXRSpatialComponentData:

  ## Returns the center of our bounding rectangle for the entity at this `index`.
  func get_center_pose(index: int) -> Transform3D: pass

  ## Returns the size of our bounding rectangle for the entity at this `index`.
  func get_size(index: int) -> Vector2: pass
