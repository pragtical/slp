## A vertical scrollbar that goes from top (min) to bottom (max).
class VScrollBar extends ScrollBar:

  ## Overrides `Control.size_flags_horizontal` on `VScrollBar`. Defaults to `0`.
  var size_flags_horizontal: int

  ## Overrides `Control.size_flags_vertical` on `VScrollBar`. Defaults to `1`.
  var size_flags_vertical: int
