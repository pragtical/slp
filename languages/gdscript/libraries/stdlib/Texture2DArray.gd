## A single texture resource which consists of multiple, separate images. Each image has the same dimensions and number of mipmap levels.
class Texture2DArray extends ImageTextureLayered:

  ## Creates a placeholder version of this resource (`PlaceholderTexture2DArray`).
  func create_placeholder() -> Resource: pass
