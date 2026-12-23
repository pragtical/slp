## Node for 2D tile-based maps.
class TileMap extends Node2D:

  ## Called with a TileData object about to be used internally by the TileMap, allowing its modification at runtime.
  func _tile_data_runtime_update(layer: int, coords: Vector2i, tile_data: TileData) -> void: pass

  ## Should return `true` if the tile at coordinates `coords` on layer `layer` requires a runtime update.
  func _use_tile_data_runtime_update(layer: int, coords: Vector2i) -> bool: pass

  ## Adds a layer at the given position `to_position` in the array. If `to_position` is negative, the position is counted from the end, with `-1` adding the layer at the end of the array.
  func add_layer(to_position: int) -> void: pass

  ## Clears all cells.
  func clear() -> void: pass

  ## Clears all cells on the given layer.
  func clear_layer(layer: int) -> void: pass

  ## Erases the cell on layer `layer` at coordinates `coords`.
  func erase_cell(layer: int, coords: Vector2i) -> void: pass

  ## Clears cells that do not exist in the tileset.
  func fix_invalid_tiles() -> void: pass

  ## Forces the TileMap and the layer `layer` to update.
  func force_update(layer: int = -1) -> void: pass

  ## Returns the tile alternative ID of the cell on layer `layer` at `coords`.
  func get_cell_alternative_tile(layer: int, coords: Vector2i, use_proxies: bool = false) -> int: pass

  ## Returns the tile atlas coordinates ID of the cell on layer `layer` at coordinates `coords`. Returns `Vector2i(-1, -1)` if the cell does not exist.
  func get_cell_atlas_coords(layer: int, coords: Vector2i, use_proxies: bool = false) -> Vector2i: pass

  ## Returns the tile source ID of the cell on layer `layer` at coordinates `coords`. Returns `-1` if the cell does not exist.
  func get_cell_source_id(layer: int, coords: Vector2i, use_proxies: bool = false) -> int: pass

  ## Returns the `TileData` object associated with the given cell, or `null` if the cell does not exist or is not a `TileSetAtlasSource`.
  func get_cell_tile_data(layer: int, coords: Vector2i, use_proxies: bool = false) -> TileData: pass

  ## Returns the coordinates of the tile for given physics body RID. Such RID can be retrieved from `KinematicCollision2D.get_collider_rid`, when colliding with a tile.
  func get_coords_for_body_rid(body: RID) -> Vector2i: pass

  ## Returns the tilemap layer of the tile for given physics body RID. Such RID can be retrieved from `KinematicCollision2D.get_collider_rid`, when colliding with a tile.
  func get_layer_for_body_rid(body: RID) -> int: pass

  ## Returns a TileMap layer's modulate.
  func get_layer_modulate(layer: int) -> Color: pass

  ## Returns a TileMap layer's name.
  func get_layer_name(layer: int) -> String: pass

  ## Returns the `RID` of the `NavigationServer2D` navigation map assigned to the specified TileMap layer `layer`.
  func get_layer_navigation_map(layer: int) -> RID: pass

  ## Returns a TileMap layer's Y sort origin.
  func get_layer_y_sort_origin(layer: int) -> int: pass

  ## Returns a TileMap layer's Z-index value.
  func get_layer_z_index(layer: int) -> int: pass

  ## Returns the number of layers in the TileMap.
  func get_layers_count() -> int: pass

  ## Returns the `RID` of the `NavigationServer2D` navigation map assigned to the specified TileMap layer `layer`.
  func get_navigation_map(layer: int) -> RID: pass

  ## Returns the neighboring cell to the one at coordinates `coords`, identified by the `neighbor` direction. This method takes into account the different layouts a TileMap can take.
  func get_neighbor_cell(coords: Vector2i, neighbor: int) -> Vector2i: pass

  ## Creates a new `TileMapPattern` from the given layer and set of cells.
  func get_pattern(layer: int, coords_array: Vector2i[]) -> TileMapPattern: pass

  ## Returns the list of all neighbourings cells to the one at `coords`.
  func get_surrounding_cells(coords: Vector2i) -> Vector2i[]: pass

  ## Returns a `Vector2i` array with the positions of all cells containing a tile in the given layer. A cell is considered empty if its source identifier equals -1, its atlas coordinates identifiers is `Vector2(-1, -1)` and its alternative identifier is -1.
  func get_used_cells(layer: int) -> Vector2i[]: pass

  ## Returns a `Vector2i` array with the positions of all cells containing a tile in the given layer. Tiles may be filtered according to their source (`source_id`), their atlas coordinates (`atlas_coords`) or alternative id (`alternative_tile`).
  func get_used_cells_by_id(layer: int, source_id: int = -1, atlas_coords: Vector2i = Vector2i(-1, -1), alternative_tile: int = -1) -> Vector2i[]: pass

  ## Returns a rectangle enclosing the used (non-empty) tiles of the map, including all layers.
  func get_used_rect() -> Rect2i: pass

  ## Returns `true` if the cell on layer `layer` at coordinates `coords` is flipped horizontally. The result is valid only for atlas sources.
  func is_cell_flipped_h(layer: int, coords: Vector2i, use_proxies: bool = false) -> bool: pass

  ## Returns `true` if the cell on layer `layer` at coordinates `coords` is flipped vertically. The result is valid only for atlas sources.
  func is_cell_flipped_v(layer: int, coords: Vector2i, use_proxies: bool = false) -> bool: pass

  ## Returns `true` if the cell on layer `layer` at coordinates `coords` is transposed. The result is valid only for atlas sources.
  func is_cell_transposed(layer: int, coords: Vector2i, use_proxies: bool = false) -> bool: pass

  ## Returns if a layer is enabled.
  func is_layer_enabled(layer: int) -> bool: pass

  ## Returns if a layer's built-in navigation regions generation is enabled.
  func is_layer_navigation_enabled(layer: int) -> bool: pass

  ## Returns if a layer Y-sorts its tiles.
  func is_layer_y_sort_enabled(layer: int) -> bool: pass

  ## Returns the map coordinates of the cell containing the given `local_position`. If `local_position` is in global coordinates, consider using `Node2D.to_local` before passing it to this method. See also `map_to_local`.
  func local_to_map(local_position: Vector2) -> Vector2i: pass

  ## Returns for the given coordinate `coords_in_pattern` in a `TileMapPattern` the corresponding cell coordinates if the pattern was pasted at the `position_in_tilemap` coordinates (see `set_pattern`). This mapping is required as in half-offset tile shapes, the mapping might not work by calculating `position_in_tile_map + coords_in_pattern`.
  func map_pattern(position_in_tilemap: Vector2i, coords_in_pattern: Vector2i, pattern: TileMapPattern) -> Vector2i: pass

  ## Returns the centered position of a cell in the TileMap's local coordinate space. To convert the returned value into global coordinates, use `Node2D.to_global`. See also `local_to_map`.
  func map_to_local(map_position: Vector2i) -> Vector2: pass

  ## Moves the layer at index `layer` to the given position `to_position` in the array.
  func move_layer(layer: int, to_position: int) -> void: pass

  ## Notifies the TileMap node that calls to `_use_tile_data_runtime_update` or `_tile_data_runtime_update` will lead to different results. This will thus trigger a TileMap update.
  func notify_runtime_tile_data_update(layer: int = -1) -> void: pass

  ## Removes the layer at index `layer`.
  func remove_layer(layer: int) -> void: pass

  ## Sets the tile identifiers for the cell on layer `layer` at coordinates `coords`. Each tile of the `TileSet` is identified using three parts:
  func set_cell(layer: int, coords: Vector2i, source_id: int = -1, atlas_coords: Vector2i = Vector2i(-1, -1), alternative_tile: int = 0) -> void: pass

  ## Update all the cells in the `cells` coordinates array so that they use the given `terrain` for the given `terrain_set`. If an updated cell has the same terrain as one of its neighboring cells, this function tries to join the two. This function might update neighboring tiles if needed to create correct terrain transitions.
  func set_cells_terrain_connect(layer: int, cells: Vector2i[], terrain_set: int, terrain: int, ignore_empty_terrains: bool = true) -> void: pass

  ## Update all the cells in the `path` coordinates array so that they use the given `terrain` for the given `terrain_set`. The function will also connect two successive cell in the path with the same terrain. This function might update neighboring tiles if needed to create correct terrain transitions.
  func set_cells_terrain_path(layer: int, path: Vector2i[], terrain_set: int, terrain: int, ignore_empty_terrains: bool = true) -> void: pass

  ## Enables or disables the layer `layer`. A disabled layer is not processed at all (no rendering, no physics, etc.).
  func set_layer_enabled(layer: int, enabled: bool) -> void: pass

  ## Sets a layer's color. It will be multiplied by tile's color and TileMap's modulate.
  func set_layer_modulate(layer: int, modulate: Color) -> void: pass

  ## Sets a layer's name. This is mostly useful in the editor.
  func set_layer_name(layer: int, name: String) -> void: pass

  ## Enables or disables a layer's built-in navigation regions generation. Disable this if you need to bake navigation regions from a TileMap using a `NavigationRegion2D` node.
  func set_layer_navigation_enabled(layer: int, enabled: bool) -> void: pass

  ## Assigns `map` as a `NavigationServer2D` navigation map for the specified TileMap layer `layer`.
  func set_layer_navigation_map(layer: int, map: RID) -> void: pass

  ## Enables or disables a layer's Y-sorting. If a layer is Y-sorted, the layer will behave as a CanvasItem node where each of its tile gets Y-sorted.
  func set_layer_y_sort_enabled(layer: int, y_sort_enabled: bool) -> void: pass

  ## Sets a layer's Y-sort origin value. This Y-sort origin value is added to each tile's Y-sort origin value.
  func set_layer_y_sort_origin(layer: int, y_sort_origin: int) -> void: pass

  ## Sets a layers Z-index value. This Z-index is added to each tile's Z-index value.
  func set_layer_z_index(layer: int, z_index: int) -> void: pass

  ## Assigns `map` as a `NavigationServer2D` navigation map for the specified TileMap layer `layer`.
  func set_navigation_map(layer: int, map: RID) -> void: pass

  ## Paste the given `TileMapPattern` at the given `position` and `layer` in the tile map.
  func set_pattern(layer: int, position: Vector2i, pattern: TileMapPattern) -> void: pass

  ## Triggers a direct update of the TileMap. Usually, calling this function is not needed, as TileMap node updates automatically when one of its properties or cells is modified.
  func update_internals() -> void: pass

  ## Emitted when the `TileSet` of this TileMap changes.
  signal changed()

  ## If enabled, the TileMap will see its collisions synced to the physics tick and change its collision type from static to kinematic. This is required to create TileMap-based moving platform.
  var collision_animatable: bool

  ## Show or hide the TileMap's collision shapes. If set to `VISIBILITY_MODE_DEFAULT`, this depends on the show collision debug settings.
  var collision_visibility_mode: int

  ## Show or hide the TileMap's navigation meshes. If set to `VISIBILITY_MODE_DEFAULT`, this depends on the show navigation debug settings.
  var navigation_visibility_mode: int

  ## The TileMap's quadrant size. A quadrant is a group of tiles to be drawn together on a single canvas item, for optimization purposes. `rendering_quadrant_size` defines the length of a square's side, in the map's coordinate system, that forms the quadrant. Thus, the default quadrant size groups together `16 * 16 = 256` tiles.
  var rendering_quadrant_size: int

  ## The `TileSet` used by this `TileMap`. The textures, collisions, and additional behavior of all available tiles are stored here.
  var tile_set: TileSet

  ## Use the debug settings to determine visibility.
  const VISIBILITY_MODE_DEFAULT = 0

  ## Always hide.
  const VISIBILITY_MODE_FORCE_HIDE = 2

  ## Always show.
  const VISIBILITY_MODE_FORCE_SHOW = 1
