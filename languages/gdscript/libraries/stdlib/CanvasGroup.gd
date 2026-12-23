## Merges several 2D nodes into a single draw operation.
class CanvasGroup extends Node2D:

  ## Sets the size of the margin used to expand the clearing rect of this `CanvasGroup`. This expands the area of the backbuffer that will be used by the `CanvasGroup`. A smaller margin will reduce the area of the backbuffer used which can increase performance, however if `use_mipmaps` is enabled, a small margin may result in mipmap errors at the edge of the `CanvasGroup`. Accordingly, this should be left as small as possible, but should be increased if artifacts appear along the edges of the canvas group.
  var clear_margin: float

  ## Sets the size of a margin used to expand the drawable rect of this `CanvasGroup`. The size of the `CanvasGroup` is determined by fitting a rect around its children then expanding that rect by `fit_margin`. This increases both the backbuffer area used and the area covered by the `CanvasGroup` both of which can reduce performance. This should be kept as small as possible and should only be expanded when an increased size is needed (e.g. for custom shader effects).
  var fit_margin: float

  ## If `true`, calculates mipmaps for the backbuffer before drawing the `CanvasGroup` so that mipmaps can be used in a custom `ShaderMaterial` attached to the `CanvasGroup`. Generating mipmaps has a performance cost so this should not be enabled unless required.
  var use_mipmaps: bool
