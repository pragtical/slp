## An editor for graph-like structures, using `GraphNode`s.
class GraphEdit extends Control:

  ## Virtual method which can be overridden to customize how connections are drawn.
  func _get_connection_line(from_position: Vector2, to_position: Vector2) -> PackedVector2Array: pass

  ## Returns whether the `mouse_position` is in the input hot zone.
  func _is_in_input_hotzone(in_node: Object, in_port: int, mouse_position: Vector2) -> bool: pass

  ## Returns whether the `mouse_position` is in the output hot zone. For more information on hot zones, see `_is_in_input_hotzone`.
  func _is_in_output_hotzone(in_node: Object, in_port: int, mouse_position: Vector2) -> bool: pass

  ## This virtual method can be used to insert additional error detection while the user is dragging a connection over a valid port.
  func _is_node_hover_valid(from_node: StringName, from_port: int, to_node: StringName, to_port: int) -> bool: pass

  ## Allows the connection between two different port types. The port type is defined individually for the left and the right port of each slot with the `GraphNode.set_slot` method.
  func add_valid_connection_type(from_type: int, to_type: int) -> void: pass

  ## Allows to disconnect nodes when dragging from the left port of the `GraphNode`'s slot if it has the specified type. See also `remove_valid_left_disconnect_type`.
  func add_valid_left_disconnect_type(type: int) -> void: pass

  ## Allows to disconnect nodes when dragging from the right port of the `GraphNode`'s slot if it has the specified type. See also `remove_valid_right_disconnect_type`.
  func add_valid_right_disconnect_type(type: int) -> void: pass

  ## Rearranges selected nodes in a layout with minimum crossings between connections and uniform horizontal and vertical gap between nodes.
  func arrange_nodes() -> void: pass

  ## Attaches the `element` `GraphElement` to the `frame` `GraphFrame`.
  func attach_graph_element_to_frame(element: StringName, frame: StringName) -> void: pass

  ## Removes all connections between nodes.
  func clear_connections() -> void: pass

  ## Create a connection between the `from_port` of the `from_node` `GraphNode` and the `to_port` of the `to_node` `GraphNode`. If the connection already exists, no connection is created.
  func connect_node(from_node: StringName, from_port: int, to_node: StringName, to_port: int, keep_alive: bool = false) -> int: pass

  ## Detaches the `element` `GraphElement` from the `GraphFrame` it is currently attached to.
  func detach_graph_element_from_frame(element: StringName) -> void: pass

  ## Removes the connection between the `from_port` of the `from_node` `GraphNode` and the `to_port` of the `to_node` `GraphNode`. If the connection does not exist, no connection is removed.
  func disconnect_node(from_node: StringName, from_port: int, to_node: StringName, to_port: int) -> void: pass

  ## Ends the creation of the current connection. In other words, if you are dragging a connection you can use this method to abort the process and remove the line that followed your cursor.
  func force_connection_drag_end() -> void: pass

  ## Returns an array of node names that are attached to the `GraphFrame` with the given name.
  func get_attached_nodes_of_frame(frame: StringName) -> StringName[]: pass

  ## Returns the closest connection to the given point in screen space. If no connection is found within `max_distance` pixels, an empty `Dictionary` is returned.
  func get_closest_connection_at_point(point: Vector2, max_distance: float = 4.0) -> Dictionary: pass

  ## Returns the number of connections from `from_port` of `from_node`.
  func get_connection_count(from_node: StringName, from_port: int) -> int: pass

  ## Returns the points which would make up a connection between `from_node` and `to_node`.
  func get_connection_line(from_node: Vector2, to_node: Vector2) -> PackedVector2Array: pass

  ## Returns an `Array` containing a list of all connections for `node`.
  func get_connection_list_from_node(node: StringName) -> Dictionary[]: pass

  ## Returns an `Array` containing the list of connections that intersect with the given `Rect2`.
  func get_connections_intersecting_with_rect(rect: Rect2) -> Dictionary[]: pass

  ## Returns the `GraphFrame` that contains the `GraphElement` with the given name.
  func get_element_frame(element: StringName) -> GraphFrame: pass

  ## Gets the `HBoxContainer` that contains the zooming and grid snap controls in the top left of the graph. You can use this method to reposition the toolbar or to add your own custom controls to it.
  func get_menu_hbox() -> HBoxContainer: pass

  ## Returns `true` if the `from_port` of the `from_node` `GraphNode` is connected to the `to_port` of the `to_node` `GraphNode`.
  func is_node_connected(from_node: StringName, from_port: int, to_node: StringName, to_port: int) -> bool: pass

  ## Returns whether it's possible to make a connection between two different port types. The port type is defined individually for the left and the right port of each slot with the `GraphNode.set_slot` method.
  func is_valid_connection_type(from_type: int, to_type: int) -> bool: pass

  ## Disallows the connection between two different port types previously allowed by `add_valid_connection_type`. The port type is defined individually for the left and the right port of each slot with the `GraphNode.set_slot` method.
  func remove_valid_connection_type(from_type: int, to_type: int) -> void: pass

  ## Disallows to disconnect nodes when dragging from the left port of the `GraphNode`'s slot if it has the specified type. Use this to disable a disconnection previously allowed with `add_valid_left_disconnect_type`.
  func remove_valid_left_disconnect_type(type: int) -> void: pass

  ## Disallows to disconnect nodes when dragging from the right port of the `GraphNode`'s slot if it has the specified type. Use this to disable a disconnection previously allowed with `add_valid_right_disconnect_type`.
  func remove_valid_right_disconnect_type(type: int) -> void: pass

  ## Sets the coloration of the connection between `from_node`'s `from_port` and `to_node`'s `to_port` with the color provided in the [theme_item activity] theme property. The color is linearly interpolated between the connection color and the activity color using `amount` as weight.
  func set_connection_activity(from_node: StringName, from_port: int, to_node: StringName, to_port: int, amount: float) -> void: pass

  ## Sets the specified `node` as the one selected.
  func set_selected(node: Node) -> void: pass

  ## Emitted at the beginning of a `GraphElement`'s movement.
  signal begin_node_move()

  ## Emitted at the end of a connection drag.
  signal connection_drag_ended()

  ## Emitted at the beginning of a connection drag.
  signal connection_drag_started(from_node: StringName, from_port: int, is_output: bool)

  ## Emitted when user drags a connection from an input port into the empty space of the graph.
  signal connection_from_empty(to_node: StringName, to_port: int, release_position: Vector2)

  ## Emitted to the GraphEdit when the connection between the `from_port` of the `from_node` `GraphNode` and the `to_port` of the `to_node` `GraphNode` is attempted to be created.
  signal connection_request(from_node: StringName, from_port: int, to_node: StringName, to_port: int)

  ## Emitted when user drags a connection from an output port into the empty space of the graph.
  signal connection_to_empty(from_node: StringName, from_port: int, release_position: Vector2)

  ## Emitted when this `GraphEdit` captures a `ui_copy` action (`kbd`Ctrl + C[/kbd] by default). In general, this signal indicates that the selected `GraphElement`s should be copied.
  signal copy_nodes_request()

  ## Emitted when this `GraphEdit` captures a `ui_cut` action (`kbd`Ctrl + X[/kbd] by default). In general, this signal indicates that the selected `GraphElement`s should be cut.
  signal cut_nodes_request()

  ## Emitted when this `GraphEdit` captures a `ui_graph_delete` action (`kbd`Delete[/kbd] by default, or `kbd`Backspace[/kbd]/`kbd`Delete[/kbd] on macOS).
  signal delete_nodes_request(nodes: StringName[])

  ## Emitted to the GraphEdit when the connection between `from_port` of `from_node` `GraphNode` and `to_port` of `to_node` `GraphNode` is attempted to be removed.
  signal disconnection_request(from_node: StringName, from_port: int, to_node: StringName, to_port: int)

  ## Emitted when this `GraphEdit` captures a `ui_graph_duplicate` action (`kbd`Ctrl + D[/kbd] by default). In general, this signal indicates that the selected `GraphElement`s should be duplicated.
  signal duplicate_nodes_request()

  ## Emitted at the end of a `GraphElement`'s movement.
  signal end_node_move()

  ## Emitted when the `GraphFrame` `frame` is resized to `new_rect`.
  signal frame_rect_changed(frame: GraphFrame, new_rect: Rect2)

  ## Emitted when one or more `GraphElement`s are dropped onto the `GraphFrame` named `frame`, when they were not previously attached to any other one.
  signal graph_elements_linked_to_frame_request(elements: Array, frame: StringName)

  ## Emitted when the given `GraphElement` node is deselected.
  signal node_deselected(node: Node)

  ## Emitted when the given `GraphElement` node is selected.
  signal node_selected(node: Node)

  ## Emitted when this `GraphEdit` captures a `ui_paste` action (`kbd`Ctrl + V[/kbd] by default). In general, this signal indicates that previously copied `GraphElement`s should be pasted.
  signal paste_nodes_request()

  ## Emitted when a popup is requested. Happens on right-clicking in the GraphEdit. `at_position` is the position of the mouse pointer when the signal is sent.
  signal popup_request(at_position: Vector2)

  ## Emitted when the scroll offset is changed by the user. It will not be emitted when changed in code.
  signal scroll_offset_changed(offset: Vector2)

  ## Overrides `Control.clip_contents` on `GraphEdit`. Defaults to `true`.
  var clip_contents: bool

  ## If `true`, the lines between nodes will use antialiasing.
  var connection_lines_antialiased: bool

  ## The curvature of the lines between the nodes. 0 results in straight lines.
  var connection_lines_curvature: float

  ## The thickness of the lines between the nodes.
  var connection_lines_thickness: float

  ## The connections between `GraphNode`s.
  var connections: Dictionary[]

  ## Overrides `Control.focus_mode` on `GraphEdit`. Defaults to `2`.
  var focus_mode: int

  ## The pattern used for drawing the grid.
  var grid_pattern: int

  ## If `true`, the minimap is visible.
  var minimap_enabled: bool

  ## The opacity of the minimap rectangle.
  var minimap_opacity: float

  ## The size of the minimap rectangle. The map itself is based on the size of the grid area and is scaled to fit this rectangle.
  var minimap_size: Vector2

  ## Defines the control scheme for panning with mouse wheel.
  var panning_scheme: int

  ## If `true`, enables disconnection of existing connections in the GraphEdit by dragging the right end.
  var right_disconnects: bool

  ## The scroll offset.
  var scroll_offset: Vector2

  ## If `true`, the button to automatically arrange graph nodes is visible.
  var show_arrange_button: bool

  ## If `true`, the grid is visible.
  var show_grid: bool

  ## If `true`, buttons that allow to configure grid and snapping options are visible.
  var show_grid_buttons: bool

  ## If `true`, the menu toolbar is visible.
  var show_menu: bool

  ## If `true`, the button to toggle the minimap is visible.
  var show_minimap_button: bool

  ## If `true`, buttons that allow to change and reset the zoom level are visible.
  var show_zoom_buttons: bool

  ## If `true`, the label with the current zoom level is visible. The zoom level is displayed in percents.
  var show_zoom_label: bool

  ## The snapping distance in pixels, also determines the grid line distance.
  var snapping_distance: int

  ## If `true`, enables snapping.
  var snapping_enabled: bool

  ## `Dictionary` of human-readable port type names.
  var type_names: Dictionary

  ## The current zoom value.
  var zoom: float

  ## The upper zoom limit.
  var zoom_max: float

  ## The lower zoom limit.
  var zoom_min: float

  ## The step of each zoom level.
  var zoom_step: float

  ## `kbd`Mouse Wheel[/kbd] will zoom, `kbd`Ctrl + Mouse Wheel[/kbd] will move the view.
  const SCROLL_ZOOMS = 0

  ## `kbd`Mouse Wheel[/kbd] will move the view, `kbd`Ctrl + Mouse Wheel[/kbd] will zoom.
  const SCROLL_PANS = 1

  ## Draw the grid using solid lines.
  const GRID_PATTERN_LINES = 0

  ## Draw the grid using dots.
  const GRID_PATTERN_DOTS = 1
