## A traversable 3D region that `NavigationAgent3D`s can use for pathfinding.
class NavigationRegion3D extends Node3D:

  ## Bakes the `NavigationMesh`. If `on_thread` is set to `true` (default), the baking is done on a separate thread. Baking on separate thread is useful because navigation baking is not a cheap operation. When it is completed, it automatically sets the new `NavigationMesh`. Please note that baking on separate thread may be very slow if geometry is parsed from meshes as async access to each mesh involves heavy synchronization. Also, please note that baking on a separate thread is automatically disabled on operating systems that cannot use threads (such as Web with threads disabled).
  func bake_navigation_mesh(on_thread: bool = true) -> void: pass

  ## Returns the axis-aligned bounding box for the region's transformed navigation mesh.
  func get_bounds() -> AABB: pass

  ## Returns whether or not the specified layer of the `navigation_layers` bitmask is enabled, given a `layer_number` between 1 and 32.
  func get_navigation_layer_value(layer_number: int) -> bool: pass

  ## Returns the current navigation map `RID` used by this region.
  func get_navigation_map() -> RID: pass

  ## Returns the `RID` of this region on the `NavigationServer3D`.
  func get_region_rid() -> RID: pass

  ## Returns the `RID` of this region on the `NavigationServer3D`. Combined with `NavigationServer3D.map_get_closest_point_owner` can be used to identify the `NavigationRegion3D` closest to a point on the merged navigation map.
  func get_rid() -> RID: pass

  ## Returns `true` when the `NavigationMesh` is being baked on a background thread.
  func is_baking() -> bool: pass

  ## Based on `value`, enables or disables the specified layer in the `navigation_layers` bitmask, given a `layer_number` between 1 and 32.
  func set_navigation_layer_value(layer_number: int, value: bool) -> void: pass

  ## Sets the `RID` of the navigation map this region should use. By default the region will automatically join the `World3D` default navigation map so this function is only required to override the default map.
  func set_navigation_map(navigation_map: RID) -> void: pass

  ## Notifies when the navigation mesh bake operation is completed.
  signal bake_finished()

  ## Notifies when the `NavigationMesh` has changed.
  signal navigation_mesh_changed()

  ## Determines if the `NavigationRegion3D` is enabled or disabled.
  var enabled: bool

  ## When pathfinding enters this region's navigation mesh from another region's navigation mesh, this property's value is added to the path distance used to determine the shortest path.
  var enter_cost: float

  ## A bitfield determining all navigation layers the region belongs to. These navigation layers can be checked upon when requesting a path with `NavigationServer3D.map_get_path`.
  var navigation_layers: int

  ## The `NavigationMesh` resource to use.
  var navigation_mesh: NavigationMesh

  ## When pathfinding moves inside this region's navigation mesh the traveled distances are multiplied with `travel_cost` for determining the shortest path.
  var travel_cost: float

  ## If enabled the navigation region will use edge connections to connect with other navigation regions within proximity of the navigation map edge connection margin.
  var use_edge_connections: bool
