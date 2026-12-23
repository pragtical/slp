## Represents the result of a 3D pathfinding query.
class NavigationPathQueryResult3D extends RefCounted:

  ## Reset the result object to its initial state. This is useful to reuse the object across multiple queries.
  func reset() -> void: pass

  ## The resulting path array from the navigation query. All path array positions are in global coordinates. Without customized query parameters this is the same path as returned by `NavigationServer3D.map_get_path`.
  var path: PackedVector3Array

  ## Returns the length of the path.
  var path_length: float

  ## The `ObjectID`s of the `Object`s which manage the regions and links each point of the path goes through.
  var path_owner_ids: PackedInt64Array

  ## The `RID`s of the regions and links that each point of the path goes through.
  var path_rids: RID[]

  ## The type of navigation primitive (region or link) that each point of the path goes through.
  var path_types: PackedInt32Array

  ## This segment of the path goes through a region.
  const PATH_SEGMENT_TYPE_REGION = 0

  ## This segment of the path goes through a link.
  const PATH_SEGMENT_TYPE_LINK = 1
