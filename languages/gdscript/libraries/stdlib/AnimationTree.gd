## A node used for advanced animation transitions in an `AnimationPlayer`.
class AnimationTree extends AnimationMixer:

  ## Returns the process notification in which to update animations.
  func get_process_callback() -> int: pass

  ## Sets the process notification in which to update animations.
  func set_process_callback(mode: int) -> void: pass

  ## Emitted when the `anim_player` is changed.
  signal animation_player_changed()

  ## The path to the `Node` used to evaluate the `AnimationNode` `Expression` if one is not explicitly specified internally.
  var advance_expression_base_node: NodePath

  ## The path to the `AnimationPlayer` used for animating.
  var anim_player: NodePath

  ## Overrides `AnimationMixer.callback_mode_discrete` on `AnimationTree`. Defaults to `2`.
  var callback_mode_discrete: int

  ## Overrides `AnimationMixer.deterministic` on `AnimationTree`. Defaults to `true`.
  var deterministic: bool

  ## The root animation node of this `AnimationTree`. See `AnimationRootNode`.
  var tree_root: AnimationRootNode
  ## Select animation process physics in `AnimationProcessCallback`. Compare against the named constant when interpreting the returned setting.
  const ANIMATION_PROCESS_PHYSICS = 0
  ## Select animation process idle in `AnimationProcessCallback`. Compare against the named constant when interpreting the returned setting.
  const ANIMATION_PROCESS_IDLE = 1
  ## Select animation process manual in `AnimationProcessCallback`. Compare against the named constant when interpreting the returned setting.
  const ANIMATION_PROCESS_MANUAL = 2
