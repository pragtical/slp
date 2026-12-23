## Texture with 3 dimensions, optionally compressed.
class CompressedTexture3D extends Texture3D:

  ## Loads the texture from the specified `path`.
  func load(path: String) -> int: pass

  ## The `CompressedTexture3D`'s file path to a `.ctex3d` file.
  var load_path: String
