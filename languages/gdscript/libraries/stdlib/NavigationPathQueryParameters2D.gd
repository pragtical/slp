## Provides parameters for 2D navigation path queries.
class NavigationPathQueryParameters2D extends RefCounted:

  ## The list of region `RID`s that will be excluded from the path query. Use `NavigationRegion2D.get_rid` to get the `RID` associated with a `NavigationRegion2D` node.
  var excluded_regions: RID[]

  ## The list of region `RID`s that will be included by the path query. Use `NavigationRegion2D.get_rid` to get the `RID` associated with a `NavigationRegion2D` node. If left empty all regions are included. If a region ends up being both included and excluded at the same time it will be excluded.
  var included_regions: RID[]

  ## The navigation map `RID` used in the path query.
  var map: RID

  ## Additional information to include with the navigation path.
  var metadata_flags: int

  ## The navigation layers the query will use (as a bitmask).
  var navigation_layers: int

  ## The path postprocessing applied to the raw path corridor found by the `pathfinding_algorithm`.
  var path_postprocessing: int

  ## The maximum allowed length of the returned path in world units. A path will be clipped when going over this length. A value of `0` or below counts as disabled.
  var path_return_max_length: float

  ## The maximum allowed radius in world units that the returned path can be from the path start. The path will be clipped when going over this radius. A value of `0` or below counts as disabled.
  var path_return_max_radius: float

  ## The maximum distance a searched polygon can be away from the start polygon before the pathfinding cancels the search for a path to the (possibly unreachable or very far away) target position polygon. In this case the pathfinding resets and builds a path from the start polygon to the polygon that was found closest to the target position so far. A value of `0` or below counts as unlimited. In case of unlimited the pathfinding will search all polygons connected with the start polygon until either the target position polygon is found or all available polygon search options are exhausted.
  var path_search_max_distance: float

  ## The maximum number of polygons that are searched before the pathfinding cancels the search for a path to the (possibly unreachable or very far away) target position polygon. In this case the pathfinding resets and builds a path from the start polygon to the polygon that was found closest to the target position so far. A value of `0` or below counts as unlimited. In case of unlimited the pathfinding will search all polygons connected with the start polygon until either the target position polygon is found or all available polygon search options are exhausted.
  var path_search_max_polygons: int

  ## The pathfinding algorithm used in the path query.
  var pathfinding_algorithm: int

  ## The path simplification amount in world units.
  var simplify_epsilon: float

  ## If `true` a simplified version of the path will be returned with less critical path points removed. The simplification amount is controlled by `simplify_epsilon`. The simplification uses a variant of Ramer-Douglas-Peucker algorithm for curve point decimation.
  var simplify_path: bool

  ## The pathfinding start position in global coordinates.
  var start_position: Vector2

  ## The pathfinding target position in global coordinates.
  var target_position: Vector2

  ## The path query uses the default A* pathfinding algorithm.
  const PATHFINDING_ALGORITHM_ASTAR = 0

  ## Applies a funnel algorithm to the raw path corridor found by the pathfinding algorithm. This will result in the shortest path possible inside the path corridor. This postprocessing very much depends on the navigation mesh polygon layout and the created corridor. Especially tile- or gridbased layouts can face artificial corners with diagonal movement due to a jagged path corridor imposed by the cell shapes.
  const PATH_POSTPROCESSING_CORRIDORFUNNEL = 0

  ## Centers every position in the middle of the traveled navigation mesh's polygon edge. This creates better paths for tile- or grid-based layouts that restrict the movement to the cells' centers.
  const PATH_POSTPROCESSING_EDGECENTERED = 1

  ## Applies no postprocessing and returns the raw path corridor as found by the pathfinding algorithm.
  const PATH_POSTPROCESSING_NONE = 2

  ## Don't include any additional metadata about the returned path.
  const PATH_METADATA_INCLUDE_NONE = 0

  ## Include the type of navigation primitive (region or link) that each point of the path goes through.
  const PATH_METADATA_INCLUDE_TYPES = 1

  ## Include the `RID`s of the regions and links that each point of the path goes through.
  const PATH_METADATA_INCLUDE_RIDS = 2

  ## Include the `ObjectID`s of the `Object`s which manage the regions and links each point of the path goes through.
  const PATH_METADATA_INCLUDE_OWNERS = 4

  ## Include all available metadata about the returned path.
  const PATH_METADATA_INCLUDE_ALL = 7
