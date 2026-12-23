## Base class for all primitive meshes. Handles applying a `Material` to a primitive mesh.
class PrimitiveMesh extends Mesh:

  ## Override this method to customize how this primitive mesh should be generated. Should return an `Array` where each element is another Array of values required for the mesh (see the `Mesh.ArrayType` constants).
  func _create_mesh_array() -> Array: pass

  ## Returns the mesh arrays used to make up the surface of this primitive mesh.
  func get_mesh_arrays() -> Array: pass

  ## Request an update of this primitive mesh based on its properties.
  func request_update() -> void: pass

  ## If set, generates UV2 UV coordinates applying a padding using the `uv2_padding` setting. UV2 is needed for lightmapping.
  var add_uv2: bool

  ## Overrides the `AABB` with one defined by user for use with frustum culling. Especially useful to avoid unexpected culling when using a shader to offset vertices.
  var custom_aabb: AABB

  ## If `true`, the order of the vertices in each triangle is reversed, resulting in the backside of the mesh being drawn.
  var flip_faces: bool

  ## The current `Material` of the primitive mesh.
  var material: Material

  ## If `add_uv2` is set, specifies the padding in pixels applied along seams of the mesh. Lower padding values allow making better use of the lightmap texture (resulting in higher texel density), but may introduce visible lightmap bleeding along edges.
  var uv2_padding: float
