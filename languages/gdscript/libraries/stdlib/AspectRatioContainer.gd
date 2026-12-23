## A container that preserves the proportions of its child controls.
class AspectRatioContainer extends Container:

  ## Specifies the horizontal relative position of child controls.
  var alignment_horizontal: int

  ## Specifies the vertical relative position of child controls.
  var alignment_vertical: int

  ## The aspect ratio to enforce on child controls. This is the width divided by the height. The ratio depends on the `stretch_mode`.
  var ratio: float

  ## The stretch mode used to align child controls.
  var stretch_mode: int

  ## The height of child controls is automatically adjusted based on the width of the container.
  const STRETCH_WIDTH_CONTROLS_HEIGHT = 0

  ## The width of child controls is automatically adjusted based on the height of the container.
  const STRETCH_HEIGHT_CONTROLS_WIDTH = 1

  ## The bounding rectangle of child controls is automatically adjusted to fit inside the container while keeping the aspect ratio.
  const STRETCH_FIT = 2

  ## The width and height of child controls is automatically adjusted to make their bounding rectangle cover the entire area of the container while keeping the aspect ratio.
  const STRETCH_COVER = 3

  ## Aligns child controls with the beginning (left or top) of the container.
  const ALIGNMENT_BEGIN = 0

  ## Aligns child controls with the center of the container.
  const ALIGNMENT_CENTER = 1

  ## Aligns child controls with the end (right or bottom) of the container.
  const ALIGNMENT_END = 2
