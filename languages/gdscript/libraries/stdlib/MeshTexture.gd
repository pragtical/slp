## Simple texture that uses a mesh to draw itself.
class MeshTexture extends Texture2D:

  ## Sets the base texture that the Mesh will use to draw.
  var base_texture: Texture2D

  ## Sets the size of the image, needed for reference.
  var image_size: Vector2

  ## Sets the mesh used to draw. It must be a mesh using 2D vertices.
  var mesh: Mesh

  ## Overrides `Resource.resource_local_to_scene` on `MeshTexture`. Defaults to `false`.
  var resource_local_to_scene: bool
