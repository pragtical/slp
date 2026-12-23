## Object for storing the queries plane semantic label result data.
class OpenXRSpatialComponentPlaneSemanticLabelList extends OpenXRSpatialComponentData:

  ## Returns the plane semantic label for the parent entity at this `index`.
  func get_plane_semantic_label(index: int) -> int: pass

  ## Uncategorized plane.
  const PLANE_SEMANTIC_LABEL_UNCATEGORIZED = 1

  ## Plane represents a floor.
  const PLANE_SEMANTIC_LABEL_FLOOR = 2

  ## Plane represents a wall.
  const PLANE_SEMANTIC_LABEL_WALL = 3

  ## Plane represents a ceiling.
  const PLANE_SEMANTIC_LABEL_CEILING = 4

  ## Plane represents the surface of a table.
  const PLANE_SEMANTIC_LABEL_TABLE = 5
