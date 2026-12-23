## Exposes a set of scenes as tiles for a `TileSet` resource.
class TileSetScenesCollectionSource extends TileSetSource:

  ## Creates a scene-based tile out of the given scene.
  func create_scene_tile(packed_scene: PackedScene, id_override: int = -1) -> int: pass

  ## Returns the scene ID a following call to `create_scene_tile` would return.
  func get_next_scene_tile_id() -> int: pass

  ## Returns whether the scene tile with `id` displays a placeholder in the editor.
  func get_scene_tile_display_placeholder(id: int) -> bool: pass

  ## Returns the scene tile ID of the scene tile at `index`.
  func get_scene_tile_id(index: int) -> int: pass

  ## Returns the `PackedScene` resource of scene tile with `id`.
  func get_scene_tile_scene(id: int) -> PackedScene: pass

  ## Returns the number or scene tiles this TileSet source has.
  func get_scene_tiles_count() -> int: pass

  ## Returns whether this TileSet source has a scene tile with `id`.
  func has_scene_tile_id(id: int) -> bool: pass

  ## Remove the scene tile with `id`.
  func remove_scene_tile(id: int) -> void: pass

  ## Sets whether or not the scene tile with `id` should display a placeholder in the editor. This might be useful for scenes that are not visible.
  func set_scene_tile_display_placeholder(id: int, display_placeholder: bool) -> void: pass

  ## Changes a scene tile's ID from `id` to `new_id`. This will fail if there is already a tile with an ID equal to `new_id`.
  func set_scene_tile_id(id: int, new_id: int) -> void: pass

  ## Assigns a `PackedScene` resource to the scene tile with `id`. This will fail if the scene does not extend `CanvasItem`, as positioning properties are needed to place the scene on the `TileMapLayer`.
  func set_scene_tile_scene(id: int, packed_scene: PackedScene) -> void: pass
