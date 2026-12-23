## A texture that supports dynamic mipmap streaming for optimized VRAM usage.
class StreamedTexture2D extends Texture2D:

  ## Loads the texture from the specified `path`.
  func load(path: String) -> int: pass

  ## The `StreamedTexture2D`'s file path to a `.stex` file.
  var load_path: String

  ## Overrides the maximum LOD (mipmap level) that can be loaded for this specific texture. Lower values allow higher resolution. A value of `0` uses the global setting from [member ProjectSettings.rendering/textures/streaming/max_lod]. Values `1` to `14` correspond to LOD levels `0` to `13`.
  var max_lod_override: int

  ## Overrides the minimum LOD (mipmap level) this texture starts at when loaded. Higher values result in lower initial resolution. A value of `0` uses the global setting from [member ProjectSettings.rendering/textures/streaming/min_lod]. Values `1` to `14` correspond to LOD levels `0` to `13`.
  var min_lod_override: int

  ## Overrides `Resource.resource_local_to_scene` on `StreamedTexture2D`. Defaults to `false`.
  var resource_local_to_scene: bool
