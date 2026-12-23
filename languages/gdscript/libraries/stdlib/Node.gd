## Base class for all scene objects.
class Node extends Object:

  ## Called when the node enters the `SceneTree` (e.g. upon instantiating, scene changing, or after calling `add_child` in a script). If the node has children, its `_enter_tree` callback will be called first, and then that of the children.
  func _enter_tree() -> void: pass

  ## Called when the node is about to leave the `SceneTree` (e.g. upon freeing, scene changing, or after calling `remove_child` in a script). If the node has children, its `_exit_tree` callback will be called last, after all its children have left the tree.
  func _exit_tree() -> void: pass

  ## The elements in the array returned from this method are displayed as warnings in the Scene dock if the script that overrides it is a `tool` script, and accessibility warnings are enabled in the editor settings.
  func _get_accessibility_configuration_warnings() -> PackedStringArray: pass

  ## The elements in the array returned from this method are displayed as warnings in the Scene dock if the script that overrides it is a `tool` script.
  func _get_configuration_warnings() -> PackedStringArray: pass

  ## Called during accessibility information updates to determine the currently focused sub-element, should return a sub-element RID or the value returned by `get_accessibility_element`.
  func _get_focused_accessibility_element() -> RID: pass

  ## Called when there is an input event. The input event propagates up through the node tree until a node consumes it.
  func _input(event: InputEvent) -> void: pass

  ## Called once on each physics tick, and allows Nodes to synchronize their logic with physics ticks. `delta` is the logical time between physics ticks in seconds and is equal to `Engine.time_scale` / `Engine.physics_ticks_per_second`.
  func _physics_process(delta: float) -> void: pass

  ## Called on each idle frame, prior to rendering, and after physics ticks have been processed. `delta` is the time between frames in seconds.
  func _process(delta: float) -> void: pass

  ## Called when the node is "ready", i.e. when both the node and its children have entered the scene tree. If the node has children, their `_ready` callbacks get triggered first, and the parent node will receive the ready notification afterwards.
  func _ready() -> void: pass

  ## Called when an `InputEventKey`, `InputEventShortcut`, or `InputEventJoypadButton` hasn't been consumed by `_input` or any GUI `Control` item. It is called before `_unhandled_key_input` and `_unhandled_input`. The input event propagates up through the node tree until a node consumes it.
  func _shortcut_input(event: InputEvent) -> void: pass

  ## Called when an `InputEvent` hasn't been consumed by `_input` or any GUI `Control` item. It is called after `_shortcut_input` and after `_unhandled_key_input`. The input event propagates up through the node tree until a node consumes it.
  func _unhandled_input(event: InputEvent) -> void: pass

  ## Called when an `InputEventKey` hasn't been consumed by `_input` or any GUI `Control` item. It is called after `_shortcut_input` but before `_unhandled_input`. The input event propagates up through the node tree until a node consumes it.
  func _unhandled_key_input(event: InputEvent) -> void: pass

  ## Adds a child `node`. Nodes can have any number of children, but every child must have a unique name. Child nodes are automatically deleted when the parent node is deleted, so an entire scene can be removed by deleting its topmost node.
  func add_child(node: Node, force_readable_name: bool = false, internal: int = 0) -> void: pass

  ## Adds a `sibling` node to this node's parent, and moves the added sibling right below this node.
  func add_sibling(sibling: Node, force_readable_name: bool = false) -> void: pass

  ## Adds the node to the `group`. Groups can be helpful to organize a subset of nodes, for example `"enemies"` or `"collectables"`. See notes in the description, and the group methods in `SceneTree`.
  func add_to_group(group: StringName, persistent: bool = false) -> void: pass

  ## Translates a `message`, using the translation catalogs configured in the Project Settings. Further `context` can be specified to help with the translation. Note that most `Control` nodes automatically translate their strings, so this method is mostly useful for formatted strings or custom drawn text.
  func atr(message: String, context: StringName = "") -> String: pass

  ## Translates a `message` or `plural_message`, using the translation catalogs configured in the Project Settings. Further `context` can be specified to help with the translation.
  func atr_n(message: String, plural_message: StringName, n: int, context: StringName = "") -> String: pass

  ## This function is similar to `Object.call_deferred` except that the call will take place when the node thread group is processed. If the node thread group processes in sub-threads, then the call will be done on that thread, right before `NOTIFICATION_PROCESS` or `NOTIFICATION_PHYSICS_PROCESS`, the `_process` or `_physics_process` or their internal versions are called.
  func call_deferred_thread_group(method: StringName, ...) -> Variant: pass

  ## This function ensures that the calling of this function will succeed, no matter whether it's being done from a thread or not. If called from a thread that is not allowed to call the function, the call will become deferred. Otherwise, the call will go through directly.
  func call_thread_safe(method: StringName, ...) -> Variant: pass

  ## Returns `true` if this node can automatically translate messages depending on the current locale. See `auto_translate_mode`, `atr`, and `atr_n`.
  func can_auto_translate() -> bool: pass

  ## Returns `true` if the node can receive processing notifications and input callbacks (`NOTIFICATION_PROCESS`, `_input`, etc.) from the `SceneTree` and `Viewport`. The returned value depends on `process_mode`:
  func can_process() -> bool: pass

  ## Creates a new `Tween` and binds it to this node.
  func create_tween() -> Tween: pass

  ## Duplicates the node, returning a new node with all of its properties, signals, groups, and children copied from the original, recursively. The behavior can be tweaked through the `flags` (see `DuplicateFlags`). Internal nodes are not duplicated.
  func duplicate(flags: int = 15) -> Node: pass

  ## Finds the first descendant of this node whose `name` matches `pattern`, returning `null` if no match is found. The matching is done against node names, not their paths, through `String.match`. As such, it is case-sensitive, `"*"` matches zero or more characters, and `"?"` matches any single character.
  func find_child(pattern: String, recursive: bool = true, owned: bool = true) -> Node: pass

  ## Finds all descendants of this node whose names match `pattern`, returning an empty `Array` if no match is found. The matching is done against node names, not their paths, through `String.match`. As such, it is case-sensitive, `"*"` matches zero or more characters, and `"?"` matches any single character.
  func find_children(pattern: String, type: String = "", recursive: bool = true, owned: bool = true) -> Node[]: pass

  ## Finds the first ancestor of this node whose `name` matches `pattern`, returning `null` if no match is found. The matching is done through `String.match`. As such, it is case-sensitive, `"*"` matches zero or more characters, and `"?"` matches any single character. See also `find_child` and `find_children`.
  func find_parent(pattern: String) -> Node: pass

  ## Returns main accessibility element RID.
  func get_accessibility_element() -> RID: pass

  ## Fetches a child node by its index. Each child node has an index relative to its siblings (see `get_index`). The first child is at index 0. Negative values can also be used to start from the end of the list. This method can be used in combination with `get_child_count` to iterate over this node's children. If no child exists at the given index, this method returns `null` and an error is generated.
  func get_child(idx: int, include_internal: bool = false) -> Node: pass

  ## Returns the number of children of this node.
  func get_child_count(include_internal: bool = false) -> int: pass

  ## Returns all children of this node inside an `Array`.
  func get_children(include_internal: bool = false) -> Node[]: pass

  ## Returns an `Array` of group names that the node has been added to.
  func get_groups() -> StringName[]: pass

  ## Returns this node's order among its siblings. The first node's index is `0`. See also `get_child`.
  func get_index(include_internal: bool = false) -> int: pass

  ## Returns the `Window` that contains this node, or the last exclusive child in a chain of windows starting with the one that contains this node.
  func get_last_exclusive_window() -> Window: pass

  ## Returns the peer ID of the multiplayer authority for this node. See `set_multiplayer_authority`.
  func get_multiplayer_authority() -> int: pass

  ## Fetches a node. The `NodePath` can either be a relative path (from this node), or an absolute path (from the `SceneTree.root`) to a node. If `path` does not point to a valid node, generates an error and returns `null`. Attempts to access methods on the return value will result in an "Attempt to call <method> on a null instance." error.
  func get_node(path: NodePath) -> Node: pass

  ## Fetches a node and its most nested resource as specified by the `NodePath`'s subname. Returns an `Array` of size `3` where:
  func get_node_and_resource(path: NodePath) -> Array: pass

  ## Fetches a node by `NodePath`. Similar to `get_node`, but does not generate an error if `path` does not point to a valid node.
  func get_node_or_null(path: NodePath) -> Node: pass

  ## Returns a `Dictionary` mapping method names to their RPC configuration defined for this node using `rpc_config`.
  func get_node_rpc_config() -> Variant: pass

  ## Returns object IDs of all orphan nodes (nodes outside the `SceneTree`). Used for debugging.
  static func get_orphan_node_ids() -> int[]: pass

  ## Returns this node's parent node, or `null` if the node doesn't have a parent.
  func get_parent() -> Node: pass

  ## Returns the node's absolute path, relative to the `SceneTree.root`. If the node is not inside the scene tree, this method fails and returns an empty `NodePath`.
  func get_path() -> NodePath: pass

  ## Returns the relative `NodePath` from this node to the specified `node`. Both nodes must be in the same `SceneTree` or scene hierarchy, otherwise this method fails and returns an empty `NodePath`.
  func get_path_to(node: Node, use_unique_path: bool = false) -> NodePath: pass

  ## Returns the time elapsed (in seconds) since the last physics callback. This value is identical to `_physics_process`'s `delta` parameter, and is often consistent at run-time, unless `Engine.physics_ticks_per_second` is changed. See also `NOTIFICATION_PHYSICS_PROCESS`.
  func get_physics_process_delta_time() -> float: pass

  ## Returns the time elapsed (in seconds) since the last process callback. This value is identical to `_process`'s `delta` parameter, and may vary from frame to frame. See also `NOTIFICATION_PROCESS`.
  func get_process_delta_time() -> float: pass

  ## Returns `true` if this node is an instance load placeholder. See `InstancePlaceholder` and `set_scene_instance_load_placeholder`.
  func get_scene_instance_load_placeholder() -> bool: pass

  ## Returns the `SceneTree` that contains this node. If this node is not inside the tree, generates an error and returns `null`. See also `is_inside_tree`.
  func get_tree() -> SceneTree: pass

  ## Returns the tree as a `String`. Used mainly for debugging purposes. This version displays the path relative to the current node, and is good for copy/pasting into the `get_node` function. It also can be used in game UI/UX.
  func get_tree_string() -> String: pass

  ## Similar to `get_tree_string`, this returns the tree as a `String`. This version displays a more graphical representation similar to what is displayed in the Scene Dock. It is useful for inspecting larger trees.
  func get_tree_string_pretty() -> String: pass

  ## Returns the node's closest `Viewport` ancestor, if the node is inside the tree. Otherwise, returns `null`.
  func get_viewport() -> Viewport: pass

  ## Returns the `Window` that contains this node. If the node is in the main window, this is equivalent to getting the root node (`get_tree().get_root()`).
  func get_window() -> Window: pass

  ## Returns `true` if the `path` points to a valid node. See also `get_node`.
  func has_node(path: NodePath) -> bool: pass

  ## Returns `true` if `path` points to a valid node and its subnames point to a valid `Resource`, e.g. `Area2D/CollisionShape2D:shape`. Properties that are not `Resource` types (such as nodes or other `Variant` types) are not considered. See also `get_node_and_resource`.
  func has_node_and_resource(path: NodePath) -> bool: pass

  ## Returns `true` if the given `node` is a direct or indirect child of this node.
  func is_ancestor_of(node: Node) -> bool: pass

  ## Returns `true` if the node is folded (collapsed) in the Scene dock. This method is intended to be used in editor plugins and tools. See also `set_display_folded`.
  func is_displayed_folded() -> bool: pass

  ## Returns `true` if `node` has editable children enabled relative to this node. This method is intended to be used in editor plugins and tools. See also `set_editable_instance`.
  func is_editable_instance(node: Node) -> bool: pass

  ## Returns `true` if the given `node` occurs later in the scene hierarchy than this node. A node occurring later is usually processed last.
  func is_greater_than(node: Node) -> bool: pass

  ## Returns `true` if this node has been added to the given `group`. See `add_to_group` and `remove_from_group`. See also notes in the description, and the `SceneTree`'s group methods.
  func is_in_group(group: StringName) -> bool: pass

  ## Returns `true` if this node is currently inside a `SceneTree`. See also `get_tree`.
  func is_inside_tree() -> bool: pass

  ## Returns `true` if the local system is the multiplayer authority of this node.
  func is_multiplayer_authority() -> bool: pass

  ## Returns `true` if the node is ready, i.e. it's inside scene tree and all its children are initialized.
  func is_node_ready() -> bool: pass

  ## Returns `true` if the node is part of the scene currently opened in the editor.
  func is_part_of_edited_scene() -> bool: pass

  ## Returns `true` if physics interpolation is enabled for this node (see `physics_interpolation_mode`).
  func is_physics_interpolated() -> bool: pass

  ## Returns `true` if physics interpolation is enabled (see `physics_interpolation_mode`) and enabled in the `SceneTree`.
  func is_physics_interpolated_and_enabled() -> bool: pass

  ## Returns `true` if physics processing is enabled (see `set_physics_process`).
  func is_physics_processing() -> bool: pass

  ## Returns `true` if internal physics processing is enabled (see `set_physics_process_internal`).
  func is_physics_processing_internal() -> bool: pass

  ## Returns `true` if processing is enabled (see `set_process`).
  func is_processing() -> bool: pass

  ## Returns `true` if the node is processing input (see `set_process_input`).
  func is_processing_input() -> bool: pass

  ## Returns `true` if internal processing is enabled (see `set_process_internal`).
  func is_processing_internal() -> bool: pass

  ## Returns `true` if the node is processing shortcuts (see `set_process_shortcut_input`).
  func is_processing_shortcut_input() -> bool: pass

  ## Returns `true` if the node is processing unhandled input (see `set_process_unhandled_input`).
  func is_processing_unhandled_input() -> bool: pass

  ## Returns `true` if the node is processing unhandled key input (see `set_process_unhandled_key_input`).
  func is_processing_unhandled_key_input() -> bool: pass

  ## Moves `child_node` to the given index. A node's index is the order among its siblings. If `to_index` is negative, the index is counted from the end of the list. See also `get_child` and `get_index`.
  func move_child(child_node: Node, to_index: int) -> void: pass

  ## Similar to `call_deferred_thread_group`, but for notifications.
  func notify_deferred_thread_group(what: int) -> void: pass

  ## Similar to `call_thread_safe`, but for notifications.
  func notify_thread_safe(what: int) -> void: pass

  ## Prints all orphan nodes (nodes outside the `SceneTree`). Useful for debugging.
  static func print_orphan_nodes() -> void: pass

  ## Prints the node and its children to the console, recursively. The node does not have to be inside the tree. This method outputs `NodePath`s relative to this node, and is good for copy/pasting into `get_node`. See also `print_tree_pretty`.
  func print_tree() -> void: pass

  ## Prints the node and its children to the console, recursively. The node does not have to be inside the tree. Similar to `print_tree`, but the graphical representation looks like what is displayed in the editor's Scene dock. It is useful for inspecting larger trees.
  func print_tree_pretty() -> void: pass

  ## Calls the given `method` name, passing `args` as arguments, on this node and all of its children, recursively.
  func propagate_call(method: StringName, args: Array = [], parent_first: bool = false) -> void: pass

  ## Calls `Object.notification` with `what` on this node and all of its children, recursively.
  func propagate_notification(what: int) -> void: pass

  ## Queues an accessibility information update for this node.
  func queue_accessibility_update() -> void: pass

  ## Queues this node to be deleted at the end of the current frame. When deleted, all of its children are deleted as well, and all references to the node and its children become invalid.
  func queue_free() -> void: pass

  ## Removes a child `node`. The `node`, along with its children, are not deleted. To delete a node, see `queue_free`.
  func remove_child(node: Node) -> void: pass

  ## Removes the node from the given `group`. Does nothing if the node is not in the `group`. See also notes in the description, and the `SceneTree`'s group methods.
  func remove_from_group(group: StringName) -> void: pass

  ## Changes the parent of this `Node` to the `new_parent`. The node needs to already have a parent. The node's `owner` is preserved if its owner is still reachable from the new location (i.e., the node is still a descendant of the new parent after the operation).
  func reparent(new_parent: Node, keep_global_transform: bool = true) -> void: pass

  ## Replaces this node by the given `node`. All children of this node are moved to `node`.
  func replace_by(node: Node, keep_groups: bool = false) -> void: pass

  ## Requests `_ready` to be called again the next time the node enters the tree. Does not immediately call `_ready`.
  func request_ready() -> void: pass

  ## When physics interpolation is active, moving a node to a radically different transform (such as placement within a level) can result in a visible glitch as the object is rendered moving from the old to new position over the physics tick.
  func reset_physics_interpolation() -> void: pass

  ## Sends a remote procedure call request for the given `method` to peers on the network (and locally), sending additional arguments to the method called by the RPC. The call request will only be received by nodes with the same `NodePath`, including the exact same `name`. Behavior depends on the RPC configuration for the given `method` (see `rpc_config` and [annotation @GDScript.@rpc]). By default, methods are not exposed to RPCs.
  func rpc(method: StringName, ...) -> int: pass

  ## Changes the RPC configuration for the given `method`. `config` should either be `null` to disable the feature (as by default), or a `Dictionary` containing the following entries:
  func rpc_config(method: StringName, config: Variant) -> void: pass

  ## Sends a `rpc` to a specific peer identified by `peer_id` (see `MultiplayerPeer.set_target_peer`).
  func rpc_id(peer_id: int, method: StringName, ...) -> int: pass

  ## Similar to `call_deferred_thread_group`, but for setting properties.
  func set_deferred_thread_group(property: StringName, value: Variant) -> void: pass

  ## If set to `true`, the node appears folded in the Scene dock. As a result, all of its children are hidden. This method is intended to be used in editor plugins and tools, but it also works in release builds. See also `is_displayed_folded`.
  func set_display_folded(fold: bool) -> void: pass

  ## Set to `true` to allow all nodes owned by `node` to be available, and editable, in the Scene dock, even if their `owner` is not the scene root. This method is intended to be used in editor plugins and tools, but it also works in release builds. See also `is_editable_instance`.
  func set_editable_instance(node: Node, is_editable: bool) -> void: pass

  ## Sets the node's multiplayer authority to the peer with the given peer `id`. The multiplayer authority is the peer that has authority over the node on the network. Defaults to peer ID 1 (the server). Useful in conjunction with `rpc_config` and the `MultiplayerAPI`.
  func set_multiplayer_authority(id: int, recursive: bool = true) -> void: pass

  ## If set to `true`, enables physics (fixed framerate) processing. When a node is being processed, it will receive a `NOTIFICATION_PHYSICS_PROCESS` at a fixed (usually 60 FPS, see `Engine.physics_ticks_per_second` to change) interval (and the `_physics_process` callback will be called if it exists).
  func set_physics_process(enable: bool) -> void: pass

  ## If set to `true`, enables internal physics for this node. Internal physics processing happens in isolation from the normal `_physics_process` calls and is used by some nodes internally to guarantee proper functioning even if the node is paused or physics processing is disabled for scripting (`set_physics_process`).
  func set_physics_process_internal(enable: bool) -> void: pass

  ## If set to `true`, enables processing. When a node is being processed, it will receive a `NOTIFICATION_PROCESS` on every drawn frame (and the `_process` callback will be called if it exists).
  func set_process(enable: bool) -> void: pass

  ## If set to `true`, enables input processing.
  func set_process_input(enable: bool) -> void: pass

  ## If set to `true`, enables internal processing for this node. Internal processing happens in isolation from the normal `_process` calls and is used by some nodes internally to guarantee proper functioning even if the node is paused or processing is disabled for scripting (`set_process`).
  func set_process_internal(enable: bool) -> void: pass

  ## If set to `true`, enables shortcut processing for this node.
  func set_process_shortcut_input(enable: bool) -> void: pass

  ## If set to `true`, enables unhandled input processing. It enables the node to receive all input that was not previously handled (usually by a `Control`).
  func set_process_unhandled_input(enable: bool) -> void: pass

  ## If set to `true`, enables unhandled key input processing.
  func set_process_unhandled_key_input(enable: bool) -> void: pass

  ## If set to `true`, the node becomes an `InstancePlaceholder` when packed and instantiated from a `PackedScene`. See also `get_scene_instance_load_placeholder`.
  func set_scene_instance_load_placeholder(load_placeholder: bool) -> void: pass

  ## Similar to `call_thread_safe`, but for setting properties.
  func set_thread_safe(property: StringName, value: Variant) -> void: pass

  ## Makes this node inherit the translation domain from its parent node. If this node has no parent, the main translation domain will be used.
  func set_translation_domain_inherited() -> void: pass

  ## Refreshes the warnings displayed for this node in the Scene dock. Use `_get_configuration_warnings` to customize the warning messages to display.
  func update_configuration_warnings() -> void: pass

  ## Emitted when the child `node` enters the `SceneTree`, usually because this node entered the tree (see `tree_entered`), or `add_child` has been called.
  signal child_entered_tree(node: Node)

  ## Emitted when the child `node` is about to exit the `SceneTree`, usually because this node is exiting the tree (see `tree_exiting`), or because the child `node` is being removed or freed.
  signal child_exiting_tree(node: Node)

  ## Emitted when the list of children is changed. This happens when child nodes are added, moved or removed.
  signal child_order_changed()

  ## Emitted when the node's editor description field changed.
  signal editor_description_changed(node: Node)

  ## Emitted when an attribute of the node that is relevant to the editor is changed. Only emitted in the editor.
  signal editor_state_changed()

  ## Emitted when the node is considered ready, after `_ready` is called.
  signal ready()

  ## Emitted when the node's `name` is changed, if the node is inside the tree.
  signal renamed()

  ## Emitted when this node is being replaced by the `node`, see `replace_by`.
  signal replacing_by(node: Node)

  ## Emitted when the node enters the tree.
  signal tree_entered()

  ## Emitted after the node exits the tree and is no longer active.
  signal tree_exited()

  ## Emitted when the node is just about to exit the tree. The node is still valid. As such, this is the right place for de-initialization (or a "destructor", if you will).
  signal tree_exiting()

  ## Defines if any text should automatically change to its translated version depending on the current locale (for nodes such as `Label`, `RichTextLabel`, `Window`, etc.). Also decides if the node's strings should be parsed for translation template generation.
  var auto_translate_mode: int

  ## An optional description to the node. It will be displayed as a tooltip when hovering over the node in the editor's Scene dock.
  var editor_description: String

  ## The `MultiplayerAPI` instance associated with this node. See `SceneTree.get_multiplayer`.
  var multiplayer: MultiplayerAPI

  ## The name of the node. This name must be unique among the siblings (other child nodes from the same parent). When set to an existing sibling's name, the node is automatically renamed.
  var name: StringName

  ## The owner of this node. The owner must be an ancestor of this node. When packing the owner node in a `PackedScene`, all the nodes it owns are also saved with it. See also `unique_name_in_owner`.
  var owner: Node

  ## The physics interpolation mode to use for this node. Only effective if [member ProjectSettings.physics/common/physics_interpolation] or `SceneTree.physics_interpolation` is `true`.
  var physics_interpolation_mode: int

  ## The node's processing behavior. To check if the node can process in its current mode, use `can_process`.
  var process_mode: int

  ## Similar to `process_priority` but for `NOTIFICATION_PHYSICS_PROCESS`, `_physics_process`, or `NOTIFICATION_INTERNAL_PHYSICS_PROCESS`.
  var process_physics_priority: int

  ## The node's execution order of the process callbacks (`_process`, `NOTIFICATION_PROCESS`, and `NOTIFICATION_INTERNAL_PROCESS`). Nodes whose priority value is lower call their process callbacks first, regardless of tree order.
  var process_priority: int

  ## Set the process thread group for this node (basically, whether it receives `NOTIFICATION_PROCESS`, `NOTIFICATION_PHYSICS_PROCESS`, `_process` or `_physics_process` (and the internal versions) on the main thread or in a sub-thread.
  var process_thread_group: int

  ## Change the process thread group order. Groups with a lesser order will process before groups with a greater order. This is useful when a large amount of nodes process in sub thread and, afterwards, another group wants to collect their result in the main thread, as an example.
  var process_thread_group_order: int

  ## Set whether the current thread group will process messages (calls to `call_deferred_thread_group` on threads), and whether it wants to receive them during regular process or physics process callbacks.
  var process_thread_messages: int

  ## The original scene's file path, if the node has been instantiated from a `PackedScene` file. Only scene root nodes contains this.
  var scene_file_path: String

  ## If `true`, the node can be accessed from any node sharing the same `owner` or from the `owner` itself, with special `%Name` syntax in `get_node`.
  var unique_name_in_owner: bool

  ## Notification received when the node enters a `SceneTree`. See `_enter_tree`.
  const NOTIFICATION_ENTER_TREE = 10

  ## Notification received when the node is about to exit a `SceneTree`. See `_exit_tree`.
  const NOTIFICATION_EXIT_TREE = 11
  ## Select notification moved in parent in `Node`. Compare against the named constant when interpreting the returned setting.
  const NOTIFICATION_MOVED_IN_PARENT = 12

  ## Notification received when the node is ready. See `_ready`.
  const NOTIFICATION_READY = 13

  ## Notification received when the node is paused. See `process_mode`.
  const NOTIFICATION_PAUSED = 14

  ## Notification received when the node is unpaused. See `process_mode`.
  const NOTIFICATION_UNPAUSED = 15

  ## Notification received from the tree every physics frame when `is_physics_processing` returns `true`. See `_physics_process`.
  const NOTIFICATION_PHYSICS_PROCESS = 16

  ## Notification received from the tree every rendered frame when `is_processing` returns `true`. See `_process`.
  const NOTIFICATION_PROCESS = 17

  ## Notification received when the node is set as a child of another node (see `add_child` and `add_sibling`).
  const NOTIFICATION_PARENTED = 18

  ## Notification received when the parent node calls `remove_child` on this node.
  const NOTIFICATION_UNPARENTED = 19

  ## Notification received only by the newly instantiated scene root node, when `PackedScene.instantiate` is completed.
  const NOTIFICATION_SCENE_INSTANTIATED = 20

  ## Notification received when a drag operation begins. All nodes receive this notification, not only the dragged one.
  const NOTIFICATION_DRAG_BEGIN = 21

  ## Notification received when a drag operation ends.
  const NOTIFICATION_DRAG_END = 22

  ## Notification received when the node's `name` or one of its ancestors' `name` is changed. This notification is not received when the node is removed from the `SceneTree`.
  const NOTIFICATION_PATH_RENAMED = 23

  ## Notification received when the list of children is changed. This happens when child nodes are added, moved or removed.
  const NOTIFICATION_CHILD_ORDER_CHANGED = 24

  ## Notification received from the tree every rendered frame when `is_processing_internal` returns `true`.
  const NOTIFICATION_INTERNAL_PROCESS = 25

  ## Notification received from the tree every physics frame when `is_physics_processing_internal` returns `true`.
  const NOTIFICATION_INTERNAL_PHYSICS_PROCESS = 26

  ## Notification received when the node enters the tree, just before `NOTIFICATION_READY` may be received. Unlike the latter, it is sent every time the node enters tree, not just once.
  const NOTIFICATION_POST_ENTER_TREE = 27

  ## Notification received when the node is disabled. See `PROCESS_MODE_DISABLED`.
  const NOTIFICATION_DISABLED = 28

  ## Notification received when the node is enabled again after being disabled. See `PROCESS_MODE_DISABLED`.
  const NOTIFICATION_ENABLED = 29

  ## Notification received when `reset_physics_interpolation` is called on the node or its ancestors.
  const NOTIFICATION_RESET_PHYSICS_INTERPOLATION = 2001

  ## Notification received right before the scene with the node is saved in the editor. This notification is only sent in the Godot editor and will not occur in exported projects.
  const NOTIFICATION_EDITOR_PRE_SAVE = 9001

  ## Notification received right after the scene with the node is saved in the editor. This notification is only sent in the Godot editor and will not occur in exported projects.
  const NOTIFICATION_EDITOR_POST_SAVE = 9002

  ## Notification received when the mouse enters the window.
  const NOTIFICATION_WM_MOUSE_ENTER = 1002

  ## Notification received when the mouse leaves the window.
  const NOTIFICATION_WM_MOUSE_EXIT = 1003

  ## Notification received from the OS when the node's `Window` ancestor is focused. This may be a change of focus between two windows of the same engine instance, or from the OS desktop or a third-party application to a window of the game (in which case `NOTIFICATION_APPLICATION_FOCUS_IN` is also received).
  const NOTIFICATION_WM_WINDOW_FOCUS_IN = 1004

  ## Notification received from the OS when the node's `Window` ancestor is defocused. This may be a change of focus between two windows of the same engine instance, or from a window of the game to the OS desktop or a third-party application (in which case `NOTIFICATION_APPLICATION_FOCUS_OUT` is also received).
  const NOTIFICATION_WM_WINDOW_FOCUS_OUT = 1005

  ## Notification received from the OS when a close request is sent (e.g. closing the window with a "Close" button or `kbd`Alt + F4[/kbd]).
  const NOTIFICATION_WM_CLOSE_REQUEST = 1006

  ## Notification received from the OS when a go back request is sent (e.g. pressing the "Back" button on Android).
  const NOTIFICATION_WM_GO_BACK_REQUEST = 1007

  ## Notification received when the window is resized.
  const NOTIFICATION_WM_SIZE_CHANGED = 1008

  ## Notification received from the OS when the screen's dots per inch (DPI) scale is changed. Only implemented on macOS.
  const NOTIFICATION_WM_DPI_CHANGE = 1009

  ## Notification received when the mouse cursor enters the `Viewport`'s visible area, that is not occluded behind other `Control`s or `Window`s, provided its `Viewport.gui_disable_input` is `false` and regardless if it's currently focused or not.
  const NOTIFICATION_VP_MOUSE_ENTER = 1010

  ## Notification received when the mouse cursor leaves the `Viewport`'s visible area, that is not occluded behind other `Control`s or `Window`s, provided its `Viewport.gui_disable_input` is `false` and regardless if it's currently focused or not.
  const NOTIFICATION_VP_MOUSE_EXIT = 1011

  ## Notification received when the window is moved.
  const NOTIFICATION_WM_POSITION_CHANGED = 1012

  ## Notification received when the output max linear value returned by `Window.get_output_max_linear_value` has changed.
  const NOTIFICATION_WM_OUTPUT_MAX_LINEAR_VALUE_CHANGED = 1013

  ## Notification received from the OS when the application is exceeding its allocated memory.
  const NOTIFICATION_OS_MEMORY_WARNING = 2009

  ## Notification received when translations may have changed. Can be triggered by the user changing the locale, changing `auto_translate_mode` or when the node enters the scene tree. Can be used to respond to language changes, for example to change the UI strings on the fly. Useful when working with the built-in translation support, like `Object.tr`.
  const NOTIFICATION_TRANSLATION_CHANGED = 2010

  ## Notification received from the OS when a request for "About" information is sent.
  const NOTIFICATION_WM_ABOUT = 2011

  ## Notification received from Godot's crash handler when the engine is about to crash.
  const NOTIFICATION_CRASH = 2012

  ## Notification received from the OS when an update of the Input Method Engine occurs (e.g. change of IME cursor position or composition string).
  const NOTIFICATION_OS_IME_UPDATE = 2013

  ## Notification received from the OS when the application is resumed.
  const NOTIFICATION_APPLICATION_RESUMED = 2014

  ## Notification received from the OS when the application is paused.
  const NOTIFICATION_APPLICATION_PAUSED = 2015

  ## Notification received from the OS when the application is focused, i.e. when changing the focus from the OS desktop or a thirdparty application to any open window of the Godot instance.
  const NOTIFICATION_APPLICATION_FOCUS_IN = 2016

  ## Notification received from the OS when the application is defocused, i.e. when changing the focus from any open window of the Godot instance to the OS desktop or a thirdparty application.
  const NOTIFICATION_APPLICATION_FOCUS_OUT = 2017

  ## Notification received when the `TextServer` is changed.
  const NOTIFICATION_TEXT_SERVER_CHANGED = 2018

  ## Notification received when the application enters picture-in-picture mode.
  const NOTIFICATION_APPLICATION_PIP_MODE_ENTERED = 2019

  ## Notification received when the application exits picture-in-picture mode.
  const NOTIFICATION_APPLICATION_PIP_MODE_EXITED = 2020

  ## Notification received when an accessibility information update is required.
  const NOTIFICATION_ACCESSIBILITY_UPDATE = 3000

  ## Notification received when accessibility elements are invalidated. All node accessibility elements are automatically deleted after receiving this message, therefore all existing references to such elements should be discarded.
  const NOTIFICATION_ACCESSIBILITY_INVALIDATE = 3001

  ## Inherits `process_mode` from the node's parent. This is the default for any newly created node.
  const PROCESS_MODE_INHERIT = 0

  ## Processes when `SceneTree.paused` is `false`. This is the inverse of `PROCESS_MODE_WHEN_PAUSED`, and the default for the root node.
  const PROCESS_MODE_PAUSABLE = 1

  ## Processes only when `SceneTree.paused` is `true`. This is the inverse of `PROCESS_MODE_PAUSABLE`.
  const PROCESS_MODE_WHEN_PAUSED = 2

  ## Always processes. Keeps processing, ignoring `SceneTree.paused`. This is the inverse of `PROCESS_MODE_DISABLED`.
  const PROCESS_MODE_ALWAYS = 3

  ## Never processes. Completely disables processing, ignoring `SceneTree.paused`. This is the inverse of `PROCESS_MODE_ALWAYS`.
  const PROCESS_MODE_DISABLED = 4

  ## Process this node based on the thread group mode of the first parent (or grandparent) node that has a thread group mode that is not inherit. See `process_thread_group` for more information.
  const PROCESS_THREAD_GROUP_INHERIT = 0

  ## Process this node (and child nodes set to inherit) on the main thread. See `process_thread_group` for more information.
  const PROCESS_THREAD_GROUP_MAIN_THREAD = 1

  ## Process this node (and child nodes set to inherit) on a sub-thread. See `process_thread_group` for more information.
  const PROCESS_THREAD_GROUP_SUB_THREAD = 2

  ## Allows this node to process threaded messages created with `call_deferred_thread_group` right before `_process` is called.
  const FLAG_PROCESS_THREAD_MESSAGES = 1

  ## Allows this node to process threaded messages created with `call_deferred_thread_group` right before `_physics_process` is called.
  const FLAG_PROCESS_THREAD_MESSAGES_PHYSICS = 2

  ## Allows this node to process threaded messages created with `call_deferred_thread_group` right before either `_process` or `_physics_process` are called.
  const FLAG_PROCESS_THREAD_MESSAGES_ALL = 3

  ## Inherits `physics_interpolation_mode` from the node's parent. This is the default for any newly created node.
  const PHYSICS_INTERPOLATION_MODE_INHERIT = 0

  ## Enables physics interpolation for this node and for children set to `PHYSICS_INTERPOLATION_MODE_INHERIT`. This is the default for the root node.
  const PHYSICS_INTERPOLATION_MODE_ON = 1

  ## Disables physics interpolation for this node and for children set to `PHYSICS_INTERPOLATION_MODE_INHERIT`.
  const PHYSICS_INTERPOLATION_MODE_OFF = 2

  ## Duplicate the node's signal connections that are connected with the `Object.CONNECT_PERSIST` flag.
  const DUPLICATE_SIGNALS = 1

  ## Duplicate the node's groups.
  const DUPLICATE_GROUPS = 2

  ## Duplicate the node's script (also overriding the duplicated children's scripts, if combined with `DUPLICATE_USE_INSTANTIATION`).
  const DUPLICATE_SCRIPTS = 4

  ## Duplicate using `PackedScene.instantiate`. If the node comes from a scene saved on disk, reuses `PackedScene.instantiate` as the base for the duplicated node and its children.
  const DUPLICATE_USE_INSTANTIATION = 8

  ## Duplicate also non-serializable variables (i.e. without [constant @GlobalScope.PROPERTY_USAGE_STORAGE]).
  const DUPLICATE_INTERNAL_STATE = 16

  ## Duplicate using default flags. This constant is useful to add or remove a single flag.
  const DUPLICATE_DEFAULT = 15

  ## The node will not be internal.
  const INTERNAL_MODE_DISABLED = 0

  ## The node will be placed at the beginning of the parent's children, before any non-internal sibling.
  const INTERNAL_MODE_FRONT = 1

  ## The node will be placed at the end of the parent's children, after any non-internal sibling.
  const INTERNAL_MODE_BACK = 2

  ## Inherits `auto_translate_mode` from the node's parent. This is the default for any newly created node.
  const AUTO_TRANSLATE_MODE_INHERIT = 0

  ## Always automatically translate. This is the inverse of `AUTO_TRANSLATE_MODE_DISABLED`, and the default for the root node.
  const AUTO_TRANSLATE_MODE_ALWAYS = 1

  ## Never automatically translate. This is the inverse of `AUTO_TRANSLATE_MODE_ALWAYS`.
  const AUTO_TRANSLATE_MODE_DISABLED = 2
