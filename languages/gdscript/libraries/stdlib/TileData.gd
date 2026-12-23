## Settings for a single tile in a `TileSet`.
class TileData extends Object:

  ## Adds a collision polygon to the tile on the given TileSet physics layer.
  func add_collision_polygon(layer_id: int) -> void: pass

  ## Adds an occlusion polygon to the tile on the TileSet occlusion layer with index `layer_id`.
  func add_occluder_polygon(layer_id: int) -> void: pass

  ## Returns the one-way margin (for one-way platforms) of the polygon at index `polygon_index` for TileSet physics layer with index `layer_id`.
  func get_collision_polygon_one_way_margin(layer_id: int, polygon_index: int) -> float: pass

  ## Returns the points of the polygon at index `polygon_index` for TileSet physics layer with index `layer_id`.
  func get_collision_polygon_points(layer_id: int, polygon_index: int) -> PackedVector2Array: pass

  ## Returns how many polygons the tile has for TileSet physics layer with index `layer_id`.
  func get_collision_polygons_count(layer_id: int) -> int: pass

  ## Returns the constant angular velocity applied to objects colliding with this tile.
  func get_constant_angular_velocity(layer_id: int) -> float: pass

  ## Returns the constant linear velocity applied to objects colliding with this tile.
  func get_constant_linear_velocity(layer_id: int) -> Vector2: pass

  ## Returns the custom data value for custom data layer named `layer_name`. To check if a custom data layer exists, use `has_custom_data`.
  func get_custom_data(layer_name: String) -> Variant: pass

  ## Returns the custom data value for custom data layer with index `layer_id`.
  func get_custom_data_by_layer_id(layer_id: int) -> Variant: pass

  ## Returns the navigation polygon of the tile for the TileSet navigation layer with index `layer_id`.
  func get_navigation_polygon(layer_id: int, flip_h: bool = false, flip_v: bool = false, transpose: bool = false) -> NavigationPolygon: pass

  ## Returns the occluder polygon of the tile for the TileSet occlusion layer with index `layer_id`.
  func get_occluder(layer_id: int, flip_h: bool = false, flip_v: bool = false, transpose: bool = false) -> OccluderPolygon2D: pass

  ## Returns the occluder polygon at index `polygon_index` from the TileSet occlusion layer with index `layer_id`.
  func get_occluder_polygon(layer_id: int, polygon_index: int, flip_h: bool = false, flip_v: bool = false, transpose: bool = false) -> OccluderPolygon2D: pass

  ## Returns the number of occluder polygons of the tile in the TileSet occlusion layer with index `layer_id`.
  func get_occluder_polygons_count(layer_id: int) -> int: pass

  ## Returns the tile's terrain bit for the given `peering_bit` direction. To check that a direction is valid, use `is_valid_terrain_peering_bit`.
  func get_terrain_peering_bit(peering_bit: int) -> int: pass

  ## Returns whether there exists a custom data layer named `layer_name`.
  func has_custom_data(layer_name: String) -> bool: pass

  ## Returns whether one-way collisions are enabled for the polygon at index `polygon_index` for TileSet physics layer with index `layer_id`.
  func is_collision_polygon_one_way(layer_id: int, polygon_index: int) -> bool: pass

  ## Returns whether the given `peering_bit` direction is valid for this tile.
  func is_valid_terrain_peering_bit(peering_bit: int) -> bool: pass

  ## Removes the polygon at index `polygon_index` for TileSet physics layer with index `layer_id`.
  func remove_collision_polygon(layer_id: int, polygon_index: int) -> void: pass

  ## Removes the polygon at index `polygon_index` for TileSet occlusion layer with index `layer_id`.
  func remove_occluder_polygon(layer_id: int, polygon_index: int) -> void: pass

  ## Enables/disables one-way collisions on the polygon at index `polygon_index` for TileSet physics layer with index `layer_id`.
  func set_collision_polygon_one_way(layer_id: int, polygon_index: int, one_way: bool) -> void: pass

  ## Sets the one-way margin (for one-way platforms) of the polygon at index `polygon_index` for TileSet physics layer with index `layer_id`.
  func set_collision_polygon_one_way_margin(layer_id: int, polygon_index: int, one_way_margin: float) -> void: pass

  ## Sets the points of the polygon at index `polygon_index` for TileSet physics layer with index `layer_id`.
  func set_collision_polygon_points(layer_id: int, polygon_index: int, polygon: PackedVector2Array) -> void: pass

  ## Sets the polygons count for TileSet physics layer with index `layer_id`.
  func set_collision_polygons_count(layer_id: int, polygons_count: int) -> void: pass

  ## Sets the constant angular velocity. This does not rotate the tile. This angular velocity is applied to objects colliding with this tile.
  func set_constant_angular_velocity(layer_id: int, velocity: float) -> void: pass

  ## Sets the constant linear velocity. This does not move the tile. This linear velocity is applied to objects colliding with this tile. This is useful to create conveyor belts.
  func set_constant_linear_velocity(layer_id: int, velocity: Vector2) -> void: pass

  ## Sets the tile's custom data value for the TileSet custom data layer with name `layer_name`.
  func set_custom_data(layer_name: String, value: Variant) -> void: pass

  ## Sets the tile's custom data value for the TileSet custom data layer with index `layer_id`.
  func set_custom_data_by_layer_id(layer_id: int, value: Variant) -> void: pass

  ## Sets the navigation polygon for the TileSet navigation layer with index `layer_id`.
  func set_navigation_polygon(layer_id: int, navigation_polygon: NavigationPolygon) -> void: pass

  ## Sets the occluder for the TileSet occlusion layer with index `layer_id`.
  func set_occluder(layer_id: int, occluder_polygon: OccluderPolygon2D) -> void: pass

  ## Sets the occluder for polygon with index `polygon_index` in the TileSet occlusion layer with index `layer_id`.
  func set_occluder_polygon(layer_id: int, polygon_index: int, polygon: OccluderPolygon2D) -> void: pass

  ## Sets the occluder polygon count in the TileSet occlusion layer with index `layer_id`.
  func set_occluder_polygons_count(layer_id: int, polygons_count: int) -> void: pass

  ## Sets the tile's terrain bit for the given `peering_bit` direction. To check that a direction is valid, use `is_valid_terrain_peering_bit`.
  func set_terrain_peering_bit(peering_bit: int, terrain: int) -> void: pass

  ## Emitted when any of the properties are changed.
  signal changed()

  ## If `true`, the tile will have its texture flipped horizontally.
  var flip_h: bool

  ## If `true`, the tile will have its texture flipped vertically.
  var flip_v: bool

  ## The `Material` to use for this `TileData`. This can be a `CanvasItemMaterial` to use the default shader, or a `ShaderMaterial` to use a custom shader.
  var material: Material

  ## Color modulation of the tile.
  var modulate: Color

  ## Relative probability of this tile being selected when drawing a pattern of random tiles.
  var probability: float

  ## ID of the terrain from the terrain set that the tile uses.
  var terrain: int

  ## ID of the terrain set that the tile uses.
  var terrain_set: int

  ## Offsets the position of where the tile is drawn.
  var texture_origin: Vector2i

  ## If `true`, the tile will display transposed, i.e. with horizontal and vertical texture UVs swapped.
  var transpose: bool

  ## Vertical point of the tile used for determining y-sorted order.
  var y_sort_origin: int

  ## Ordering index of this tile, relative to `TileMapLayer`.
  var z_index: int
