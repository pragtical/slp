## Tile library for tilemaps.
class TileSet extends Resource:

  ## Adds a custom data layer to the TileSet at the given position `to_position` in the array. If `to_position` is -1, adds it at the end of the array.
  func add_custom_data_layer(to_position: int = -1) -> void: pass

  ## Adds a navigation layer to the TileSet at the given position `to_position` in the array. If `to_position` is -1, adds it at the end of the array.
  func add_navigation_layer(to_position: int = -1) -> void: pass

  ## Adds an occlusion layer to the TileSet at the given position `to_position` in the array. If `to_position` is -1, adds it at the end of the array.
  func add_occlusion_layer(to_position: int = -1) -> void: pass

  ## Adds a `TileMapPattern` to be stored in the TileSet resource. If provided, insert it at the given `index`.
  func add_pattern(pattern: TileMapPattern, index: int = -1) -> int: pass

  ## Adds a physics layer to the TileSet at the given position `to_position` in the array. If `to_position` is -1, adds it at the end of the array.
  func add_physics_layer(to_position: int = -1) -> void: pass

  ## Adds a `TileSetSource` to the TileSet. If `atlas_source_id_override` is not -1, also set its source ID. Otherwise, a unique identifier is automatically generated.
  func add_source(source: TileSetSource, atlas_source_id_override: int = -1) -> int: pass

  ## Adds a new terrain to the given terrain set `terrain_set` at the given position `to_position` in the array. If `to_position` is -1, adds it at the end of the array.
  func add_terrain(terrain_set: int, to_position: int = -1) -> void: pass

  ## Adds a new terrain set at the given position `to_position` in the array. If `to_position` is -1, adds it at the end of the array.
  func add_terrain_set(to_position: int = -1) -> void: pass

  ## Clears tile proxies pointing to invalid tiles.
  func cleanup_invalid_tile_proxies() -> void: pass

  ## Clears all terrain properties for the given terrain set.
  func clear_terrains(terrain_set: int) -> void: pass

  ## Clears all tile proxies.
  func clear_tile_proxies() -> void: pass

  ## Returns the alternative-level proxy for the given identifiers. The returned array contains the three proxies' target identifiers (source ID, atlas coordinate ID, and alternative tile ID).
  func get_alternative_level_tile_proxy(source_from: int, coords_from: Vector2i, alternative_from: int) -> Array: pass

  ## Returns the coordinate-level proxy for the given identifiers. The returned array contains the two target identifiers of the proxy (source ID and atlas coordinates ID).
  func get_coords_level_tile_proxy(source_from: int, coords_from: Vector2i) -> Array: pass

  ## Returns the index of the custom data layer identified by the given name.
  func get_custom_data_layer_by_name(layer_name: String) -> int: pass

  ## Returns the name of the custom data layer identified by the given index.
  func get_custom_data_layer_name(layer_index: int) -> String: pass

  ## Returns the type of the custom data layer identified by the given index.
  func get_custom_data_layer_type(layer_index: int) -> int: pass

  ## Returns the custom data layers count.
  func get_custom_data_layers_count() -> int: pass

  ## Returns whether or not the specified navigation layer of the TileSet navigation data layer identified by the given `layer_index` is enabled, given a navigation_layers `layer_number` between 1 and 32.
  func get_navigation_layer_layer_value(layer_index: int, layer_number: int) -> bool: pass

  ## Returns the navigation layers (as in the Navigation server) of the given TileSet navigation layer.
  func get_navigation_layer_layers(layer_index: int) -> int: pass

  ## Returns the navigation layers count.
  func get_navigation_layers_count() -> int: pass

  ## Returns a new unused source ID. This generated ID is the same that a call to `add_source` would return.
  func get_next_source_id() -> int: pass

  ## Returns the light mask of the occlusion layer.
  func get_occlusion_layer_light_mask(layer_index: int) -> int: pass

  ## Returns if the occluders from this layer use `sdf_collision`.
  func get_occlusion_layer_sdf_collision(layer_index: int) -> bool: pass

  ## Returns the occlusion layers count.
  func get_occlusion_layers_count() -> int: pass

  ## Returns the `TileMapPattern` at the given `index`.
  func get_pattern(index: int = -1) -> TileMapPattern: pass

  ## Returns the number of `TileMapPattern` this tile set handles.
  func get_patterns_count() -> int: pass

  ## Returns the collision layer (as in the physics server) bodies on the given TileSet's physics layer are in.
  func get_physics_layer_collision_layer(layer_index: int) -> int: pass

  ## Returns the collision mask of bodies on the given TileSet's physics layer.
  func get_physics_layer_collision_mask(layer_index: int) -> int: pass

  ## Returns the collision priority of bodies on the given TileSet's physics layer.
  func get_physics_layer_collision_priority(layer_index: int) -> float: pass

  ## Returns the physics material of bodies on the given TileSet's physics layer.
  func get_physics_layer_physics_material(layer_index: int) -> PhysicsMaterial: pass

  ## Returns the physics layers count.
  func get_physics_layers_count() -> int: pass

  ## Returns the `TileSetSource` with ID `source_id`.
  func get_source(source_id: int) -> TileSetSource: pass

  ## Returns the number of `TileSetSource` in this TileSet.
  func get_source_count() -> int: pass

  ## Returns the source ID for source with index `index`.
  func get_source_id(index: int) -> int: pass

  ## Returns the source-level proxy for the given source identifier.
  func get_source_level_tile_proxy(source_from: int) -> int: pass

  ## Returns a terrain's color.
  func get_terrain_color(terrain_set: int, terrain_index: int) -> Color: pass

  ## Returns a terrain's name.
  func get_terrain_name(terrain_set: int, terrain_index: int) -> String: pass

  ## Returns a terrain set mode.
  func get_terrain_set_mode(terrain_set: int) -> int: pass

  ## Returns the terrain sets count.
  func get_terrain_sets_count() -> int: pass

  ## Returns the number of terrains in the given terrain set.
  func get_terrains_count(terrain_set: int) -> int: pass

  ## Returns if there is an alternative-level proxy for the given identifiers.
  func has_alternative_level_tile_proxy(source_from: int, coords_from: Vector2i, alternative_from: int) -> bool: pass

  ## Returns if there is a coodinates-level proxy for the given identifiers.
  func has_coords_level_tile_proxy(source_from: int, coords_from: Vector2i) -> bool: pass

  ## Returns if there is a custom data layer named `layer_name`.
  func has_custom_data_layer_by_name(layer_name: String) -> bool: pass

  ## Returns if this TileSet has a source for the given source ID.
  func has_source(source_id: int) -> bool: pass

  ## Returns if there is a source-level proxy for the given source ID.
  func has_source_level_tile_proxy(source_from: int) -> bool: pass

  ## According to the configured proxies, maps the provided identifiers to a new set of identifiers. The source ID, atlas coordinates ID and alternative tile ID are returned as a 3 elements Array.
  func map_tile_proxy(source_from: int, coords_from: Vector2i, alternative_from: int) -> Array: pass

  ## Moves the custom data layer at index `layer_index` to the given position `to_position` in the array. Also updates the atlas tiles accordingly.
  func move_custom_data_layer(layer_index: int, to_position: int) -> void: pass

  ## Moves the navigation layer at index `layer_index` to the given position `to_position` in the array. Also updates the atlas tiles accordingly.
  func move_navigation_layer(layer_index: int, to_position: int) -> void: pass

  ## Moves the occlusion layer at index `layer_index` to the given position `to_position` in the array. Also updates the atlas tiles accordingly.
  func move_occlusion_layer(layer_index: int, to_position: int) -> void: pass

  ## Moves the physics layer at index `layer_index` to the given position `to_position` in the array. Also updates the atlas tiles accordingly.
  func move_physics_layer(layer_index: int, to_position: int) -> void: pass

  ## Moves the terrain at index `terrain_index` for terrain set `terrain_set` to the given position `to_position` in the array. Also updates the atlas tiles accordingly.
  func move_terrain(terrain_set: int, terrain_index: int, to_position: int) -> void: pass

  ## Moves the terrain set at index `terrain_set` to the given position `to_position` in the array. Also updates the atlas tiles accordingly.
  func move_terrain_set(terrain_set: int, to_position: int) -> void: pass

  ## Removes an alternative-level proxy for the given identifiers.
  func remove_alternative_level_tile_proxy(source_from: int, coords_from: Vector2i, alternative_from: int) -> void: pass

  ## Removes a coordinates-level proxy for the given identifiers.
  func remove_coords_level_tile_proxy(source_from: int, coords_from: Vector2i) -> void: pass

  ## Removes the custom data layer at index `layer_index`. Also updates the atlas tiles accordingly.
  func remove_custom_data_layer(layer_index: int) -> void: pass

  ## Removes the navigation layer at index `layer_index`. Also updates the atlas tiles accordingly.
  func remove_navigation_layer(layer_index: int) -> void: pass

  ## Removes the occlusion layer at index `layer_index`. Also updates the atlas tiles accordingly.
  func remove_occlusion_layer(layer_index: int) -> void: pass

  ## Remove the `TileMapPattern` at the given index.
  func remove_pattern(index: int) -> void: pass

  ## Removes the physics layer at index `layer_index`. Also updates the atlas tiles accordingly.
  func remove_physics_layer(layer_index: int) -> void: pass

  ## Removes the source with the given source ID.
  func remove_source(source_id: int) -> void: pass

  ## Removes a source-level tile proxy.
  func remove_source_level_tile_proxy(source_from: int) -> void: pass

  ## Removes the terrain at index `terrain_index` in the given terrain set `terrain_set`. Also updates the atlas tiles accordingly.
  func remove_terrain(terrain_set: int, terrain_index: int) -> void: pass

  ## Removes the terrain set at index `terrain_set`. Also updates the atlas tiles accordingly.
  func remove_terrain_set(terrain_set: int) -> void: pass

  ## Create an alternative-level proxy for the given identifiers. A proxy will map set of tile identifiers to another set of identifiers.
  func set_alternative_level_tile_proxy(source_from: int, coords_from: Vector2i, alternative_from: int, source_to: int, coords_to: Vector2i, alternative_to: int) -> void: pass

  ## Creates a coordinates-level proxy for the given identifiers. A proxy will map set of tile identifiers to another set of identifiers. The alternative tile ID is kept the same when using coordinates-level proxies.
  func set_coords_level_tile_proxy(source_from: int, coords_from: Vector2i, source_to: int, coords_to: Vector2i) -> void: pass

  ## Sets the name of the custom data layer identified by the given index. Names are identifiers of the layer therefore if the name is already taken it will fail and raise an error.
  func set_custom_data_layer_name(layer_index: int, layer_name: String) -> void: pass

  ## Sets the type of the custom data layer identified by the given index.
  func set_custom_data_layer_type(layer_index: int, layer_type: int) -> void: pass

  ## Based on `value`, enables or disables the specified navigation layer of the TileSet navigation data layer identified by the given `layer_index`, given a navigation_layers `layer_number` between 1 and 32.
  func set_navigation_layer_layer_value(layer_index: int, layer_number: int, value: bool) -> void: pass

  ## Sets the navigation layers (as in the navigation server) for navigation regions in the given TileSet navigation layer.
  func set_navigation_layer_layers(layer_index: int, layers: int) -> void: pass

  ## Sets the occlusion layer (as in the rendering server) for occluders in the given TileSet occlusion layer.
  func set_occlusion_layer_light_mask(layer_index: int, light_mask: int) -> void: pass

  ## Enables or disables SDF collision for occluders in the given TileSet occlusion layer.
  func set_occlusion_layer_sdf_collision(layer_index: int, sdf_collision: bool) -> void: pass

  ## Sets the collision layer (as in the physics server) for bodies in the given TileSet physics layer.
  func set_physics_layer_collision_layer(layer_index: int, layer: int) -> void: pass

  ## Sets the collision mask for bodies in the given TileSet physics layer.
  func set_physics_layer_collision_mask(layer_index: int, mask: int) -> void: pass

  ## Sets the collision priority for bodies in the given TileSet physics layer.
  func set_physics_layer_collision_priority(layer_index: int, priority: float) -> void: pass

  ## Sets the physics material for bodies in the given TileSet physics layer.
  func set_physics_layer_physics_material(layer_index: int, physics_material: PhysicsMaterial) -> void: pass

  ## Changes a source's ID.
  func set_source_id(source_id: int, new_source_id: int) -> void: pass

  ## Creates a source-level proxy for the given source ID. A proxy will map set of tile identifiers to another set of identifiers. Both the atlas coordinates ID and the alternative tile ID are kept the same when using source-level proxies.
  func set_source_level_tile_proxy(source_from: int, source_to: int) -> void: pass

  ## Sets a terrain's color. This color is used for identifying the different terrains in the TileSet editor.
  func set_terrain_color(terrain_set: int, terrain_index: int, color: Color) -> void: pass

  ## Sets a terrain's name.
  func set_terrain_name(terrain_set: int, terrain_index: int, name: String) -> void: pass

  ## Sets a terrain mode. Each mode determines which bits of a tile shape is used to match the neighboring tiles' terrains.
  func set_terrain_set_mode(terrain_set: int, mode: int) -> void: pass

  ## For all half-offset shapes (Isometric, Hexagonal and Half-Offset square), changes the way tiles are indexed in the `TileMapLayer` grid.
  var tile_layout: int

  ## For all half-offset shapes (Isometric, Hexagonal and Half-Offset square), determines the offset axis.
  var tile_offset_axis: int

  ## The tile shape.
  var tile_shape: int

  ## The tile size, in pixels. For all tile shapes, this size corresponds to the encompassing rectangle of the tile shape. This is thus the minimal cell size required in an atlas.
  var tile_size: Vector2i

  ## Enables/Disable uv clipping when rendering the tiles.
  var uv_clipping: bool

  ## Rectangular tile shape.
  const TILE_SHAPE_SQUARE = 0

  ## Diamond tile shape (for isometric look).
  const TILE_SHAPE_ISOMETRIC = 1

  ## Rectangular tile shape with one row/column out of two offset by half a tile.
  const TILE_SHAPE_HALF_OFFSET_SQUARE = 2

  ## Hexagonal tile shape.
  const TILE_SHAPE_HEXAGON = 3

  ## Tile coordinates layout where both axis stay consistent with their respective local horizontal and vertical axis.
  const TILE_LAYOUT_STACKED = 0

  ## Same as `TILE_LAYOUT_STACKED`, but the first half-offset is negative instead of positive.
  const TILE_LAYOUT_STACKED_OFFSET = 1

  ## Tile coordinates layout where the horizontal axis stay horizontal, and the vertical one goes down-right.
  const TILE_LAYOUT_STAIRS_RIGHT = 2

  ## Tile coordinates layout where the vertical axis stay vertical, and the horizontal one goes down-right.
  const TILE_LAYOUT_STAIRS_DOWN = 3

  ## Tile coordinates layout where the horizontal axis goes up-right, and the vertical one goes down-right.
  const TILE_LAYOUT_DIAMOND_RIGHT = 4

  ## Tile coordinates layout where the horizontal axis goes down-right, and the vertical one goes down-left.
  const TILE_LAYOUT_DIAMOND_DOWN = 5

  ## Horizontal half-offset.
  const TILE_OFFSET_AXIS_HORIZONTAL = 0

  ## Vertical half-offset.
  const TILE_OFFSET_AXIS_VERTICAL = 1

  ## Neighbor on the right side.
  const CELL_NEIGHBOR_RIGHT_SIDE = 0

  ## Neighbor in the right corner.
  const CELL_NEIGHBOR_RIGHT_CORNER = 1

  ## Neighbor on the bottom right side.
  const CELL_NEIGHBOR_BOTTOM_RIGHT_SIDE = 2

  ## Neighbor in the bottom right corner.
  const CELL_NEIGHBOR_BOTTOM_RIGHT_CORNER = 3

  ## Neighbor on the bottom side.
  const CELL_NEIGHBOR_BOTTOM_SIDE = 4

  ## Neighbor in the bottom corner.
  const CELL_NEIGHBOR_BOTTOM_CORNER = 5

  ## Neighbor on the bottom left side.
  const CELL_NEIGHBOR_BOTTOM_LEFT_SIDE = 6

  ## Neighbor in the bottom left corner.
  const CELL_NEIGHBOR_BOTTOM_LEFT_CORNER = 7

  ## Neighbor on the left side.
  const CELL_NEIGHBOR_LEFT_SIDE = 8

  ## Neighbor in the left corner.
  const CELL_NEIGHBOR_LEFT_CORNER = 9

  ## Neighbor on the top left side.
  const CELL_NEIGHBOR_TOP_LEFT_SIDE = 10

  ## Neighbor in the top left corner.
  const CELL_NEIGHBOR_TOP_LEFT_CORNER = 11

  ## Neighbor on the top side.
  const CELL_NEIGHBOR_TOP_SIDE = 12

  ## Neighbor in the top corner.
  const CELL_NEIGHBOR_TOP_CORNER = 13

  ## Neighbor on the top right side.
  const CELL_NEIGHBOR_TOP_RIGHT_SIDE = 14

  ## Neighbor in the top right corner.
  const CELL_NEIGHBOR_TOP_RIGHT_CORNER = 15

  ## Requires both corners and side to match with neighboring tiles' terrains.
  const TERRAIN_MODE_MATCH_CORNERS_AND_SIDES = 0

  ## Requires corners to match with neighboring tiles' terrains.
  const TERRAIN_MODE_MATCH_CORNERS = 1

  ## Requires sides to match with neighboring tiles' terrains.
  const TERRAIN_MODE_MATCH_SIDES = 2
