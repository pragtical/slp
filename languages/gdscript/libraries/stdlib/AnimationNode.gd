## Base class for `AnimationTree` nodes. Not related to scene nodes.
class AnimationNode extends Resource:

  ## When inheriting from `AnimationRootNode`, implement this virtual method to override the text caption for this animation node.
  func _get_caption() -> String: pass

  ## When inheriting from `AnimationRootNode`, implement this virtual method to return a child animation node by its `name`.
  func _get_child_by_name(name: StringName) -> AnimationNode: pass

  ## When inheriting from `AnimationRootNode`, implement this virtual method to return all child animation nodes in order as a `name: node` dictionary.
  func _get_child_nodes() -> Dictionary: pass

  ## When inheriting from `AnimationRootNode`, implement this virtual method to return the default value of a `parameter`. Parameters are custom local memory used for your animation nodes, given a resource can be reused in multiple trees.
  func _get_parameter_default_value(parameter: StringName) -> Variant: pass

  ## When inheriting from `AnimationRootNode`, implement this virtual method to return a list of the properties on this animation node. Parameters are custom local memory used for your animation nodes, given a resource can be reused in multiple trees. Format is similar to `Object.get_property_list`.
  func _get_parameter_list() -> Array: pass

  ## When inheriting from `AnimationRootNode`, implement this virtual method to return whether the blend tree editor should display filter editing on this animation node.
  func _has_filter() -> bool: pass

  ## When inheriting from `AnimationRootNode`, implement this virtual method to return whether the `parameter` is read-only. Parameters are custom local memory used for your animation nodes, given a resource can be reused in multiple trees.
  func _is_parameter_read_only(parameter: StringName) -> bool: pass

  ## When inheriting from `AnimationRootNode`, implement this virtual method to run some code when this animation node is processed. The `time` parameter is a relative delta, unless `seek` is `true`, in which case it is absolute.
  func _process(time: float, seek: bool, is_external_seeking: bool, test_only: bool) -> float: pass

  ## Adds an input to the animation node. This is only useful for animation nodes created for use in an `AnimationNodeBlendTree`. If the addition fails, returns `false`.
  func add_input(name: String) -> bool: pass

  ## Blends an animation by `blend` amount (name must be valid in the linked `AnimationPlayer`). A `time` and `delta` may be passed, as well as whether `seeked` happened.
  func blend_animation(animation: StringName, time: float, delta: float, seeked: bool, is_external_seeking: bool, blend: float, looped_flag: int = 0) -> void: pass

  ## Blends an input. This is only useful for animation nodes created for an `AnimationNodeBlendTree`. The `time` parameter is a relative delta, unless `seek` is `true`, in which case it is absolute. A filter mode may be optionally passed.
  func blend_input(input_index: int, time: float, seek: bool, is_external_seeking: bool, blend: float, filter: int = 0, sync: bool = true, test_only: bool = false) -> float: pass

  ## Blend another animation node (in case this animation node contains child animation nodes). This function is only useful if you inherit from `AnimationRootNode` instead, otherwise editors will not display your animation node for addition.
  func blend_node(name: StringName, node: AnimationNode, time: float, seek: bool, is_external_seeking: bool, blend: float, filter: int = 0, sync: bool = true, test_only: bool = false) -> float: pass

  ## Returns the input index which corresponds to `name`. If not found, returns `-1`.
  func find_input(name: String) -> int: pass

  ## Amount of inputs in this animation node, only useful for animation nodes that go into `AnimationNodeBlendTree`.
  func get_input_count() -> int: pass

  ## Gets the name of an input by index.
  func get_input_name(input: int) -> String: pass

  ## Gets the value of a parameter. Parameters are custom local memory used for your animation nodes, given a resource can be reused in multiple trees.
  func get_parameter(name: StringName) -> Variant: pass

  ## Returns the object id of the `AnimationTree` that owns this node.
  func get_processing_animation_tree_instance_id() -> int: pass

  ## Returns `true` if the given path is filtered.
  func is_path_filtered(path: NodePath) -> bool: pass

  ## Returns `true` if this animation node is being processed in test-only mode.
  func is_process_testing() -> bool: pass

  ## Removes an input, call this only when inactive.
  func remove_input(index: int) -> void: pass

  ## Adds or removes a path for the filter.
  func set_filter_path(path: NodePath, enable: bool) -> void: pass

  ## Sets the name of the input at the given `input` index. If the setting fails, returns `false`.
  func set_input_name(input: int, name: String) -> bool: pass

  ## Sets a custom parameter. These are used as local memory, because resources can be reused across the tree or scenes.
  func set_parameter(name: StringName, value: Variant) -> void: pass

  ## Emitted by nodes that inherit from this class and that have an internal tree when one of their animation nodes removes. The animation nodes that emit this signal are `AnimationNodeBlendSpace1D`, `AnimationNodeBlendSpace2D`, `AnimationNodeStateMachine`, and `AnimationNodeBlendTree`.
  signal animation_node_removed(object_id: int, node_name: String)

  ## Emitted by nodes that inherit from this class and that have an internal tree when one of their animation node names changes. The animation nodes that emit this signal are `AnimationNodeBlendSpace1D`, `AnimationNodeBlendSpace2D`, `AnimationNodeStateMachine`, and `AnimationNodeBlendTree`.
  signal animation_node_renamed(object_id: int, old_name: String, new_name: String)

  ## Emitted by `AnimationNodeAnimation` when its `AnimationNodeAnimation.animation` resource is changed, or by `AnimationNodeBlendTree` when its connections change.
  signal node_updated(object_id: int)

  ## Emitted by nodes that inherit from this class and that have an internal tree when one of their animation nodes changes. The animation nodes that emit this signal are `AnimationNodeBlendSpace1D`, `AnimationNodeBlendSpace2D`, `AnimationNodeStateMachine`, `AnimationNodeBlendTree` and `AnimationNodeTransition`.
  signal tree_changed()

  ## If `true`, filtering is enabled.
  var filter_enabled: bool

  ## Do not use filtering.
  const FILTER_IGNORE = 0

  ## Paths matching the filter will be allowed to pass.
  const FILTER_PASS = 1

  ## Paths matching the filter will be discarded.
  const FILTER_STOP = 2

  ## Paths matching the filter will be blended (by the blend value).
  const FILTER_BLEND = 3
