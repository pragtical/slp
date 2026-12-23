## A texture that crops out part of another Texture2D.
class AtlasTexture extends Texture2D:

  ## The texture that contains the atlas. Can be any type inheriting from `Texture2D`, including another `AtlasTexture`.
  var atlas: Texture2D

  ## If `true`, the area outside of the `region` is clipped to avoid bleeding of the surrounding texture pixels.
  var filter_clip: bool

  ## The margin around the `region`. Useful for small adjustments. If the `Rect2.size` of this property ("w" and "h" in the editor) is set, the drawn texture is resized to fit within the margin.
  var margin: Rect2

  ## The region used to draw the `atlas`. If either dimension of the region's size is `0`, the value from `atlas` size will be used for that axis instead.
  var region: Rect2

  ## Overrides `Resource.resource_local_to_scene` on `AtlasTexture`. Defaults to `false`.
  var resource_local_to_scene: bool
