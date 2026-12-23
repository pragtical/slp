## Texture for 2D that is bound to a texture created on the `RenderingDevice`.
class Texture2DRD extends Texture2D:

  ## Overrides `Resource.resource_local_to_scene` on `Texture2DRD`. Defaults to `false`.
  var resource_local_to_scene: bool

  ## The RID of the texture object created on the `RenderingDevice`.
  var texture_rd_rid: RID
