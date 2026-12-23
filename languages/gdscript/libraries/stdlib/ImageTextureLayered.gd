## Base class for texture types which contain the data of multiple `ImageTexture`s. Each image is of the same size and format.
class ImageTextureLayered extends TextureLayered:

  ## Creates an `ImageTextureLayered` from an array of `Image`s. See `Image.create` for the expected data format. The first image decides the width, height, image format and mipmapping setting. The other images must have the same width, height, image format and mipmapping setting.
  func create_from_images(images: Image[]) -> int: pass

  ## Replaces the existing `Image` data at the given `layer` with this new image.
  func update_layer(image: Image, layer: int) -> void: pass
