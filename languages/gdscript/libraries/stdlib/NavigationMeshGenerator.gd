## Helper class for creating and clearing navigation meshes.
class NavigationMeshGenerator extends Object:

  ## Bakes the `navigation_mesh` with source geometry collected starting from the `root_node`.
  func bake(navigation_mesh: NavigationMesh, root_node: Node) -> void: pass

  ## Bakes the provided `navigation_mesh` with the data from the provided `source_geometry_data`. After the process is finished the optional `callback` will be called.
  func bake_from_source_geometry_data(navigation_mesh: NavigationMesh, source_geometry_data: NavigationMeshSourceGeometryData3D, callback: Callable = Callable()) -> void: pass

  ## Removes all polygons and vertices from the provided `navigation_mesh` resource.
  func clear(navigation_mesh: NavigationMesh) -> void: pass

  ## Parses the `SceneTree` for source geometry according to the properties of `navigation_mesh`. Updates the provided `source_geometry_data` resource with the resulting data. The resource can then be used to bake a navigation mesh with `bake_from_source_geometry_data`. After the process is finished the optional `callback` will be called.
  func parse_source_geometry_data(navigation_mesh: NavigationMesh, source_geometry_data: NavigationMeshSourceGeometryData3D, root_node: Node, callback: Callable = Callable()) -> void: pass
