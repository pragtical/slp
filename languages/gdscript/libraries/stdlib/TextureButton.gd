## Texture-based button. Supports Pressed, Hover, Disabled and Focused states.
class TextureButton extends BaseButton:

  ## If `true`, texture is flipped horizontally.
  var flip_h: bool

  ## If `true`, texture is flipped vertically.
  var flip_v: bool

  ## If `true`, the size of the texture won't be considered for minimum size calculation, so the `TextureButton` can be shrunk down past the texture size.
  var ignore_texture_size: bool

  ## Controls the texture's behavior when you resize the node's bounding rectangle. See the `StretchMode` constants for available options.
  var stretch_mode: int

  ## Pure black and white `BitMap` image to use for click detection. On the mask, white pixels represent the button's clickable area. Use it to create buttons with curved shapes.
  var texture_click_mask: BitMap

  ## Texture to display when the node is disabled. See `BaseButton.disabled`. If not assigned, the `TextureButton` displays `texture_normal` instead.
  var texture_disabled: Texture2D

  ## Texture to overlay on the base texture when the node has mouse or keyboard focus. Because `texture_focused` is displayed on top of the base texture, a partially transparent texture should be used to ensure the base texture remains visible. A texture that represents an outline or an underline works well for this purpose. To disable the focus visual effect, assign a fully transparent texture of any size. Note that disabling the focus visual effect will harm keyboard/controller navigation usability, so this is not recommended for accessibility reasons.
  var texture_focused: Texture2D

  ## Texture to display when the mouse hovers over the node. If not assigned, the `TextureButton` displays `texture_normal` instead when hovered over.
  var texture_hover: Texture2D

  ## Texture to display by default, when the node is not in the disabled, hover or pressed state. This texture is still displayed in the focused state, with `texture_focused` drawn on top.
  var texture_normal: Texture2D

  ## Texture to display on mouse down over the node, if the node has keyboard focus and the player presses the Enter key or if the player presses the `BaseButton.shortcut` key. If not assigned, the `TextureButton` displays `texture_hover` instead when pressed.
  var texture_pressed: Texture2D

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

  ## Scale the texture to fit the node's bounding rectangle, center it, and maintain its aspect ratio.
  const STRETCH_KEEP_ASPECT_CENTERED = 5

  ## Scale the texture so that the shorter side fits the bounding rectangle. The other side clips to the node's limits.
  const STRETCH_KEEP_ASPECT_COVERED = 6
