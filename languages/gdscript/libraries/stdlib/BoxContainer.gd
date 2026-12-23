## A container that arranges its child controls horizontally or vertically.
class BoxContainer extends Container:

  ## Adds a `Control` node to the box as a spacer. If `begin` is `true`, it will insert the `Control` node in front of all other children.
  func add_spacer(begin: bool) -> Control: pass

  ## The alignment of the container's children (must be one of `ALIGNMENT_BEGIN`, `ALIGNMENT_CENTER`, or `ALIGNMENT_END`).
  var alignment: int

  ## If `true`, the `BoxContainer` will arrange its children in reverse order.
  var reverse_sort: bool

  ## If `true`, the `BoxContainer` will arrange its children vertically, rather than horizontally.
  var vertical: bool

  ## The child controls will be arranged at the beginning of the container, i.e. top if orientation is vertical, left if orientation is horizontal (right for RTL layout).
  const ALIGNMENT_BEGIN = 0

  ## The child controls will be centered in the container.
  const ALIGNMENT_CENTER = 1

  ## The child controls will be arranged at the end of the container, i.e. bottom if orientation is vertical, right if orientation is horizontal (left for RTL layout).
  const ALIGNMENT_END = 2
