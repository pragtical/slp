## Base class for texture types which contain the data of multiple `Image`s. Each image is of the same size and format.
class TextureLayered extends Texture:

  ## Called when the `TextureLayered`'s format is queried.
  func _get_format() -> int: pass

  ## Called when the `TextureLayered`'s height is queried.
  func _get_height() -> int: pass

  ## Called when the data for a layer in the `TextureLayered` is queried.
  func _get_layer_data(layer_index: int) -> Image: pass

  ## Called when the layers' type in the `TextureLayered` is queried.
  func _get_layered_type() -> int: pass

  ## Called when the number of layers in the `TextureLayered` is queried.
  func _get_layers() -> int: pass

  ## Called when the `TextureLayered`'s width queried.
  func _get_width() -> int: pass

  ## Called when the presence of mipmaps in the `TextureLayered` is queried.
  func _has_mipmaps() -> bool: pass

  ## Returns the current format being used by this texture.
  func get_format() -> int: pass

  ## Returns the height of the texture in pixels. Height is typically represented by the Y axis.
  func get_height() -> int: pass

  ## Returns an `Image` resource with the data from specified `layer`.
  func get_layer_data(layer: int) -> Image: pass

  ## Returns the `TextureLayered`'s type. The type determines how the data is accessed, with cubemaps having special types.
  func get_layered_type() -> int: pass

  ## Returns the number of referenced `Image`s.
  func get_layers() -> int: pass

  ## Returns the width of the texture in pixels. Width is typically represented by the X axis.
  func get_width() -> int: pass

  ## Returns `true` if the layers have generated mipmaps.
  func has_mipmaps() -> bool: pass

  ## Texture is a generic `Texture2DArray`.
  const LAYERED_TYPE_2D_ARRAY = 0

  ## Texture is a `Cubemap`, with each side in its own layer (6 in total).
  const LAYERED_TYPE_CUBEMAP = 1

  ## Texture is a `CubemapArray`, with each cubemap being made of 6 layers.
  const LAYERED_TYPE_CUBEMAP_ARRAY = 2
