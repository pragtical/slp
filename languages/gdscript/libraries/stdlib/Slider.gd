## Abstract base class for sliders.
class Slider extends Range:

  ## Emitted when the grabber stops being dragged. If `value_changed` is `true`, `Range.value` is different from the value when the dragging was started.
  signal drag_ended(value_changed: bool)

  ## Emitted when the grabber starts being dragged. This is emitted before the corresponding `Range.value_changed` signal.
  signal drag_started()

  ## If `true`, the slider can be interacted with. If `false`, the value can be changed only by code.
  var editable: bool

  ## Overrides `Control.focus_mode` on `Slider`. Defaults to `2`.
  var focus_mode: int

  ## If `true`, the value can be changed using the mouse wheel.
  var scrollable: bool

  ## Overrides `Range.step` on `Slider`. Defaults to `1.0`.
  var step: float

  ## Number of ticks displayed on the slider, including border ticks. Ticks are uniformly-distributed value markers.
  var tick_count: int

  ## If `true`, the slider will display ticks for minimum and maximum values.
  var ticks_on_borders: bool

  ## Sets the position of the ticks. See `TickPosition` for details.
  var ticks_position: int

  ## Places the ticks at the bottom of the `HSlider`, or right of the `VSlider`.
  const TICK_POSITION_BOTTOM_RIGHT = 0

  ## Places the ticks at the top of the `HSlider`, or left of the `VSlider`.
  const TICK_POSITION_TOP_LEFT = 1

  ## Places the ticks at the both sides of the slider.
  const TICK_POSITION_BOTH = 2

  ## Places the ticks at the center of the slider.
  const TICK_POSITION_CENTER = 3
