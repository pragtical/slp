## A container that can be expanded/collapsed.
class FoldableContainer extends Container:

  ## Adds a `Control` that will be placed next to the container's title, obscuring the clickable area. Prime usage is adding `Button` nodes, but it can be any `Control`.
  func add_title_bar_control(control: Control) -> void: pass

  ## Expands the container and emits `folding_changed`.
  func expand() -> void: pass

  ## Folds the container and emits `folding_changed`.
  func fold() -> void: pass

  ## Returns the title bar `Control` at the given `index`, or `null` if the index is out of bounds.
  func get_title_bar_control(index: int) -> Control: pass

  ## Returns the number of controls added to the title bar via `add_title_bar_control`.
  func get_title_bar_control_count() -> int: pass

  ## Removes a `Control` added with `add_title_bar_control`. The node is not freed automatically, you need to use `Node.queue_free`.
  func remove_title_bar_control(control: Control) -> void: pass

  ## Emitted when the container is folded/expanded.
  signal folding_changed(is_folded: bool)

  ## Overrides `Control.focus_mode` on `FoldableContainer`. Defaults to `2`.
  var focus_mode: int

  ## The `FoldableGroup` associated with the container. When multiple `FoldableContainer` nodes share the same group, only one of them is allowed to be unfolded.
  var foldable_group: FoldableGroup

  ## If `true`, the container will become folded and will hide all its children.
  var folded: bool

  ## Language code used for text shaping algorithms. If left empty, the current locale is used instead.
  var language: String

  ## Overrides `Control.mouse_filter` on `FoldableContainer`. Defaults to `0`.
  var mouse_filter: int

  ## The container's title text.
  var title: String

  ## Title's horizontal text alignment.
  var title_alignment: int

  ## Title's position.
  var title_position: int

  ## Title text writing direction.
  var title_text_direction: int

  ## Defines the behavior of the title when the text is longer than the available space.
  var title_text_overrun_behavior: int

  ## Makes the title appear at the top of the container.
  const POSITION_TOP = 0

  ## Makes the title appear at the bottom of the container. Also makes all StyleBoxes flipped vertically.
  const POSITION_BOTTOM = 1
