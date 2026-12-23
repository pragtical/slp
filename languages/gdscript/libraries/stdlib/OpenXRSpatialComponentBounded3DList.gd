## Object for storing the queries bounded3d result data.
class OpenXRSpatialComponentBounded3DList extends OpenXRSpatialComponentData:

  ## Returns the center of our bounding box for the entity at this `index`.
  func get_center_pose(index: int) -> Transform3D: pass

  ## Returns the size of our bounding box for the entity at this `index`.
  func get_size(index: int) -> Vector3: pass
