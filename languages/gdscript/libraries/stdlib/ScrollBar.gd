## Abstract base class for scrollbars.
class ScrollBar extends Range:

  ## Emitted when the scrollbar is being scrolled.
  signal scrolling()

  ## Overrides the step used when clicking increment and decrement buttons or when using arrow keys when the `ScrollBar` is focused.
  var custom_step: float

  ## Overrides `Control.focus_mode` on `ScrollBar`. Defaults to `3`.
  var focus_mode: int

  ## Overrides `Range.step` on `ScrollBar`. Defaults to `0.0`.
  var step: float
