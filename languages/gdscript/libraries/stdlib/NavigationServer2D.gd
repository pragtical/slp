## A server interface for low-level 2D navigation access.
class NavigationServer2D extends Object:

  ## Creates the agent.
  func agent_create() -> RID: pass

  ## Return `true` if the specified `agent` uses avoidance.
  func agent_get_avoidance_enabled(agent: RID) -> bool: pass

  ## Returns the `avoidance_layers` bitmask of the specified `agent`.
  func agent_get_avoidance_layers(agent: RID) -> int: pass

  ## Returns the `avoidance_mask` bitmask of the specified `agent`.
  func agent_get_avoidance_mask(agent: RID) -> int: pass

  ## Returns the `avoidance_priority` of the specified `agent`.
  func agent_get_avoidance_priority(agent: RID) -> float: pass

  ## Returns the navigation map `RID` the requested `agent` is currently assigned to.
  func agent_get_map(agent: RID) -> RID: pass

  ## Returns the maximum number of other agents the specified `agent` takes into account in the navigation.
  func agent_get_max_neighbors(agent: RID) -> int: pass

  ## Returns the maximum speed of the specified `agent`.
  func agent_get_max_speed(agent: RID) -> float: pass

  ## Returns the maximum distance to other agents the specified `agent` takes into account in the navigation.
  func agent_get_neighbor_distance(agent: RID) -> float: pass

  ## Returns `true` if the specified `agent` is paused.
  func agent_get_paused(agent: RID) -> bool: pass

  ## Returns the position of the specified `agent` in world space.
  func agent_get_position(agent: RID) -> Vector2: pass

  ## Returns the radius of the specified `agent`.
  func agent_get_radius(agent: RID) -> float: pass

  ## Returns the minimal amount of time for which the specified `agent`'s velocities that are computed by the simulation are safe with respect to other agents.
  func agent_get_time_horizon_agents(agent: RID) -> float: pass

  ## Returns the minimal amount of time for which the specified `agent`'s velocities that are computed by the simulation are safe with respect to static avoidance obstacles.
  func agent_get_time_horizon_obstacles(agent: RID) -> float: pass

  ## Returns the velocity of the specified `agent`.
  func agent_get_velocity(agent: RID) -> Vector2: pass

  ## Return `true` if the specified `agent` has an avoidance callback.
  func agent_has_avoidance_callback(agent: RID) -> bool: pass

  ## Returns `true` if the map got changed the previous frame.
  func agent_is_map_changed(agent: RID) -> bool: pass

  ## Sets the callback `Callable` that gets called after each avoidance processing step for the `agent`. The calculated `safe_velocity` will be dispatched with a signal to the object just before the physics calculations.
  func agent_set_avoidance_callback(agent: RID, callback: Callable) -> void: pass

  ## If `enabled` is `true`, the specified `agent` uses avoidance.
  func agent_set_avoidance_enabled(agent: RID, enabled: bool) -> void: pass

  ## Set the agent's `avoidance_layers` bitmask.
  func agent_set_avoidance_layers(agent: RID, layers: int) -> void: pass

  ## Set the agent's `avoidance_mask` bitmask.
  func agent_set_avoidance_mask(agent: RID, mask: int) -> void: pass

  ## Set the agent's `avoidance_priority` with a `priority` between 0.0 (lowest priority) to 1.0 (highest priority).
  func agent_set_avoidance_priority(agent: RID, priority: float) -> void: pass

  ## Puts the agent in the map.
  func agent_set_map(agent: RID, map: RID) -> void: pass

  ## Sets the maximum number of other agents the agent takes into account in the navigation. The larger this number, the longer the running time of the simulation. If the number is too low, the simulation will not be safe.
  func agent_set_max_neighbors(agent: RID, count: int) -> void: pass

  ## Sets the maximum speed of the agent. Must be positive.
  func agent_set_max_speed(agent: RID, max_speed: float) -> void: pass

  ## Sets the maximum distance to other agents this agent takes into account in the navigation. The larger this number, the longer the running time of the simulation. If the number is too low, the simulation will not be safe.
  func agent_set_neighbor_distance(agent: RID, distance: float) -> void: pass

  ## If `paused` is `true` the specified `agent` will not be processed. For example, it will not calculate avoidance velocities or receive avoidance callbacks.
  func agent_set_paused(agent: RID, paused: bool) -> void: pass

  ## Sets the position of the agent in world space.
  func agent_set_position(agent: RID, position: Vector2) -> void: pass

  ## Sets the radius of the agent.
  func agent_set_radius(agent: RID, radius: float) -> void: pass

  ## The minimal amount of time for which the agent's velocities that are computed by the simulation are safe with respect to other agents. The larger this number, the sooner this agent will respond to the presence of other agents, but the less freedom this agent has in choosing its velocities. A too high value will slow down agent movement considerably. Must be positive.
  func agent_set_time_horizon_agents(agent: RID, time_horizon: float) -> void: pass

  ## The minimal amount of time for which the agent's velocities that are computed by the simulation are safe with respect to static avoidance obstacles. The larger this number, the sooner this agent will respond to the presence of static avoidance obstacles, but the less freedom this agent has in choosing its velocities. A too high value will slow down agent movement considerably. Must be positive.
  func agent_set_time_horizon_obstacles(agent: RID, time_horizon: float) -> void: pass

  ## Sets `velocity` as the new wanted velocity for the specified `agent`. The avoidance simulation will try to achieve this velocity if possible, but will adjust it to avoid colliding with other agents and obstacles. When an agent is teleported to a new position far away, use `agent_set_velocity_forced` instead to reset the internal velocity state.
  func agent_set_velocity(agent: RID, velocity: Vector2) -> void: pass

  ## Replaces the internal velocity in the collision avoidance simulation with `velocity` for the specified `agent`. When an agent is teleported to a new position far away this function should be used in the same frame. If called frequently this function can get agents stuck.
  func agent_set_velocity_forced(agent: RID, velocity: Vector2) -> void: pass

  ## Bakes the provided `navigation_polygon` with the data from the provided `source_geometry_data`. After the process is finished the optional `callback` will be called.
  func bake_from_source_geometry_data(navigation_polygon: NavigationPolygon, source_geometry_data: NavigationMeshSourceGeometryData2D, callback: Callable = Callable()) -> void: pass

  ## Bakes the provided `navigation_polygon` with the data from the provided `source_geometry_data` as an async task running on a background thread. After the process is finished the optional `callback` will be called.
  func bake_from_source_geometry_data_async(navigation_polygon: NavigationPolygon, source_geometry_data: NavigationMeshSourceGeometryData2D, callback: Callable = Callable()) -> void: pass

  ## Destroys the given RID.
  func free_rid(rid: RID) -> void: pass

  ## Returns `true` when the NavigationServer has debug enabled.
  func get_debug_enabled() -> bool: pass

  ## Returns all created navigation map `RID`s on the NavigationServer. This returns both 2D and 3D created navigation maps as there is technically no distinction between them.
  func get_maps() -> RID[]: pass

  ## Returns information about the current state of the NavigationServer.
  func get_process_info(process_info: int) -> int: pass

  ## Returns `true` when the provided navigation polygon is being baked on a background thread.
  func is_baking_navigation_polygon(navigation_polygon: NavigationPolygon) -> bool: pass

  ## Create a new link between two positions on a map.
  func link_create() -> RID: pass

  ## Returns `true` if the specified `link` is enabled.
  func link_get_enabled(link: RID) -> bool: pass

  ## Returns the ending position of this `link`.
  func link_get_end_position(link: RID) -> Vector2: pass

  ## Returns the enter cost of this `link`.
  func link_get_enter_cost(link: RID) -> float: pass

  ## Returns the current iteration ID of the navigation link. Every time the navigation link changes and synchronizes, the iteration ID increases. An iteration ID of `0` means the navigation link has never synchronized.
  func link_get_iteration_id(link: RID) -> int: pass

  ## Returns the navigation map `RID` the requested `link` is currently assigned to.
  func link_get_map(link: RID) -> RID: pass

  ## Returns the navigation layers for this `link`.
  func link_get_navigation_layers(link: RID) -> int: pass

  ## Returns the `ObjectID` of the object which manages this link.
  func link_get_owner_id(link: RID) -> int: pass

  ## Returns the starting position of this `link`.
  func link_get_start_position(link: RID) -> Vector2: pass

  ## Returns the travel cost of this `link`.
  func link_get_travel_cost(link: RID) -> float: pass

  ## Returns whether this `link` can be travelled in both directions.
  func link_is_bidirectional(link: RID) -> bool: pass

  ## Sets whether this `link` can be travelled in both directions.
  func link_set_bidirectional(link: RID, bidirectional: bool) -> void: pass

  ## If `enabled` is `true`, the specified `link` will contribute to its current navigation map.
  func link_set_enabled(link: RID, enabled: bool) -> void: pass

  ## Sets the exit position for the `link`.
  func link_set_end_position(link: RID, position: Vector2) -> void: pass

  ## Sets the `enter_cost` for this `link`.
  func link_set_enter_cost(link: RID, enter_cost: float) -> void: pass

  ## Sets the navigation map `RID` for the link.
  func link_set_map(link: RID, map: RID) -> void: pass

  ## Sets the given `link`'s navigation layers to `navigation_layers`. This allows selecting links from a path request (when using `NavigationServer2D.map_get_path`).
  func link_set_navigation_layers(link: RID, navigation_layers: int) -> void: pass

  ## Set the `ObjectID` of the object which manages this link.
  func link_set_owner_id(link: RID, owner_id: int) -> void: pass

  ## Sets the entry position for this `link`.
  func link_set_start_position(link: RID, position: Vector2) -> void: pass

  ## Sets the `travel_cost` for this `link`.
  func link_set_travel_cost(link: RID, travel_cost: float) -> void: pass

  ## Create a new map.
  func map_create() -> RID: pass

  ## This function immediately forces synchronization of the specified navigation `map` `RID`. By default navigation maps are only synchronized at the end of each physics frame. This function can be used to immediately (re)calculate all the navigation meshes and region connections of the navigation map. This makes it possible to query a navigation path for a changed map immediately and in the same frame (multiple times if needed).
  func map_force_update(map: RID) -> void: pass

  ## Returns all navigation agent `RID`s that are currently assigned to the requested navigation `map`.
  func map_get_agents(map: RID) -> RID[]: pass

  ## Returns the map cell size used to rasterize the navigation mesh vertices.
  func map_get_cell_size(map: RID) -> float: pass

  ## Returns the navigation mesh surface point closest to the provided `to_point` on the navigation `map`.
  func map_get_closest_point(map: RID, to_point: Vector2) -> Vector2: pass

  ## Returns the owner region RID for the navigation mesh surface point closest to the provided `to_point` on the navigation `map`.
  func map_get_closest_point_owner(map: RID, to_point: Vector2) -> RID: pass

  ## Returns the edge connection margin of the map. The edge connection margin is a distance used to connect two regions.
  func map_get_edge_connection_margin(map: RID) -> float: pass

  ## Returns the current iteration id of the navigation map. Every time the navigation map changes and synchronizes the iteration id increases. An iteration id of 0 means the navigation map has never synchronized.
  func map_get_iteration_id(map: RID) -> int: pass

  ## Returns the link connection radius of the map. This distance is the maximum range any link will search for navigation mesh polygons to connect to.
  func map_get_link_connection_radius(map: RID) -> float: pass

  ## Returns all navigation link `RID`s that are currently assigned to the requested navigation `map`.
  func map_get_links(map: RID) -> RID[]: pass

  ## Returns the map's internal merge rasterizer cell scale.
  func map_get_merge_rasterizer_cell_scale(map: RID) -> float: pass

  ## Returns all navigation obstacle `RID`s that are currently assigned to the requested navigation `map`.
  func map_get_obstacles(map: RID) -> RID[]: pass

  ## Returns the navigation path to reach the destination from the origin. `navigation_layers` is a bitmask of all region navigation layers that are allowed to be in the path.
  func map_get_path(map: RID, origin: Vector2, destination: Vector2, optimize: bool, navigation_layers: int = 1) -> PackedVector2Array: pass

  ## Returns a random position picked from all map region polygons with matching `navigation_layers`.
  func map_get_random_point(map: RID, navigation_layers: int, uniformly: bool) -> Vector2: pass

  ## Returns all navigation region `RID`s that are currently assigned to the requested navigation `map`.
  func map_get_regions(map: RID) -> RID[]: pass

  ## Returns `true` if the `map` synchronization uses an async process that runs on a background thread.
  func map_get_use_async_iterations(map: RID) -> bool: pass

  ## Returns whether the navigation `map` allows navigation regions to use edge connections to connect with other navigation regions within proximity of the navigation map edge connection margin.
  func map_get_use_edge_connections(map: RID) -> bool: pass

  ## Returns `true` if the map is active.
  func map_is_active(map: RID) -> bool: pass

  ## Sets the map active.
  func map_set_active(map: RID, active: bool) -> void: pass

  ## Sets the map cell size used to rasterize the navigation mesh vertices. Must match with the cell size of the used navigation meshes.
  func map_set_cell_size(map: RID, cell_size: float) -> void: pass

  ## Set the map edge connection margin used to weld the compatible region edges.
  func map_set_edge_connection_margin(map: RID, margin: float) -> void: pass

  ## Set the map's link connection radius used to connect links to navigation polygons.
  func map_set_link_connection_radius(map: RID, radius: float) -> void: pass

  ## Set the map's internal merge rasterizer cell scale used to control merging sensitivity.
  func map_set_merge_rasterizer_cell_scale(map: RID, scale: float) -> void: pass

  ## If `enabled` is `true` the `map` synchronization uses an async process that runs on a background thread.
  func map_set_use_async_iterations(map: RID, enabled: bool) -> void: pass

  ## Set the navigation `map` edge connection use. If `enabled` is `true`, the navigation map allows navigation regions to use edge connections to connect with other navigation regions within proximity of the navigation map edge connection margin.
  func map_set_use_edge_connections(map: RID, enabled: bool) -> void: pass

  ## Creates a new navigation obstacle.
  func obstacle_create() -> RID: pass

  ## Returns `true` if the provided `obstacle` has avoidance enabled.
  func obstacle_get_avoidance_enabled(obstacle: RID) -> bool: pass

  ## Returns the `avoidance_layers` bitmask of the specified `obstacle`.
  func obstacle_get_avoidance_layers(obstacle: RID) -> int: pass

  ## Returns the navigation map `RID` the requested `obstacle` is currently assigned to.
  func obstacle_get_map(obstacle: RID) -> RID: pass

  ## Returns `true` if the specified `obstacle` is paused.
  func obstacle_get_paused(obstacle: RID) -> bool: pass

  ## Returns the position of the specified `obstacle` in world space.
  func obstacle_get_position(obstacle: RID) -> Vector2: pass

  ## Returns the radius of the specified dynamic `obstacle`.
  func obstacle_get_radius(obstacle: RID) -> float: pass

  ## Returns the velocity of the specified dynamic `obstacle`.
  func obstacle_get_velocity(obstacle: RID) -> Vector2: pass

  ## Returns the outline vertices for the specified `obstacle`.
  func obstacle_get_vertices(obstacle: RID) -> PackedVector2Array: pass

  ## If `enabled` is `true`, the provided `obstacle` affects avoidance using agents.
  func obstacle_set_avoidance_enabled(obstacle: RID, enabled: bool) -> void: pass

  ## Sets the given `obstacle`'s avoidance layers to `layers`.
  func obstacle_set_avoidance_layers(obstacle: RID, layers: int) -> void: pass

  ## Sets the navigation map `RID` for the obstacle.
  func obstacle_set_map(obstacle: RID, map: RID) -> void: pass

  ## If `paused` is `true` the specified `obstacle` will not be processed. For example, it will no longer affect avoidance velocities.
  func obstacle_set_paused(obstacle: RID, paused: bool) -> void: pass

  ## Sets the position of the obstacle in world space.
  func obstacle_set_position(obstacle: RID, position: Vector2) -> void: pass

  ## Sets the radius of the dynamic obstacle.
  func obstacle_set_radius(obstacle: RID, radius: float) -> void: pass

  ## Sets `velocity` of the dynamic `obstacle`. Allows other agents to better predict the movement of the dynamic obstacle. Only works in combination with the radius of the obstacle.
  func obstacle_set_velocity(obstacle: RID, velocity: Vector2) -> void: pass

  ## Sets the outline vertices for the obstacle. If the vertices are winded in clockwise order agents will be pushed in by the obstacle, else they will be pushed out.
  func obstacle_set_vertices(obstacle: RID, vertices: PackedVector2Array) -> void: pass

  ## Parses the `SceneTree` for source geometry according to the properties of `navigation_polygon`. Updates the provided `source_geometry_data` resource with the resulting data. The resource can then be used to bake a navigation mesh with `bake_from_source_geometry_data`. After the process is finished the optional `callback` will be called.
  func parse_source_geometry_data(navigation_polygon: NavigationPolygon, source_geometry_data: NavigationMeshSourceGeometryData2D, root_node: Node, callback: Callable = Callable()) -> void: pass

  ## Queries a path in a given navigation map. Start and target position and other parameters are defined through `NavigationPathQueryParameters2D`. Updates the provided `NavigationPathQueryResult2D` result object with the path among other results requested by the query. After the process is finished the optional `callback` will be called.
  func query_path(parameters: NavigationPathQueryParameters2D, result: NavigationPathQueryResult2D, callback: Callable = Callable()) -> void: pass

  ## Creates a new region.
  func region_create() -> RID: pass

  ## Returns the axis-aligned rectangle for the `region`'s transformed navigation mesh.
  func region_get_bounds(region: RID) -> Rect2: pass

  ## Returns the navigation mesh surface point closest to the provided `to_point` on the navigation `region`.
  func region_get_closest_point(region: RID, to_point: Vector2) -> Vector2: pass

  ## Returns the ending point of a connection door. `connection` is an index between 0 and the return value of `region_get_connections_count`.
  func region_get_connection_pathway_end(region: RID, connection: int) -> Vector2: pass

  ## Returns the starting point of a connection door. `connection` is an index between 0 and the return value of `region_get_connections_count`.
  func region_get_connection_pathway_start(region: RID, connection: int) -> Vector2: pass

  ## Returns how many connections this `region` has with other regions in the map.
  func region_get_connections_count(region: RID) -> int: pass

  ## Returns `true` if the specified `region` is enabled.
  func region_get_enabled(region: RID) -> bool: pass

  ## Returns the enter cost of this `region`.
  func region_get_enter_cost(region: RID) -> float: pass

  ## Returns the current iteration ID of the navigation region. Every time the navigation region changes and synchronizes, the iteration ID increases. An iteration ID of `0` means the navigation region has never synchronized.
  func region_get_iteration_id(region: RID) -> int: pass

  ## Returns the navigation map `RID` the requested `region` is currently assigned to.
  func region_get_map(region: RID) -> RID: pass

  ## Returns the region's navigation layers.
  func region_get_navigation_layers(region: RID) -> int: pass

  ## Returns the `ObjectID` of the object which manages this region.
  func region_get_owner_id(region: RID) -> int: pass

  ## Returns a random position picked from all region polygons with matching `navigation_layers`.
  func region_get_random_point(region: RID, navigation_layers: int, uniformly: bool) -> Vector2: pass

  ## Returns the global transformation of this `region`.
  func region_get_transform(region: RID) -> Transform2D: pass

  ## Returns the travel cost of this `region`.
  func region_get_travel_cost(region: RID) -> float: pass

  ## Returns `true` if the `region` uses an async synchronization process that runs on a background thread.
  func region_get_use_async_iterations(region: RID) -> bool: pass

  ## Returns whether the navigation `region` is set to use edge connections to connect with other navigation regions within proximity of the navigation map edge connection margin.
  func region_get_use_edge_connections(region: RID) -> bool: pass

  ## Returns `true` if the provided `point` in world space is currently owned by the provided navigation `region`. Owned in this context means that one of the region's navigation mesh polygon faces has a possible position at the closest distance to this point compared to all other navigation meshes from other navigation regions that are also registered on the navigation map of the provided region.
  func region_owns_point(region: RID, point: Vector2) -> bool: pass

  ## If `enabled` is `true` the specified `region` will contribute to its current navigation map.
  func region_set_enabled(region: RID, enabled: bool) -> void: pass

  ## Sets the `enter_cost` for this `region`.
  func region_set_enter_cost(region: RID, enter_cost: float) -> void: pass

  ## Sets the map for the region.
  func region_set_map(region: RID, map: RID) -> void: pass

  ## Set the region's navigation layers. This allows selecting regions from a path request (when using `NavigationServer2D.map_get_path`).
  func region_set_navigation_layers(region: RID, navigation_layers: int) -> void: pass

  ## Sets the `navigation_polygon` for the region.
  func region_set_navigation_polygon(region: RID, navigation_polygon: NavigationPolygon) -> void: pass

  ## Set the `ObjectID` of the object which manages this region.
  func region_set_owner_id(region: RID, owner_id: int) -> void: pass

  ## Sets the global transformation for the region.
  func region_set_transform(region: RID, transform: Transform2D) -> void: pass

  ## Sets the `travel_cost` for this `region`.
  func region_set_travel_cost(region: RID, travel_cost: float) -> void: pass

  ## If `enabled` is `true` the `region` uses an async synchronization process that runs on a background thread.
  func region_set_use_async_iterations(region: RID, enabled: bool) -> void: pass

  ## If `enabled` is `true`, the navigation `region` will use edge connections to connect with other navigation regions within proximity of the navigation map edge connection margin.
  func region_set_use_edge_connections(region: RID, enabled: bool) -> void: pass

  ## Control activation of this server.
  func set_active(active: bool) -> void: pass

  ## If `true` enables debug mode on the NavigationServer.
  func set_debug_enabled(enabled: bool) -> void: pass

  ## Returns a simplified version of `path` with less critical path points removed. The simplification amount is in world units and controlled by `epsilon`. The simplification uses a variant of Ramer-Douglas-Peucker algorithm for curve point decimation.
  func simplify_path(path: PackedVector2Array, epsilon: float) -> PackedVector2Array: pass

  ## Creates a new source geometry parser. If a `Callable` is set for the parser with `source_geometry_parser_set_callback` the callback will be called for every single node that gets parsed whenever `parse_source_geometry_data` is used.
  func source_geometry_parser_create() -> RID: pass

  ## Sets the `callback` `Callable` for the specific source geometry `parser`. The `Callable` will receive a call with the following parameters:
  func source_geometry_parser_set_callback(parser: RID, callback: Callable) -> void: pass

  ## Emitted when avoidance debug settings are changed. Only available in debug builds.
  signal avoidance_debug_changed()

  ## Emitted when a navigation map is updated, when a region moves or is modified.
  signal map_changed(map: RID)

  ## Emitted when navigation debug settings are changed. Only available in debug builds.
  signal navigation_debug_changed()

  ## Constant to get the number of active navigation maps.
  const INFO_ACTIVE_MAPS = 0

  ## Constant to get the number of active navigation regions.
  const INFO_REGION_COUNT = 1

  ## Constant to get the number of active navigation agents processing avoidance.
  const INFO_AGENT_COUNT = 2

  ## Constant to get the number of active navigation links.
  const INFO_LINK_COUNT = 3

  ## Constant to get the number of navigation mesh polygons.
  const INFO_POLYGON_COUNT = 4

  ## Constant to get the number of navigation mesh polygon edges.
  const INFO_EDGE_COUNT = 5

  ## Constant to get the number of navigation mesh polygon edges that were merged due to edge key overlap.
  const INFO_EDGE_MERGE_COUNT = 6

  ## Constant to get the number of navigation mesh polygon edges that are considered connected by edge proximity.
  const INFO_EDGE_CONNECTION_COUNT = 7

  ## Constant to get the number of navigation mesh polygon edges that could not be merged but may be still connected by edge proximity or with links.
  const INFO_EDGE_FREE_COUNT = 8

  ## Constant to get the number of active navigation obstacles.
  const INFO_OBSTACLE_COUNT = 9
