## Helper tool to access and edit `Mesh` data.
class MeshDataTool extends RefCounted:

  ## Clears all data currently in MeshDataTool.
  func clear() -> void: pass

  ## Adds a new surface to specified `Mesh` with edited data.
  func commit_to_surface(mesh: ArrayMesh, compression_flags: int = 0) -> int: pass

  ## Uses specified surface of given `Mesh` to populate data for MeshDataTool.
  func create_from_surface(mesh: ArrayMesh, surface: int) -> int: pass

  ## Returns the number of edges in this `Mesh`.
  func get_edge_count() -> int: pass

  ## Returns array of faces that touch given edge.
  func get_edge_faces(idx: int) -> PackedInt32Array: pass

  ## Returns meta information assigned to given edge.
  func get_edge_meta(idx: int) -> Variant: pass

  ## Returns the index of the specified `vertex` connected to the edge at index `idx`.
  func get_edge_vertex(idx: int, vertex: int) -> int: pass

  ## Returns the number of faces in this `Mesh`.
  func get_face_count() -> int: pass

  ## Returns the edge associated with the face at index `idx`.
  func get_face_edge(idx: int, edge: int) -> int: pass

  ## Returns the metadata associated with the given face.
  func get_face_meta(idx: int) -> Variant: pass

  ## Calculates and returns the face normal of the given face.
  func get_face_normal(idx: int) -> Vector3: pass

  ## Returns the specified vertex index of the given face.
  func get_face_vertex(idx: int, vertex: int) -> int: pass

  ## Returns the `Mesh`'s format as a combination of the `Mesh.ArrayFormat` flags. For example, a mesh containing both vertices and normals would return a format of `3` because `Mesh.ARRAY_FORMAT_VERTEX` is `1` and `Mesh.ARRAY_FORMAT_NORMAL` is `2`.
  func get_format() -> int: pass

  ## Returns the material assigned to the `Mesh`.
  func get_material() -> Material: pass

  ## Returns the position of the given vertex.
  func get_vertex(idx: int) -> Vector3: pass

  ## Returns the bones of the given vertex.
  func get_vertex_bones(idx: int) -> PackedInt32Array: pass

  ## Returns the color of the given vertex.
  func get_vertex_color(idx: int) -> Color: pass

  ## Returns the total number of vertices in `Mesh`.
  func get_vertex_count() -> int: pass

  ## Returns an array of edges that share the given vertex.
  func get_vertex_edges(idx: int) -> PackedInt32Array: pass

  ## Returns an array of faces that share the given vertex.
  func get_vertex_faces(idx: int) -> PackedInt32Array: pass

  ## Returns the metadata associated with the given vertex.
  func get_vertex_meta(idx: int) -> Variant: pass

  ## Returns the normal of the given vertex.
  func get_vertex_normal(idx: int) -> Vector3: pass

  ## Returns the tangent of the given vertex.
  func get_vertex_tangent(idx: int) -> Plane: pass

  ## Returns the UV of the given vertex.
  func get_vertex_uv(idx: int) -> Vector2: pass

  ## Returns the UV2 of the given vertex.
  func get_vertex_uv2(idx: int) -> Vector2: pass

  ## Returns bone weights of the given vertex.
  func get_vertex_weights(idx: int) -> PackedFloat32Array: pass

  ## Sets the metadata of the given edge.
  func set_edge_meta(idx: int, meta: Variant) -> void: pass

  ## Sets the metadata of the given face.
  func set_face_meta(idx: int, meta: Variant) -> void: pass

  ## Sets the material to be used by newly-constructed `Mesh`.
  func set_material(material: Material) -> void: pass

  ## Sets the position of the given vertex.
  func set_vertex(idx: int, vertex: Vector3) -> void: pass

  ## Sets the bones of the given vertex.
  func set_vertex_bones(idx: int, bones: PackedInt32Array) -> void: pass

  ## Sets the color of the given vertex.
  func set_vertex_color(idx: int, color: Color) -> void: pass

  ## Sets the metadata associated with the given vertex.
  func set_vertex_meta(idx: int, meta: Variant) -> void: pass

  ## Sets the normal of the given vertex.
  func set_vertex_normal(idx: int, normal: Vector3) -> void: pass

  ## Sets the tangent of the given vertex.
  func set_vertex_tangent(idx: int, tangent: Plane) -> void: pass

  ## Sets the UV of the given vertex.
  func set_vertex_uv(idx: int, uv: Vector2) -> void: pass

  ## Sets the UV2 of the given vertex.
  func set_vertex_uv2(idx: int, uv2: Vector2) -> void: pass

  ## Sets the bone weights of the given vertex.
  func set_vertex_weights(idx: int, weights: PackedFloat32Array) -> void: pass
