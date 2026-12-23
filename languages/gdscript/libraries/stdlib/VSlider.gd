## A vertical slider that goes from bottom (min) to top (max).
class VSlider extends Slider:

  ## Overrides `Control.size_flags_horizontal` on `VSlider`. Defaults to `0`.
  var size_flags_horizontal: int

  ## Overrides `Control.size_flags_vertical` on `VSlider`. Defaults to `1`.
  var size_flags_vertical: int
