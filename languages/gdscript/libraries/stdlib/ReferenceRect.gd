## A rectangular box for designing UIs.
class ReferenceRect extends Control:

  ## Sets the border color of the `ReferenceRect`.
  var border_color: Color

  ## Sets the border width of the `ReferenceRect`. The border grows both inwards and outwards with respect to the rectangle box.
  var border_width: float

  ## If `true`, the `ReferenceRect` will only be visible while in editor. Otherwise, `ReferenceRect` will be visible in the running project.
  var editor_only: bool
