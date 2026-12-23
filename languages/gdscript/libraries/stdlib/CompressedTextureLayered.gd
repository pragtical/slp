## Base class for texture arrays that can optionally be compressed.
class CompressedTextureLayered extends TextureLayered:

  ## Loads the texture at `path`.
  func load(path: String) -> int: pass

  ## The path the texture should be loaded from.
  var load_path: String
