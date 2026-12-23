## Placeholder class for a 2-dimensional texture.
class PlaceholderTexture2D extends Texture2D:

  ## Overrides `Resource.resource_local_to_scene` on `PlaceholderTexture2D`. Defaults to `false`.
  var resource_local_to_scene: bool

  ## The texture's size (in pixels).
  var size: Vector2
