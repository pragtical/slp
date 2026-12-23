## A control that displays a texture.
class TextureRect extends Control:

  ## Defines how minimum size is determined based on the texture's size.
  var expand_mode: int

  ## If `true`, texture is flipped horizontally.
  var flip_h: bool

  ## If `true`, texture is flipped vertically.
  var flip_v: bool

  ## Overrides `Control.mouse_filter` on `TextureRect`. Defaults to `1`.
  var mouse_filter: int

  ## Controls the texture's behavior when resizing the node's bounding rectangle.
  var stretch_mode: int

  ## The node's `Texture2D` resource.
  var texture: Texture2D

  ## The minimum size will be equal to texture size, i.e. `TextureRect` can't be smaller than the texture.
  const EXPAND_KEEP_SIZE = 0

  ## The size of the texture won't be considered for minimum size calculation, so the `TextureRect` can be shrunk down past the texture size.
  const EXPAND_IGNORE_SIZE = 1

  ## The height of the texture will be ignored. Minimum width will be equal to the current height. Useful for horizontal layouts, e.g. inside `HBoxContainer`.
  const EXPAND_FIT_WIDTH = 2

  ## Same as `EXPAND_FIT_WIDTH`, but keeps texture's aspect ratio.
  const EXPAND_FIT_WIDTH_PROPORTIONAL = 3

  ## The width of the texture will be ignored. Minimum height will be equal to the current width. Useful for vertical layouts, e.g. inside `VBoxContainer`.
  const EXPAND_FIT_HEIGHT = 4

  ## Same as `EXPAND_FIT_HEIGHT`, but keeps texture's aspect ratio.
  const EXPAND_FIT_HEIGHT_PROPORTIONAL = 5

  ## Scale to fit the node's bounding rectangle.
  const STRETCH_SCALE = 0

  ## Tile inside the node's bounding rectangle.
  const STRETCH_TILE = 1

  ## The texture keeps its original size and stays in the bounding rectangle's top-left corner.
  const STRETCH_KEEP = 2

  ## The texture keeps its original size and stays centered in the node's bounding rectangle.
  const STRETCH_KEEP_CENTERED = 3

  ## Scale the texture to fit the node's bounding rectangle, but maintain the texture's aspect ratio.
  const STRETCH_KEEP_ASPECT = 4

  ## Scale the texture to fit the node's bounding rectangle, center it and maintain its aspect ratio.
  const STRETCH_KEEP_ASPECT_CENTERED = 5

  ## Scale the texture so that the shorter side fits the bounding rectangle. The other side clips to the node's limits.
  const STRETCH_KEEP_ASPECT_COVERED = 6
