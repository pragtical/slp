## Texture with 3 dimensions.
class ImageTexture3D extends Texture3D:

  ## Creates the `ImageTexture3D` with specified `format`, `width`, `height`, and `depth`. If `use_mipmaps` is `true`, generates mipmaps for the `ImageTexture3D`.
  func create(format: int, width: int, height: int, depth: int, use_mipmaps: bool, data: Image[]) -> int: pass

  ## Replaces the texture's existing data with the layers specified in `data`. The size of `data` must match the parameters that were used for `create`. In other words, the texture cannot be resized or have its format changed by calling `update`.
  func update(data: Image[]) -> void: pass
