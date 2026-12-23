## A container used to provide scrollbars to a child control when needed.
class ScrollContainer extends Container:

  ## Ensures the given `control` is visible (must be a direct or indirect child of the ScrollContainer). Used by `follow_focus`.
  func ensure_control_visible(control: Control) -> void: pass

  ## Returns the horizontal scrollbar `HScrollBar` of this `ScrollContainer`.
  func get_h_scroll_bar() -> HScrollBar: pass

  ## Returns the vertical scrollbar `VScrollBar` of this `ScrollContainer`.
  func get_v_scroll_bar() -> VScrollBar: pass

  ## Emitted when scrolling stops when dragging the scrollable area with a touch event. This signal is not emitted when scrolling by dragging the scrollbar, scrolling with the mouse wheel or scrolling with keyboard/gamepad events.
  signal scroll_ended()

  ## Emitted when scrolling starts when dragging the scrollable area with a touch event. This signal is not emitted when scrolling by dragging the scrollbar, scrolling with the mouse wheel or scrolling with keyboard/gamepad events.
  signal scroll_started()

  ## Overrides `Control.clip_contents` on `ScrollContainer`. Defaults to `true`.
  var clip_contents: bool

  ## If `true`, [theme_item focus] is drawn when the ScrollContainer or one of its descendant nodes is focused.
  var draw_focus_border: bool

  ## If `true`, the ScrollContainer will automatically scroll to focused children (including indirect children) to make sure they are fully visible.
  var follow_focus: bool

  ## Controls whether horizontal scrollbar can be used and when it should be visible.
  var horizontal_scroll_mode: int

  ## Overrides `Control.propagate_maximum_size` on `ScrollContainer`. Defaults to `false`.
  var propagate_maximum_size: bool

  ## Deadzone for touch scrolling. Lower deadzone makes the scrolling more sensitive.
  var scroll_deadzone: int

  ## The way which scroll hints (indicators that show that the content can still be scrolled in a certain direction) will be shown.
  var scroll_hint_mode: int

  ## The current horizontal scroll value.
  var scroll_horizontal: int

  ## If `true`, the mouse wheel scrolls the view horizontally, and holding `kbd`Shift[/kbd] scrolls vertically.
  var scroll_horizontal_by_default: bool

  ## Overrides the `ScrollBar.custom_step` used when clicking the internal scroll bar's horizontal increment and decrement buttons or when using arrow keys when the `ScrollBar` is focused.
  var scroll_horizontal_custom_step: float

  ## The current vertical scroll value.
  var scroll_vertical: int

  ## Overrides the `ScrollBar.custom_step` used when clicking the internal scroll bar's vertical increment and decrement buttons or when using arrow keys when the `ScrollBar` is focused.
  var scroll_vertical_custom_step: float

  ## If `true`, the scroll hint texture will be tiled instead of stretched. See `scroll_hint_mode`.
  var tile_scroll_hint: bool

  ## Controls whether vertical scrollbar can be used and when it should be visible.
  var vertical_scroll_mode: int

  ## Scrolling disabled, scrollbar will be invisible.
  const SCROLL_MODE_DISABLED = 0

  ## Scrolling enabled, scrollbar will be visible only if necessary, i.e. container's content is bigger than the container.
  const SCROLL_MODE_AUTO = 1

  ## Scrolling enabled, scrollbar will be always visible.
  const SCROLL_MODE_SHOW_ALWAYS = 2

  ## Scrolling enabled, scrollbar will be hidden.
  const SCROLL_MODE_SHOW_NEVER = 3

  ## Combines `SCROLL_MODE_AUTO` and `SCROLL_MODE_SHOW_ALWAYS`. The scrollbar is only visible if necessary, but the content size is adjusted as if it was always visible. It's useful for ensuring that content size stays the same regardless if the scrollbar is visible.
  const SCROLL_MODE_RESERVE = 4

  ## Behaves like `SCROLL_MODE_AUTO`, but makes the `ScrollContainer` report a minimum size based on its content (limited by `Control.custom_maximum_size` when set on the corresponding axis). This allows it to grow first and only start scrolling once constrained.
  const SCROLL_MODE_MAXIMIZE_FIRST = 5

  ## Scroll hints will never be shown.
  const SCROLL_HINT_MODE_DISABLED = 0

  ## Scroll hints will be shown at the top and bottom (if vertical), or left and right (if horizontal).
  const SCROLL_HINT_MODE_ALL = 1

  ## Scroll hints will be shown at the top (if vertical), or the left (if horizontal).
  const SCROLL_HINT_MODE_TOP_AND_LEFT = 2

  ## Scroll hints will be shown at the bottom (if horizontal), or the right (if horizontal).
  const SCROLL_HINT_MODE_BOTTOM_AND_RIGHT = 3

  ## Scroll hints will be shown at the top and bottom.
  const SCROLL_HINT_MODE_TOP_AND_BOTTOM = 4

  ## Scroll hints will be shown on the left and right.
  const SCROLL_HINT_MODE_LEFT_AND_RIGHT = 5

  ## Scroll hint will be shown at the top.
  const SCROLL_HINT_MODE_TOP = 6

  ## Scroll hint will be shown at the bottom.
  const SCROLL_HINT_MODE_BOTTOM = 7

  ## Scroll hint will be shown on the left.
  const SCROLL_HINT_MODE_LEFT = 8

  ## Scroll hint will be shown on the right.
  const SCROLL_HINT_MODE_RIGHT = 9
