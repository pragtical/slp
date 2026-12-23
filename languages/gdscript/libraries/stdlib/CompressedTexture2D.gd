## Texture with 2 dimensions, optionally compressed.
class CompressedTexture2D extends Texture2D:

  ## Loads the texture from the specified `path`.
  func load(path: String) -> int: pass

  ## The `CompressedTexture2D`'s file path to a `.ctex` file.
  var load_path: String

  ## Overrides `Resource.resource_local_to_scene` on `CompressedTexture2D`. Defaults to `false`.
  var resource_local_to_scene: bool
