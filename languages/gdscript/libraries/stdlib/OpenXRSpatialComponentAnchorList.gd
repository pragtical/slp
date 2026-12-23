## Object for storing the queries anchor result data.
class OpenXRSpatialComponentAnchorList extends OpenXRSpatialComponentData:

  ## Returns the transform for the entity at this `index`.
  func get_entity_pose(index: int) -> Transform3D: pass
