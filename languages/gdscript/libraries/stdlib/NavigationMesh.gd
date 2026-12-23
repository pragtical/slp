## A navigation mesh that defines traversable areas and obstacles.
class NavigationMesh extends Resource:

  ## Adds a polygon using the indices of the vertices you get when calling `get_vertices`.
  func add_polygon(polygon: PackedInt32Array) -> void: pass

  ## Clears the internal arrays for vertices and polygon indices.
  func clear() -> void: pass

  ## Clears the array of polygons, but it doesn't clear the array of vertices.
  func clear_polygons() -> void: pass

  ## Initializes the navigation mesh by setting the vertices and indices according to a `Mesh`.
  func create_from_mesh(mesh: Mesh) -> void: pass

  ## Returns whether or not the specified layer of the `geometry_collision_mask` is enabled, given a `layer_number` between 1 and 32.
  func get_collision_mask_value(layer_number: int) -> bool: pass

  ## Returns a `PackedInt32Array` containing the indices of the vertices of a created polygon.
  func get_polygon(idx: int) -> PackedInt32Array: pass

  ## Returns the number of polygons in the navigation mesh.
  func get_polygon_count() -> int: pass

  ## Returns a `PackedVector3Array` containing all the vertices being used to create the polygons.
  func get_vertices() -> PackedVector3Array: pass

  ## Based on `value`, enables or disables the specified layer in the `geometry_collision_mask`, given a `layer_number` between 1 and 32.
  func set_collision_mask_value(layer_number: int, value: bool) -> void: pass

  ## Sets the vertices that can be then indexed to create polygons with the `add_polygon` method.
  func set_vertices(vertices: PackedVector3Array) -> void: pass

  ## The minimum floor to ceiling height that will still allow the floor area to be considered walkable.
  var agent_height: float

  ## The minimum ledge height that is considered to still be traversable.
  var agent_max_climb: float

  ## The maximum slope that is considered walkable, in degrees.
  var agent_max_slope: float

  ## The distance to erode/shrink the walkable area of the heightfield away from obstructions.
  var agent_radius: float

  ## The size of the non-navigable border around the bake bounding area.
  var border_size: float

  ## The cell height used to rasterize the navigation mesh vertices on the Y axis. Must match with the cell height on the navigation map.
  var cell_height: float

  ## The cell size used to rasterize the navigation mesh vertices on the XZ plane. Must match with the cell size on the navigation map.
  var cell_size: float

  ## The sampling distance to use when generating the detail mesh, in cell unit.
  var detail_sample_distance: float

  ## The maximum distance the detail mesh surface should deviate from heightfield, in cell unit.
  var detail_sample_max_error: float

  ## The maximum distance a simplified contour's border edges should deviate the original raw contour.
  var edge_max_error: float

  ## The maximum allowed length for contour edges along the border of the mesh. A value of `0.0` disables this feature.
  var edge_max_length: float

  ## If the baking `AABB` has a volume the navigation mesh baking will be restricted to its enclosing area.
  var filter_baking_aabb: AABB

  ## The position offset applied to the `filter_baking_aabb` `AABB`.
  var filter_baking_aabb_offset: Vector3

  ## If `true`, marks spans that are ledges as non-walkable.
  var filter_ledge_spans: bool

  ## If `true`, marks non-walkable spans as walkable if their maximum is within `agent_max_climb` of a walkable neighbor.
  var filter_low_hanging_obstacles: bool

  ## If `true`, marks walkable spans as not walkable if the clearance above the span is less than `agent_height`.
  var filter_walkable_low_height_spans: bool

  ## The physics layers to scan for static colliders.
  var geometry_collision_mask: int

  ## Determines which type of nodes will be parsed as geometry.
  var geometry_parsed_geometry_type: int

  ## The source of the geometry used when baking.
  var geometry_source_geometry_mode: int

  ## The name of the group to scan for geometry.
  var geometry_source_group_name: StringName

  ## Any regions with a size smaller than this will be merged with larger regions if possible.
  var region_merge_size: float

  ## The minimum size of a region for it to be created.
  var region_min_size: float

  ## Partitioning algorithm for creating the navigation mesh polys.
  var sample_partition_type: int

  ## The maximum number of vertices allowed for polygons generated during the contour to polygon conversion process.
  var vertices_per_polygon: float

  ## Watershed partitioning. Generally the best choice if you precompute the navigation mesh, use this if you have large open areas.
  const SAMPLE_PARTITION_WATERSHED = 0

  ## Monotone partitioning. Use this if you want fast navigation mesh generation.
  const SAMPLE_PARTITION_MONOTONE = 1

  ## Layer partitioning. Good choice to use for tiled navigation mesh with medium and small sized tiles.
  const SAMPLE_PARTITION_LAYERS = 2

  ## Represents the size of the `SamplePartitionType` enum.
  const SAMPLE_PARTITION_MAX = 3

  ## Parses mesh instances as geometry. This includes `MeshInstance3D`, `CSGShape3D`, and `GridMap` nodes.
  const PARSED_GEOMETRY_MESH_INSTANCES = 0

  ## Parses `StaticBody3D` colliders as geometry. The collider should be in any of the layers specified by `geometry_collision_mask`.
  const PARSED_GEOMETRY_STATIC_COLLIDERS = 1

  ## Both `PARSED_GEOMETRY_MESH_INSTANCES` and `PARSED_GEOMETRY_STATIC_COLLIDERS`.
  const PARSED_GEOMETRY_BOTH = 2

  ## Represents the size of the `ParsedGeometryType` enum.
  const PARSED_GEOMETRY_MAX = 3

  ## Scans the child nodes of the root node recursively for geometry.
  const SOURCE_GEOMETRY_ROOT_NODE_CHILDREN = 0

  ## Scans nodes in a group and their child nodes recursively for geometry. The group is specified by `geometry_source_group_name`.
  const SOURCE_GEOMETRY_GROUPS_WITH_CHILDREN = 1

  ## Uses nodes in a group for geometry. The group is specified by `geometry_source_group_name`.
  const SOURCE_GEOMETRY_GROUPS_EXPLICIT = 2

  ## Represents the size of the `SourceGeometryMode` enum.
  const SOURCE_GEOMETRY_MAX = 3
