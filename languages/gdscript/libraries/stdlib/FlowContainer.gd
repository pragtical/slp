## A container that arranges its child controls horizontally or vertically and wraps them around at the borders.
class FlowContainer extends Container:

  ## Returns the current line count.
  func get_line_count() -> int: pass

  ## The alignment of the container's children (must be one of `ALIGNMENT_BEGIN`, `ALIGNMENT_CENTER`, or `ALIGNMENT_END`).
  var alignment: int

  ## The wrap behavior of the last, partially filled row or column (must be one of `LAST_WRAP_ALIGNMENT_INHERIT`, `LAST_WRAP_ALIGNMENT_BEGIN`, `LAST_WRAP_ALIGNMENT_CENTER`, or `LAST_WRAP_ALIGNMENT_END`).
  var last_wrap_alignment: int

  ## If `true`, reverses fill direction. Horizontal `FlowContainer`s will fill rows bottom to top, vertical `FlowContainer`s will fill columns right to left.
  var reverse_fill: bool

  ## If `true`, the `FlowContainer` will arrange its children vertically, rather than horizontally.
  var vertical: bool

  ## The child controls will be arranged at the beginning of the container, i.e. top if orientation is vertical, left if orientation is horizontal (right for RTL layout).
  const ALIGNMENT_BEGIN = 0

  ## The child controls will be centered in the container.
  const ALIGNMENT_CENTER = 1

  ## The child controls will be arranged at the end of the container, i.e. bottom if orientation is vertical, right if orientation is horizontal (left for RTL layout).
  const ALIGNMENT_END = 2

  ## The last partially filled row or column will wrap aligned to the previous row or column in accordance with `alignment`.
  const LAST_WRAP_ALIGNMENT_INHERIT = 0

  ## The last partially filled row or column will wrap aligned to the beginning of the previous row or column.
  const LAST_WRAP_ALIGNMENT_BEGIN = 1

  ## The last partially filled row or column will wrap aligned to the center of the previous row or column.
  const LAST_WRAP_ALIGNMENT_CENTER = 2

  ## The last partially filled row or column will wrap aligned to the end of the previous row or column.
  const LAST_WRAP_ALIGNMENT_END = 3
