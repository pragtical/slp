## A `StyleBox` that displays a single line of a given color and thickness.
class StyleBoxLine extends StyleBox:

  ## The line's color.
  var color: Color

  ## The number of pixels the line will extend before the `StyleBoxLine`'s bounds. If set to a negative value, the line will begin inside the `StyleBoxLine`'s bounds.
  var grow_begin: float

  ## The number of pixels the line will extend past the `StyleBoxLine`'s bounds. If set to a negative value, the line will end inside the `StyleBoxLine`'s bounds.
  var grow_end: float

  ## The line's thickness in pixels.
  var thickness: int

  ## If `true`, the line will be vertical. If `false`, the line will be horizontal.
  var vertical: bool
