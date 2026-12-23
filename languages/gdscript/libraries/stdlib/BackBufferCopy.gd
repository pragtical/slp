## A node that copies a region of the screen to a buffer for access in shader code.
class BackBufferCopy extends Node2D:

  ## Buffer mode.
  var copy_mode: int

  ## The area covered by the `BackBufferCopy`. Only used if `copy_mode` is `COPY_MODE_RECT`.
  var rect: Rect2

  ## Disables the buffering mode. This means the `BackBufferCopy` node will directly use the portion of screen it covers.
  const COPY_MODE_DISABLED = 0

  ## `BackBufferCopy` buffers a rectangular region.
  const COPY_MODE_RECT = 1

  ## `BackBufferCopy` buffers the entire screen.
  const COPY_MODE_VIEWPORT = 2
