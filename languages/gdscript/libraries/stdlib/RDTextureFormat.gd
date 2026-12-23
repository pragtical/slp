## Texture format (used by `RenderingDevice`).
class RDTextureFormat extends RefCounted:

  ## Adds `format` as a valid format for the corresponding `RDTextureView`'s `RDTextureView.format_override` property. If any format is added as shareable, then the main `format` must also be added.
  func add_shareable_format(format: int) -> void: pass

  ## Removes `format` from the list of valid formats that the corresponding `RDTextureView`'s `RDTextureView.format_override` property can be set to.
  func remove_shareable_format(format: int) -> void: pass

  ## The number of layers in the texture. Only relevant for 2D texture arrays.
  var array_layers: int

  ## The texture's depth (in pixels). This is always `1` for 2D textures.
  var depth: int

  ## The texture's pixel data format.
  var format: int

  ## The texture's height (in pixels).
  var height: int

  ## If a texture is discardable, its contents do not need to be preserved between frames. This flag is only relevant when the texture is used as target in a draw list.
  var is_discardable: bool

  ## The texture will be used as the destination of a resolve operation.
  var is_resolve_buffer: bool

  ## The number of mipmaps available in the texture.
  var mipmaps: int

  ## The number of samples used when sampling the texture.
  var samples: int

  ## The texture type.
  var texture_type: int

  ## The texture's usage bits, which determine what can be done using the texture.
  var usage_bits: int

  ## The texture's width (in pixels).
  var width: int
