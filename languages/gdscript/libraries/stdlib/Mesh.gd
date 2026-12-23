## A `Resource` that contains vertex array-based geometry.
class Mesh extends Resource:

  ## Virtual method to override the `AABB` for a custom class extending `Mesh`.
  func _get_aabb() -> AABB: pass

  ## Virtual method to override the number of blend shapes for a custom class extending `Mesh`.
  func _get_blend_shape_count() -> int: pass

  ## Virtual method to override the retrieval of blend shape names for a custom class extending `Mesh`.
  func _get_blend_shape_name(index: int) -> StringName: pass

  ## Virtual method to override the surface count for a custom class extending `Mesh`.
  func _get_surface_count() -> int: pass

  ## Virtual method to override the names of blend shapes for a custom class extending `Mesh`.
  func _set_blend_shape_name(index: int, name: StringName) -> void: pass

  ## Virtual method to override the surface array index length for a custom class extending `Mesh`.
  func _surface_get_array_index_len(index: int) -> int: pass

  ## Virtual method to override the surface array length for a custom class extending `Mesh`.
  func _surface_get_array_len(index: int) -> int: pass

  ## Virtual method to override the surface arrays for a custom class extending `Mesh`.
  func _surface_get_arrays(index: int) -> Array: pass

  ## Virtual method to override the blend shape arrays for a custom class extending `Mesh`.
  func _surface_get_blend_shape_arrays(index: int) -> Array[]: pass

  ## Virtual method to override the surface format for a custom class extending `Mesh`.
  func _surface_get_format(index: int) -> int: pass

  ## Virtual method to override the surface LODs for a custom class extending `Mesh`.
  func _surface_get_lods(index: int) -> Dictionary: pass

  ## Virtual method to override the surface material for a custom class extending `Mesh`.
  func _surface_get_material(index: int) -> Material: pass

  ## Virtual method to override the surface primitive type for a custom class extending `Mesh`.
  func _surface_get_primitive_type(index: int) -> int: pass

  ## Virtual method to override the setting of a `material` at the given `index` for a custom class extending `Mesh`.
  func _surface_set_material(index: int, material: Material) -> void: pass

  ## Calculate a `ConvexPolygonShape3D` from the mesh.
  func create_convex_shape(clean: bool = true, simplify: bool = false) -> ConvexPolygonShape3D: pass

  ## Calculate an outline mesh at a defined offset (margin) from the original mesh.
  func create_outline(margin: float) -> Mesh: pass

  ## Creates a placeholder version of this resource (`PlaceholderMesh`).
  func create_placeholder() -> Resource: pass

  ## Calculate a `ConcavePolygonShape3D` from the mesh.
  func create_trimesh_shape() -> ConcavePolygonShape3D: pass

  ## Generate a `TriangleMesh` from the mesh. Considers only surfaces using one of these primitive types: `PRIMITIVE_TRIANGLES`, `PRIMITIVE_TRIANGLE_STRIP`.
  func generate_triangle_mesh() -> TriangleMesh: pass

  ## Returns the smallest `AABB` enclosing this mesh in local space. Not affected by `custom_aabb`.
  func get_aabb() -> AABB: pass

  ## Returns all the vertices that make up the faces of the mesh. Each three vertices represent one triangle.
  func get_faces() -> PackedVector3Array: pass

  ## Returns the number of surfaces that the `Mesh` holds. This is equivalent to `MeshInstance3D.get_surface_override_material_count`.
  func get_surface_count() -> int: pass

  ## Returns the arrays for the vertices, normals, UVs, etc. that make up the requested surface (see `ArrayMesh.add_surface_from_arrays`).
  func surface_get_arrays(surf_idx: int) -> Array: pass

  ## Returns the blend shape arrays for the requested surface.
  func surface_get_blend_shape_arrays(surf_idx: int) -> Array[]: pass

  ## Returns a `Material` in a given surface. Surface is rendered using this material.
  func surface_get_material(surf_idx: int) -> Material: pass

  ## Sets a `Material` for a given surface. Surface will be rendered using this material.
  func surface_set_material(surf_idx: int, material: Material) -> void: pass

  ## Sets a hint to be used for lightmap resolution.
  var lightmap_size_hint: Vector2i

  ## Render array as points (one vertex equals one point).
  const PRIMITIVE_POINTS = 0

  ## Render array as lines (every two vertices a line is created).
  const PRIMITIVE_LINES = 1

  ## Render array as line strip.
  const PRIMITIVE_LINE_STRIP = 2

  ## Render array as triangles (every three vertices a triangle is created).
  const PRIMITIVE_TRIANGLES = 3

  ## Render array as triangle strips.
  const PRIMITIVE_TRIANGLE_STRIP = 4

  ## `PackedVector3Array`, `PackedVector2Array`, or `Array` of vertex positions.
  const ARRAY_VERTEX = 0

  ## `PackedVector3Array` of vertex normals.
  const ARRAY_NORMAL = 1

  ## `PackedFloat32Array` of vertex tangents. Each element in groups of 4 floats, first 3 floats determine the tangent, and the last the binormal direction as -1 or 1.
  const ARRAY_TANGENT = 2

  ## `PackedColorArray` of vertex colors.
  const ARRAY_COLOR = 3

  ## `PackedVector2Array` for UV coordinates.
  const ARRAY_TEX_UV = 4

  ## `PackedVector2Array` for second UV coordinates.
  const ARRAY_TEX_UV2 = 5

  ## Contains custom color channel 0. `PackedByteArray` if `(format >> Mesh.ARRAY_FORMAT_CUSTOM0_SHIFT) & Mesh.ARRAY_FORMAT_CUSTOM_MASK` is `ARRAY_CUSTOM_RGBA8_UNORM`, `ARRAY_CUSTOM_RGBA8_SNORM`, `ARRAY_CUSTOM_RG_HALF`, or `ARRAY_CUSTOM_RGBA_HALF`. `PackedFloat32Array` otherwise.
  const ARRAY_CUSTOM0 = 6

  ## Contains custom color channel 1. `PackedByteArray` if `(format >> Mesh.ARRAY_FORMAT_CUSTOM1_SHIFT) & Mesh.ARRAY_FORMAT_CUSTOM_MASK` is `ARRAY_CUSTOM_RGBA8_UNORM`, `ARRAY_CUSTOM_RGBA8_SNORM`, `ARRAY_CUSTOM_RG_HALF`, or `ARRAY_CUSTOM_RGBA_HALF`. `PackedFloat32Array` otherwise.
  const ARRAY_CUSTOM1 = 7

  ## Contains custom color channel 2. `PackedByteArray` if `(format >> Mesh.ARRAY_FORMAT_CUSTOM2_SHIFT) & Mesh.ARRAY_FORMAT_CUSTOM_MASK` is `ARRAY_CUSTOM_RGBA8_UNORM`, `ARRAY_CUSTOM_RGBA8_SNORM`, `ARRAY_CUSTOM_RG_HALF`, or `ARRAY_CUSTOM_RGBA_HALF`. `PackedFloat32Array` otherwise.
  const ARRAY_CUSTOM2 = 8

  ## Contains custom color channel 3. `PackedByteArray` if `(format >> Mesh.ARRAY_FORMAT_CUSTOM3_SHIFT) & Mesh.ARRAY_FORMAT_CUSTOM_MASK` is `ARRAY_CUSTOM_RGBA8_UNORM`, `ARRAY_CUSTOM_RGBA8_SNORM`, `ARRAY_CUSTOM_RG_HALF`, or `ARRAY_CUSTOM_RGBA_HALF`. `PackedFloat32Array` otherwise.
  const ARRAY_CUSTOM3 = 9

  ## `PackedFloat32Array` or `PackedInt32Array` of bone indices. Contains either 4 or 8 numbers per vertex depending on the presence of the `ARRAY_FLAG_USE_8_BONE_WEIGHTS` flag.
  const ARRAY_BONES = 10

  ## `PackedFloat32Array` or `PackedFloat64Array` of bone weights in the range `0.0` to `1.0` (inclusive). Contains either 4 or 8 numbers per vertex depending on the presence of the `ARRAY_FLAG_USE_8_BONE_WEIGHTS` flag.
  const ARRAY_WEIGHTS = 11

  ## `PackedInt32Array` of integers used as indices referencing vertices, colors, normals, tangents, and textures. All of those arrays must have the same number of elements as the vertex array. No index can be beyond the vertex array size. When this index array is present, it puts the function into "index mode," where the index selects the i'th vertex, normal, tangent, color, UV, etc. This means if you want to have different normals or colors along an edge, you have to duplicate the vertices.
  const ARRAY_INDEX = 12

  ## Represents the size of the `ArrayType` enum.
  const ARRAY_MAX = 13

  ## Indicates this custom channel contains unsigned normalized byte colors from 0 to 1, encoded as `PackedByteArray`.
  const ARRAY_CUSTOM_RGBA8_UNORM = 0

  ## Indicates this custom channel contains signed normalized byte colors from -1 to 1, encoded as `PackedByteArray`.
  const ARRAY_CUSTOM_RGBA8_SNORM = 1

  ## Indicates this custom channel contains half precision float colors, encoded as `PackedByteArray`. Only red and green channels are used.
  const ARRAY_CUSTOM_RG_HALF = 2

  ## Indicates this custom channel contains half precision float colors, encoded as `PackedByteArray`.
  const ARRAY_CUSTOM_RGBA_HALF = 3

  ## Indicates this custom channel contains full float colors, in a `PackedFloat32Array`. Only the red channel is used.
  const ARRAY_CUSTOM_R_FLOAT = 4

  ## Indicates this custom channel contains full float colors, in a `PackedFloat32Array`. Only red and green channels are used.
  const ARRAY_CUSTOM_RG_FLOAT = 5

  ## Indicates this custom channel contains full float colors, in a `PackedFloat32Array`. Only red, green and blue channels are used.
  const ARRAY_CUSTOM_RGB_FLOAT = 6

  ## Indicates this custom channel contains full float colors, in a `PackedFloat32Array`.
  const ARRAY_CUSTOM_RGBA_FLOAT = 7

  ## Represents the size of the `ArrayCustomFormat` enum.
  const ARRAY_CUSTOM_MAX = 8

  ## Mesh array contains vertices. All meshes require a vertex array so this should always be present.
  const ARRAY_FORMAT_VERTEX = 1

  ## Mesh array contains normals.
  const ARRAY_FORMAT_NORMAL = 2

  ## Mesh array contains tangents.
  const ARRAY_FORMAT_TANGENT = 4

  ## Mesh array contains colors.
  const ARRAY_FORMAT_COLOR = 8

  ## Mesh array contains UVs.
  const ARRAY_FORMAT_TEX_UV = 16

  ## Mesh array contains second UV.
  const ARRAY_FORMAT_TEX_UV2 = 32

  ## Mesh array contains custom channel index 0.
  const ARRAY_FORMAT_CUSTOM0 = 64

  ## Mesh array contains custom channel index 1.
  const ARRAY_FORMAT_CUSTOM1 = 128

  ## Mesh array contains custom channel index 2.
  const ARRAY_FORMAT_CUSTOM2 = 256

  ## Mesh array contains custom channel index 3.
  const ARRAY_FORMAT_CUSTOM3 = 512

  ## Mesh array contains bones.
  const ARRAY_FORMAT_BONES = 1024

  ## Mesh array contains bone weights.
  const ARRAY_FORMAT_WEIGHTS = 2048

  ## Mesh array uses indices.
  const ARRAY_FORMAT_INDEX = 4096

  ## Mask of mesh channels permitted in blend shapes.
  const ARRAY_FORMAT_BLEND_SHAPE_MASK = 7

  ## Shift of first custom channel.
  const ARRAY_FORMAT_CUSTOM_BASE = 13

  ## Number of format bits per custom channel. See `ArrayCustomFormat`.
  const ARRAY_FORMAT_CUSTOM_BITS = 3

  ## Amount to shift `ArrayCustomFormat` for custom channel index 0.
  const ARRAY_FORMAT_CUSTOM0_SHIFT = 13

  ## Amount to shift `ArrayCustomFormat` for custom channel index 1.
  const ARRAY_FORMAT_CUSTOM1_SHIFT = 16

  ## Amount to shift `ArrayCustomFormat` for custom channel index 2.
  const ARRAY_FORMAT_CUSTOM2_SHIFT = 19

  ## Amount to shift `ArrayCustomFormat` for custom channel index 3.
  const ARRAY_FORMAT_CUSTOM3_SHIFT = 22

  ## Mask of custom format bits per custom channel. Must be shifted by one of the SHIFT constants. See `ArrayCustomFormat`.
  const ARRAY_FORMAT_CUSTOM_MASK = 7

  ## Shift of first compress flag. Compress flags should be passed to `ArrayMesh.add_surface_from_arrays` and `SurfaceTool.commit`.
  const ARRAY_COMPRESS_FLAGS_BASE = 25

  ## Flag used to mark that the array contains 2D vertices.
  const ARRAY_FLAG_USE_2D_VERTICES = 33554432

  ## Flag used to mark that the mesh data will use `GL_DYNAMIC_DRAW` on GLES. Unused on Vulkan.
  const ARRAY_FLAG_USE_DYNAMIC_UPDATE = 67108864

  ## Flag used to mark that the mesh contains up to 8 bone influences per vertex. This flag indicates that `ARRAY_BONES` and `ARRAY_WEIGHTS` elements will have double length.
  const ARRAY_FLAG_USE_8_BONE_WEIGHTS = 134217728

  ## Flag used to mark that the mesh intentionally contains no vertex array.
  const ARRAY_FLAG_USES_EMPTY_VERTEX_ARRAY = 268435456

  ## Flag used to mark that a mesh is using compressed attributes (vertices, normals, tangents, UVs). When this form of compression is enabled, vertex positions will be packed into an RGBA16UNORM attribute and scaled in the vertex shader. The normal and tangent will be packed into an RG16UNORM representing an axis, and a 16-bit float stored in the A-channel of the vertex. UVs will use 16-bit normalized floats instead of full 32-bit signed floats. When using this compression mode you must use either vertices, normals, and tangents or only vertices. You cannot use normals without tangents. Importers will automatically enable this compression if they can.
  const ARRAY_FLAG_COMPRESS_ATTRIBUTES = 536870912

  ## Flag used to mark that the surface's vertex, attribute, skin, and index buffers must be created with the storage-buffer usage bit so they can be bound as storage buffers in compute shaders. This is required to write into them from a compute pipeline through the `RID`s returned by `RenderingServer.mesh_surface_get_vertex_buffer_rd_rid` and the matching methods for the attribute, skin, and index buffers. Has no effect on the OpenGL backend, which does not expose `RenderingDevice` `RID`s.
  const ARRAY_FLAG_USE_STORAGE_BUFFER = 1073741824

  ## Blend shapes are normalized.
  const BLEND_SHAPE_MODE_NORMALIZED = 0

  ## Blend shapes are relative to base weight.
  const BLEND_SHAPE_MODE_RELATIVE = 1
