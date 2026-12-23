## Exposes a 2D atlas texture as a set of tiles for a `TileSet` resource.
class TileSetAtlasSource extends TileSetSource:

  ## Removes all tiles that don't fit the available texture area. This method iterates over all the source's tiles, so it's advised to use `has_tiles_outside_texture` beforehand.
  func clear_tiles_outside_texture() -> void: pass

  ## Creates an alternative tile for the tile at coordinates `atlas_coords`. If `alternative_id_override` is -1, give it an automatically generated unique ID, or assigns it the given ID otherwise.
  func create_alternative_tile(atlas_coords: Vector2i, alternative_id_override: int = -1) -> int: pass

  ## Creates a new tile at coordinates `atlas_coords` with the given `size`.
  func create_tile(atlas_coords: Vector2i, size: Vector2i = Vector2i(1, 1)) -> void: pass

  ## Returns the atlas grid size, which depends on how many tiles can fit in the texture. It thus depends on the `texture`'s size, the atlas `margins`, and the tiles' `texture_region_size`.
  func get_atlas_grid_size() -> Vector2i: pass

  ## Returns the alternative ID a following call to `create_alternative_tile` would return.
  func get_next_alternative_tile_id(atlas_coords: Vector2i) -> int: pass

  ## If `use_texture_padding` is `false`, returns `texture`. Otherwise, returns an internal `ImageTexture` created that includes the padding.
  func get_runtime_texture() -> Texture2D: pass

  ## Returns the region of the tile at coordinates `atlas_coords` for the given `frame` inside the texture returned by `get_runtime_texture`.
  func get_runtime_tile_texture_region(atlas_coords: Vector2i, frame: int) -> Rect2i: pass

  ## Returns how many columns the tile at `atlas_coords` has in its animation layout.
  func get_tile_animation_columns(atlas_coords: Vector2i) -> int: pass

  ## Returns the animation frame duration of frame `frame_index` for the tile at coordinates `atlas_coords`.
  func get_tile_animation_frame_duration(atlas_coords: Vector2i, frame_index: int) -> float: pass

  ## Returns how many animation frames has the tile at coordinates `atlas_coords`.
  func get_tile_animation_frames_count(atlas_coords: Vector2i) -> int: pass

  ## Returns the tile animation mode of the tile at `atlas_coords`. See also `set_tile_animation_mode`.
  func get_tile_animation_mode(atlas_coords: Vector2i) -> int: pass

  ## Returns the separation (as in the atlas grid) between each frame of an animated tile at coordinates `atlas_coords`.
  func get_tile_animation_separation(atlas_coords: Vector2i) -> Vector2i: pass

  ## Returns the animation speed of the tile at coordinates `atlas_coords`.
  func get_tile_animation_speed(atlas_coords: Vector2i) -> float: pass

  ## Returns the sum of the sum of the frame durations of the tile at coordinates `atlas_coords`. This value needs to be divided by the animation speed to get the actual animation loop duration.
  func get_tile_animation_total_duration(atlas_coords: Vector2i) -> float: pass

  ## If there is a tile covering the `atlas_coords` coordinates, returns the top-left coordinates of the tile (thus its coordinate ID). Returns `Vector2i(-1, -1)` otherwise.
  func get_tile_at_coords(atlas_coords: Vector2i) -> Vector2i: pass

  ## Returns the `TileData` object for the given atlas coordinates and alternative ID.
  func get_tile_data(atlas_coords: Vector2i, alternative_tile: int) -> TileData: pass

  ## Returns the size of the tile (in the grid coordinates system) at coordinates `atlas_coords`.
  func get_tile_size_in_atlas(atlas_coords: Vector2i) -> Vector2i: pass

  ## Returns a tile's texture region in the atlas texture. For animated tiles, a `frame` argument might be provided for the different frames of the animation.
  func get_tile_texture_region(atlas_coords: Vector2i, frame: int = 0) -> Rect2i: pass

  ## Returns an array of tiles coordinates ID that will be automatically removed when modifying one or several of those properties: `texture`, `margins`, `separation` or `texture_region_size`. This can be used to undo changes that would have caused tiles data loss.
  func get_tiles_to_be_removed_on_change(texture: Texture2D, margins: Vector2i, separation: Vector2i, texture_region_size: Vector2i) -> PackedVector2Array: pass

  ## Returns whether there is enough room in an atlas to create/modify a tile with the given properties. If `ignored_tile` is provided, act as is the given tile was not present in the atlas. This may be used when you want to modify a tile's properties.
  func has_room_for_tile(atlas_coords: Vector2i, size: Vector2i, animation_columns: int, animation_separation: Vector2i, frames_count: int, ignored_tile: Vector2i = Vector2i(-1, -1)) -> bool: pass

  ## Checks if the source has any tiles that don't fit the texture area (either partially or completely).
  func has_tiles_outside_texture() -> bool: pass

  ## Move the tile and its alternatives at the `atlas_coords` coordinates to the `new_atlas_coords` coordinates with the `new_size` size. This functions will fail if a tile is already present in the given area.
  func move_tile_in_atlas(atlas_coords: Vector2i, new_atlas_coords: Vector2i = Vector2i(-1, -1), new_size: Vector2i = Vector2i(-1, -1)) -> void: pass

  ## Remove a tile's alternative with alternative ID `alternative_tile`.
  func remove_alternative_tile(atlas_coords: Vector2i, alternative_tile: int) -> void: pass

  ## Remove a tile and its alternative at coordinates `atlas_coords`.
  func remove_tile(atlas_coords: Vector2i) -> void: pass

  ## Change a tile's alternative ID from `alternative_tile` to `new_id`.
  func set_alternative_tile_id(atlas_coords: Vector2i, alternative_tile: int, new_id: int) -> void: pass

  ## Sets the number of columns in the animation layout of the tile at coordinates `atlas_coords`. If set to 0, then the different frames of the animation are laid out as a single horizontal line in the atlas.
  func set_tile_animation_columns(atlas_coords: Vector2i, frame_columns: int) -> void: pass

  ## Sets the animation frame `duration` of frame `frame_index` for the tile at coordinates `atlas_coords`.
  func set_tile_animation_frame_duration(atlas_coords: Vector2i, frame_index: int, duration: float) -> void: pass

  ## Sets how many animation frames the tile at coordinates `atlas_coords` has.
  func set_tile_animation_frames_count(atlas_coords: Vector2i, frames_count: int) -> void: pass

  ## Sets the tile animation mode of the tile at `atlas_coords` to `mode`. See also `get_tile_animation_mode`.
  func set_tile_animation_mode(atlas_coords: Vector2i, mode: int) -> void: pass

  ## Sets the margin (in grid tiles) between each tile in the animation layout of the tile at coordinates `atlas_coords` has.
  func set_tile_animation_separation(atlas_coords: Vector2i, separation: Vector2i) -> void: pass

  ## Sets the animation speed of the tile at coordinates `atlas_coords` has.
  func set_tile_animation_speed(atlas_coords: Vector2i, speed: float) -> void: pass

  ## Margins, in pixels, to offset the origin of the grid in the texture.
  var margins: Vector2i

  ## Separation, in pixels, between each tile texture region of the grid.
  var separation: Vector2i

  ## The atlas texture.
  var texture: Texture2D

  ## The base tile size in the texture (in pixel). This size must be bigger than or equal to the TileSet's `tile_size` value.
  var texture_region_size: Vector2i

  ## If `true`, generates an internal texture with an additional one pixel padding around each tile. Texture padding avoids a common artifact where lines appear between tiles.
  var use_texture_padding: bool

  ## Tile animations start at same time, looking identical.
  const TILE_ANIMATION_MODE_DEFAULT = 0

  ## Tile animations start at random times, looking varied.
  const TILE_ANIMATION_MODE_RANDOM_START_TIMES = 1

  ## Represents the size of the `TileAnimationMode` enum.
  const TILE_ANIMATION_MODE_MAX = 2

  ## Represents cell's horizontal flip flag. Should be used directly with `TileMapLayer` to flip placed tiles by altering their alternative IDs.
  const TRANSFORM_FLIP_H = 4096

  ## Represents cell's vertical flip flag. See `TRANSFORM_FLIP_H` for usage.
  const TRANSFORM_FLIP_V = 8192

  ## Represents cell's transposed flag. See `TRANSFORM_FLIP_H` for usage.
  const TRANSFORM_TRANSPOSE = 16384
