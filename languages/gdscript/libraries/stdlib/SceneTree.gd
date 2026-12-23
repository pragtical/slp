## Manages the game loop via a hierarchy of nodes.
class SceneTree extends MainLoop:

  ## Calls `method` on each node inside this tree added to the given `group`. You can pass arguments to `method` by specifying them at the end of this method call. Nodes that cannot call `method` (either because the method doesn't exist or the arguments do not match) are ignored. See also `set_group` and `notify_group`.
  func call_group(group: StringName, method: StringName, ...) -> void: pass

  ## Calls the given `method` on each node inside this tree added to the given `group`. Use `flags` to customize this method's behavior (see `GroupCallFlags`). Additional arguments for `method` can be passed at the end of this method. Nodes that cannot call `method` (either because the method doesn't exist or the arguments do not match) are ignored.
  func call_group_flags(flags: int, group: StringName, method: StringName, ...) -> void: pass

  ## Changes the running scene to the one at the given `path`, after loading it into a `PackedScene` and creating a new instance.
  func change_scene_to_file(path: String) -> int: pass

  ## Changes the running scene to the provided `Node`. Useful when you want to set up the new scene before changing.
  func change_scene_to_node(node: Node) -> int: pass

  ## Changes the running scene to a new instance of the given `PackedScene` (which must be valid).
  func change_scene_to_packed(packed_scene: PackedScene) -> int: pass

  ## Returns a new `SceneTreeTimer`. After `time_sec` in seconds have passed, the timer will emit `SceneTreeTimer.timeout` and will be automatically freed.
  func create_timer(time_sec: float, process_always: bool = true, process_in_physics: bool = false, ignore_time_scale: bool = false) -> SceneTreeTimer: pass

  ## Creates and returns a new `Tween` processed in this tree. The Tween will start automatically on the next process frame or physics frame (depending on its `Tween.TweenProcessMode`).
  func create_tween() -> Tween: pass

  ## Returns the first `Node` found inside the tree, that has been added to the given `group`, in scene hierarchy order. Returns `null` if no match is found. See also `get_nodes_in_group`.
  func get_first_node_in_group(group: StringName) -> Node: pass

  ## Returns how many physics process steps have been processed, since the application started. This is not a measurement of elapsed time. See also `physics_frame`. For the number of frames rendered, see `Engine.get_process_frames`.
  func get_frame() -> int: pass

  ## Searches for the `MultiplayerAPI` configured for the given path, if one does not exist it searches the parent paths until one is found. If the path is empty, or none is found, the default one is returned. See `set_multiplayer`.
  func get_multiplayer(for_path: NodePath = NodePath("")) -> MultiplayerAPI: pass

  ## Returns the number of nodes inside this tree.
  func get_node_count() -> int: pass

  ## Returns the number of nodes assigned to the given group.
  func get_node_count_in_group(group: StringName) -> int: pass

  ## Returns an `Array` containing all nodes inside this tree, that have been added to the given `group`, in scene hierarchy order.
  func get_nodes_in_group(group: StringName) -> Node[]: pass

  ## Returns an `Array` of currently existing `Tween`s in the tree, including paused tweens.
  func get_processed_tweens() -> Tween[]: pass

  ## Returns `true` if a node added to the given group `name` exists in the tree.
  func has_group(name: StringName) -> bool: pass

  ## Returns `true` if accessibility features are enabled, and accessibility information updates are actively processed.
  func is_accessibility_enabled() -> bool: pass

  ## Returns `true` if accessibility features are supported by the OS and enabled in project settings.
  func is_accessibility_supported() -> bool: pass

  ## Calls `Object.notification` with the given `notification` to all nodes inside this tree added to the `group`. See also [url=$DOCS_URL/tutorials/best_practices/godot_notifications.html]Godot notifications[/url] and `call_group` and `set_group`.
  func notify_group(group: StringName, notification: int) -> void: pass

  ## Calls `Object.notification` with the given `notification` to all nodes inside this tree added to the `group`. Use `call_flags` to customize this method's behavior (see `GroupCallFlags`).
  func notify_group_flags(call_flags: int, group: StringName, notification: int) -> void: pass

  ## Queues the given `obj` to be deleted, calling its `Object.free` at the end of the current frame. This method is similar to `Node.queue_free`.
  func queue_delete(obj: Object) -> void: pass

  ## Quits the application at the end of the current iteration, with the given `exit_code`.
  func quit(exit_code: int = 0) -> void: pass

  ## Reloads the currently active scene, replacing `current_scene` with a new instance of its original `PackedScene`.
  func reload_current_scene() -> int: pass

  ## Sets the given `property` to `value` on all nodes inside this tree added to the given `group`. Nodes that do not have the `property` are ignored. See also `call_group` and `notify_group`.
  func set_group(group: StringName, property: String, value: Variant) -> void: pass

  ## Sets the given `property` to `value` on all nodes inside this tree added to the given `group`. Nodes that do not have the `property` are ignored. Use `call_flags` to customize this method's behavior (see `GroupCallFlags`).
  func set_group_flags(call_flags: int, group: StringName, property: String, value: Variant) -> void: pass

  ## Sets a custom `MultiplayerAPI` with the given `root_path` (controlling also the relative subpaths), or override the default one if `root_path` is empty.
  func set_multiplayer(multiplayer: MultiplayerAPI, root_path: NodePath = NodePath("")) -> void: pass

  ## If a current scene is loaded, calling this method will unload it.
  func unload_current_scene() -> void: pass

  ## Emitted when the `node` enters this tree.
  signal node_added(node: Node)

  ## Emitted when the `node`'s `Node.update_configuration_warnings` is called. Only emitted in the editor.
  signal node_configuration_warning_changed(node: Node)

  ## Emitted when the `node` exits this tree.
  signal node_removed(node: Node)

  ## Emitted when the `node`'s `Node.name` is changed.
  signal node_renamed(node: Node)

  ## Emitted immediately before `Node._physics_process` is called on every node in this tree.
  signal physics_frame()

  ## Emitted immediately before `Node._process` is called on every node in this tree.
  signal process_frame()

  ## Emitted after the new scene is added to scene tree and initialized. Can be used to reliably access `current_scene` when changing scenes.
  signal scene_changed()

  ## Emitted any time the tree's hierarchy changes (nodes being moved, renamed, etc.).
  signal tree_changed()

  ## Emitted when the `Node.process_mode` of any node inside the tree is changed. Only emitted in the editor, to update the visibility of disabled nodes.
  signal tree_process_mode_changed()

  ## If `true`, the application automatically accepts quitting requests.
  var auto_accept_quit: bool

  ## The root node of the currently loaded main scene, usually as a direct child of `root`. See also `change_scene_to_file`, `change_scene_to_packed`, and `reload_current_scene`.
  var current_scene: Node

  ## If `true`, collision shapes will be visible when running the game from the editor for debugging purposes.
  var debug_collisions_hint: bool

  ## If `true`, navigation polygons will be visible when running the game from the editor for debugging purposes.
  var debug_navigation_hint: bool

  ## If `true`, curves from `Path2D` and `Path3D` nodes will be visible when running the game from the editor for debugging purposes.
  var debug_paths_hint: bool

  ## The root of the scene currently being edited in the editor. This is usually a direct child of `root`.
  var edited_scene_root: Node

  ## If `true` (default value), enables automatic polling of the `MultiplayerAPI` for this SceneTree during `process_frame`.
  var multiplayer_poll: bool

  ## If `true`, the scene tree is considered paused. This causes the following behavior:
  var paused: bool

  ## If `true`, the renderer will interpolate the transforms of objects (both physics and non-physics) between the last two transforms, so that smooth motion is seen even when physics ticks do not coincide with rendered frames.
  var physics_interpolation: bool

  ## If `true`, the application quits automatically when navigating back (e.g. using the system "Back" button on Android).
  var quit_on_go_back: bool

  ## The tree's root `Window`. This is top-most `Node` of the scene tree, and is always present. An absolute `NodePath` always starts from this node. Children of the root node may include the loaded `current_scene`, as well as any [url=$DOCS_URL/tutorials/scripting/singletons_autoload.html]AutoLoad[/url] configured in the Project Settings.
  var root: Window

  ## Call nodes within a group with no special behavior (default).
  const GROUP_CALL_DEFAULT = 0

  ## Call nodes within a group in reverse tree hierarchy order (all nested children are called before their respective parent nodes).
  const GROUP_CALL_REVERSE = 1

  ## Call nodes within a group at the end of the current frame (can be either process or physics frame), similar to `Object.call_deferred`.
  const GROUP_CALL_DEFERRED = 2

  ## Call nodes within a group only once, even if the call is executed many times in the same frame. Must be combined with `GROUP_CALL_DEFERRED` to work.
  const GROUP_CALL_UNIQUE = 4
