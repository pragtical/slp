## Provides the content of a `Viewport` as a dynamic texture.
class ViewportTexture extends Texture2D:

  ## The path to the `Viewport` node to display. This is relative to the local scene root (see `Resource.get_local_scene`), not to the nodes that use this texture.
  var viewport_path: NodePath
