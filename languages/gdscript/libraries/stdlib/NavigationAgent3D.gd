## A 3D agent used to pathfind to a position while avoiding obstacles.
class NavigationAgent3D extends Node:

  ## Returns the distance to the target position, using the agent's global position. The user must set `target_position` in order for this to be accurate.
  func distance_to_target() -> float: pass

  ## Returns whether or not the specified layer of the `avoidance_layers` bitmask is enabled, given a `layer_number` between 1 and 32.
  func get_avoidance_layer_value(layer_number: int) -> bool: pass

  ## Returns whether or not the specified mask of the `avoidance_mask` bitmask is enabled, given a `mask_number` between 1 and 32.
  func get_avoidance_mask_value(mask_number: int) -> bool: pass

  ## Returns this agent's current path from start to finish in global coordinates. The path only updates when the target position is changed or the agent requires a repath. The path array is not intended to be used in direct path movement as the agent has its own internal path logic that would get corrupted by changing the path array manually. Use the intended `get_next_path_position` once every physics frame to receive the next path point for the agent's movement as this function also updates the internal path logic.
  func get_current_navigation_path() -> PackedVector3Array: pass

  ## Returns which index the agent is currently on in the navigation path's `PackedVector3Array`.
  func get_current_navigation_path_index() -> int: pass

  ## Returns the path query result for the path the agent is currently following.
  func get_current_navigation_result() -> NavigationPathQueryResult3D: pass

  ## Returns the reachable final position of the current navigation path in global coordinates. This position can change if the agent needs to update the navigation path which makes the agent emit the `path_changed` signal.
  func get_final_position() -> Vector3: pass

  ## Returns whether or not the specified layer of the `navigation_layers` bitmask is enabled, given a `layer_number` between 1 and 32.
  func get_navigation_layer_value(layer_number: int) -> bool: pass

  ## Returns the `RID` of the navigation map for this NavigationAgent node. This function returns always the map set on the NavigationAgent node and not the map of the abstract agent on the NavigationServer. If the agent map is changed directly with the NavigationServer API the NavigationAgent node will not be aware of the map change. Use `set_navigation_map` to change the navigation map for the NavigationAgent and also update the agent on the NavigationServer.
  func get_navigation_map() -> RID: pass

  ## Returns the next position in global coordinates that can be moved to, making sure that there are no static objects in the way. If the agent does not have a navigation path, it will return the position of the agent's parent. The use of this function once every physics frame is required to update the internal path logic of the NavigationAgent.
  func get_next_path_position() -> Vector3: pass

  ## Returns the length of the currently calculated path. The returned value is `0.0`, if the path is still calculating or no calculation has been requested yet.
  func get_path_length() -> float: pass

  ## Returns the `RID` of this agent on the `NavigationServer3D`.
  func get_rid() -> RID: pass

  ## Returns `true` if the agent's navigation has finished. If the target is reachable, navigation ends when the target is reached. If the target is unreachable, navigation ends when the last waypoint of the path is reached.
  func is_navigation_finished() -> bool: pass

  ## Returns `true` if `get_final_position` is within `target_desired_distance` of the `target_position`.
  func is_target_reachable() -> bool: pass

  ## Returns `true` if the agent reached the target, i.e. the agent moved within `target_desired_distance` of the `target_position`. It may not always be possible to reach the target but it should always be possible to reach the final position. See `get_final_position`.
  func is_target_reached() -> bool: pass

  ## Based on `value`, enables or disables the specified layer in the `avoidance_layers` bitmask, given a `layer_number` between 1 and 32.
  func set_avoidance_layer_value(layer_number: int, value: bool) -> void: pass

  ## Based on `value`, enables or disables the specified mask in the `avoidance_mask` bitmask, given a `mask_number` between 1 and 32.
  func set_avoidance_mask_value(mask_number: int, value: bool) -> void: pass

  ## Based on `value`, enables or disables the specified layer in the `navigation_layers` bitmask, given a `layer_number` between 1 and 32.
  func set_navigation_layer_value(layer_number: int, value: bool) -> void: pass

  ## Sets the `RID` of the navigation map this NavigationAgent node should use and also updates the `agent` on the NavigationServer.
  func set_navigation_map(navigation_map: RID) -> void: pass

  ## Replaces the internal velocity in the collision avoidance simulation with `velocity`. When an agent is teleported to a new position this function should be used in the same frame. If called frequently this function can get agents stuck.
  func set_velocity_forced(velocity: Vector3) -> void: pass

  ## Signals that the agent reached a navigation link. Emitted when the agent moves within `path_desired_distance` of the next position of the path when that position is a navigation link.
  signal link_reached(details: Dictionary)

  ## Signals that the agent's navigation has finished. If the target is reachable, navigation ends when the target is reached. If the target is unreachable, navigation ends when the last waypoint of the path is reached. This signal is emitted only once per loaded path.
  signal navigation_finished()

  ## Emitted when the agent had to update the loaded path:
  signal path_changed()

  ## Signals that the agent reached the target, i.e. the agent moved within `target_desired_distance` of the `target_position`. This signal is emitted only once per loaded path.
  signal target_reached()

  ## Notifies when the collision avoidance velocity is calculated. Emitted every update as long as `avoidance_enabled` is `true` and the agent has a navigation map.
  signal velocity_computed(safe_velocity: Vector3)

  ## Signals that the agent reached a waypoint. Emitted when the agent moves within `path_desired_distance` of the next position of the path.
  signal waypoint_reached(details: Dictionary)

  ## If `true` the agent is registered for an RVO avoidance callback on the `NavigationServer3D`. When `velocity` is set and the processing is completed a `safe_velocity` Vector3 is received with a signal connection to `velocity_computed`. Avoidance processing with many registered agents has a significant performance cost and should only be enabled on agents that currently require it.
  var avoidance_enabled: bool

  ## A bitfield determining the avoidance layers for this NavigationAgent. Other agents with a matching bit on the `avoidance_mask` will avoid this agent.
  var avoidance_layers: int

  ## A bitfield determining what other avoidance agents and obstacles this NavigationAgent will avoid when a bit matches at least one of their `avoidance_layers`.
  var avoidance_mask: int

  ## The agent does not adjust the velocity for other agents that would match the `avoidance_mask` but have a lower `avoidance_priority`. This in turn makes the other agents with lower priority adjust their velocities even more to avoid collision with this agent.
  var avoidance_priority: float

  ## If `true` shows debug visuals for this agent.
  var debug_enabled: bool

  ## If `debug_use_custom` is `true` uses this color for this agent instead of global color.
  var debug_path_custom_color: Color

  ## If `debug_use_custom` is `true` uses this rasterized point size for rendering path points for this agent instead of global point size.
  var debug_path_custom_point_size: float

  ## If `true` uses the defined `debug_path_custom_color` for this agent instead of global color.
  var debug_use_custom: bool

  ## The height of the avoidance agent. Agents will ignore other agents or obstacles that are above or below their current position + height in 2D avoidance. Does nothing in 3D avoidance which uses radius spheres alone.
  var height: float

  ## If `true`, and the agent uses 2D avoidance, it will remember the set y-axis velocity and reapply it after the avoidance step. While 2D avoidance has no y-axis and simulates on a flat plane this setting can help to soften the most obvious clipping on uneven 3D geometry.
  var keep_y_velocity: bool

  ## The maximum number of neighbors for the agent to consider.
  var max_neighbors: int

  ## The maximum speed that an agent can move.
  var max_speed: float

  ## A bitfield determining which navigation layers of navigation regions this agent will use to calculate a path. Changing it during runtime will clear the current navigation path and generate a new one, according to the new navigation layers.
  var navigation_layers: int

  ## The distance to search for other agents.
  var neighbor_distance: float

  ## The distance threshold before a path point is considered to be reached. This allows agents to not have to hit a path point on the path exactly, but only to reach its general area. If this value is set too high, the NavigationAgent will skip points on the path, which can lead to it leaving the navigation mesh. If this value is set too low, the NavigationAgent will be stuck in a repath loop because it will constantly overshoot the distance to the next point on each physics frame update.
  var path_desired_distance: float

  ## The height offset is subtracted from the y-axis value of any vector path position for this NavigationAgent. The NavigationAgent height offset does not change or influence the navigation mesh or pathfinding query result. Additional navigation maps that use regions with navigation meshes that the developer baked with appropriate agent radius or height values are required to support different-sized agents.
  var path_height_offset: float

  ## The maximum distance the agent is allowed away from the ideal path to the final position. This can happen due to trying to avoid collisions. When the maximum distance is exceeded, it recalculates the ideal path.
  var path_max_distance: float

  ## Additional information to return with the navigation path.
  var path_metadata_flags: int

  ## The path postprocessing applied to the raw path corridor found by the `pathfinding_algorithm`.
  var path_postprocessing: int

  ## The maximum allowed length of the returned path in world units. A path will be clipped when going over this length.
  var path_return_max_length: float

  ## The maximum allowed radius in world units that the returned path can be from the path start. The path will be clipped when going over this radius. Compared to `path_return_max_length`, this allows the agent to go that much further, if they need to walk around a corner.
  var path_return_max_radius: float

  ## The maximum distance a searched polygon can be away from the start polygon before the pathfinding cancels the search for a path to the (possibly unreachable or very far away) target position polygon. In this case the pathfinding resets and builds a path from the start polygon to the polygon that was found closest to the target position so far. A value of `0` or below counts as unlimited. In case of unlimited the pathfinding will search all polygons connected with the start polygon until either the target position polygon is found or all available polygon search options are exhausted.
  var path_search_max_distance: float

  ## The maximum number of polygons that are searched before the pathfinding cancels the search for a path to the (possibly unreachable or very far away) target position polygon. In this case the pathfinding resets and builds a path from the start polygon to the polygon that was found closest to the target position so far. A value of `0` or below counts as unlimited. In case of unlimited the pathfinding will search all polygons connected with the start polygon until either the target position polygon is found or all available polygon search options are exhausted.
  var path_search_max_polygons: int

  ## The pathfinding algorithm used in the path query.
  var pathfinding_algorithm: int

  ## The radius of the avoidance agent. This is the "body" of the avoidance agent and not the avoidance maneuver starting radius (which is controlled by `neighbor_distance`).
  var radius: float

  ## The path simplification amount in world units.
  var simplify_epsilon: float

  ## If `true` a simplified version of the path will be returned with less critical path points removed. The simplification amount is controlled by `simplify_epsilon`. The simplification uses a variant of Ramer-Douglas-Peucker algorithm for curve point decimation.
  var simplify_path: bool

  ## The distance threshold before the target is considered to be reached. On reaching the target, `target_reached` is emitted and navigation ends (see `is_navigation_finished` and `navigation_finished`).
  var target_desired_distance: float

  ## If set, a new navigation path from the current agent position to the `target_position` is requested from the NavigationServer.
  var target_position: Vector3

  ## The minimal amount of time for which this agent's velocities, that are computed with the collision avoidance algorithm, are safe with respect to other agents. The larger the number, the sooner the agent will respond to other agents, but less freedom in choosing its velocities. A too high value will slow down agent movement considerably. Must be positive.
  var time_horizon_agents: float

  ## The minimal amount of time for which this agent's velocities, that are computed with the collision avoidance algorithm, are safe with respect to static avoidance obstacles. The larger the number, the sooner the agent will respond to static avoidance obstacles, but less freedom in choosing its velocities. A too high value will slow down agent movement considerably. Must be positive.
  var time_horizon_obstacles: float

  ## If `true`, the agent calculates avoidance velocities in 3D omnidirectionally, e.g. for games that take place in air, underwater or space. Agents using 3D avoidance only avoid other agents using 3D avoidance, and react to radius-based avoidance obstacles. They ignore any vertex-based obstacles.
  var use_3d_avoidance: bool

  ## Sets the new wanted velocity for the agent. The avoidance simulation will try to fulfill this velocity if possible but will modify it to avoid collision with other agents and obstacles. When an agent is teleported to a new position, use `set_velocity_forced` as well to reset the internal simulation velocity.
  var velocity: Vector3
