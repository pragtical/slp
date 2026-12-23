## Library of meshes.
class MeshLibrary extends Resource:

  ## Clears the library.
  func clear() -> void: pass

  ## Creates a new item in the library with the given ID.
  func create_item(id: int) -> void: pass

  ## Returns the first item with the given name, or `-1` if no item is found.
  func find_item_by_name(name: String) -> int: pass

  ## Returns the category for a specific item `id`. See also `set_item_category`.
  func get_item_category(id: int) -> StringName: pass

  ## Returns the number of items present in the library.
  func get_item_count() -> int: pass

  ## Returns the list of item IDs in use.
  func get_item_list() -> PackedInt32Array: pass

  ## Returns the item's mesh.
  func get_item_mesh(id: int) -> Mesh: pass

  ## Returns the item's shadow casting mode.
  func get_item_mesh_cast_shadow(id: int) -> int: pass

  ## Returns the transform applied to the item's mesh.
  func get_item_mesh_transform(id: int) -> Transform3D: pass

  ## Returns the item's name.
  func get_item_name(id: int) -> String: pass

  ## Returns the item's navigation layers bitmask.
  func get_item_navigation_layers(id: int) -> int: pass

  ## Returns the item's navigation mesh.
  func get_item_navigation_mesh(id: int) -> NavigationMesh: pass

  ## Returns the transform applied to the item's navigation mesh.
  func get_item_navigation_mesh_transform(id: int) -> Transform3D: pass

  ## When running in the editor, returns a generated item preview (a 3D rendering in isometric perspective). When used in a running project, returns the manually-defined item preview which can be set using `set_item_preview`. Returns an empty `Texture2D` if no preview was manually set in a running project.
  func get_item_preview(id: int) -> Texture2D: pass

  ## Returns an item's collision shapes.
  func get_item_shapes(id: int) -> Array: pass

  ## Gets an unused ID for a new item.
  func get_last_unused_item_id() -> int: pass

  ## Removes the item.
  func remove_item(id: int) -> void: pass

  ## Sets the `category` for a specific item `id` for organization in the `GridMap` editor. A category can include `/` as a delimiter to create subcategories.
  func set_item_category(id: int, category: StringName) -> void: pass

  ## Sets the item's mesh.
  func set_item_mesh(id: int, mesh: Mesh) -> void: pass

  ## Sets the item's shadow casting mode to `shadow_casting_setting`.
  func set_item_mesh_cast_shadow(id: int, shadow_casting_setting: int) -> void: pass

  ## Sets the transform to apply to the item's mesh.
  func set_item_mesh_transform(id: int, mesh_transform: Transform3D) -> void: pass

  ## Sets the item's name.
  func set_item_name(id: int, name: String) -> void: pass

  ## Sets the item's navigation layers bitmask.
  func set_item_navigation_layers(id: int, navigation_layers: int) -> void: pass

  ## Sets the item's navigation mesh.
  func set_item_navigation_mesh(id: int, navigation_mesh: NavigationMesh) -> void: pass

  ## Sets the transform to apply to the item's navigation mesh.
  func set_item_navigation_mesh_transform(id: int, navigation_mesh: Transform3D) -> void: pass

  ## Sets a texture to use as the item's preview icon in the editor.
  func set_item_preview(id: int, texture: Texture2D) -> void: pass

  ## Sets an item's collision shapes.
  func set_item_shapes(id: int, shapes: Array) -> void: pass

  ## The item's category. Used to organize meshes in the `GridMap` editor. A category can include `/` as a delimiter to create subcategories.
  var item/{index}/category: String

  ## The item's mesh. Used by other parts of the engine (e.g. `GridMap`, which displays them in a 3D tile).
  var item/{index}/mesh: Mesh

  ## The shadow casting mode used by the item's mesh. See `RenderingServer.ShadowCastingSetting`.
  var item/{index}/mesh_cast_shadow: int

  ## The transform to apply to the item's mesh.
  var item/{index}/mesh_transform: Transform3D

  ## The item's name, shown in the editor. It can also be used to look up the item later using `MeshLibrary.find_item_by_name`.
  var item/{index}/name: String

  ## The item's navigation layers bitmask.
  var item/{index}/navigation_layers: int

  ## The item's navigation mesh.
  var item/{index}/navigation_mesh: NavigationMesh

  ## The transform to apply to the item's navigation mesh.
  var item/{index}/navigation_mesh_transform: Transform3D

  ## The texture to use as the item's preview icon in the editor.
  var item/{index}/preview: Texture2D

  ## The item's collision shapes. The array should consist of `Shape3D` objects, each followed by a `Transform3D` that will be applied to it. For shapes that should not have a transform, use `Transform3D.IDENTITY`.
  var item/{index}/shapes: Array
