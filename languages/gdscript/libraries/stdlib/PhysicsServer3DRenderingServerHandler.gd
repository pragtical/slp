## A class used to provide `PhysicsServer3DExtension._soft_body_update_rendering_server` with a rendering handler for soft bodies.
class PhysicsServer3DRenderingServerHandler extends Object:

  ## Called by the `PhysicsServer3D` to set the bounding box for the `SoftBody3D`.
  func _set_aabb(aabb: AABB) -> void: pass

  ## Called by the `PhysicsServer3D` to set the normal for the `SoftBody3D` vertex at the index specified by `vertex_id`.
  func _set_normal(vertex_id: int, normal: Vector3) -> void: pass

  ## Called by the `PhysicsServer3D` to set the position for the `SoftBody3D` vertex at the index specified by `vertex_id`.
  func _set_vertex(vertex_id: int, vertex: Vector3) -> void: pass

  ## Sets the bounding box for the `SoftBody3D`.
  func set_aabb(aabb: AABB) -> void: pass

  ## Sets the normal for the `SoftBody3D` vertex at the index specified by `vertex_id`.
  func set_normal(vertex_id: int, normal: Vector3) -> void: pass

  ## Sets the position for the `SoftBody3D` vertex at the index specified by `vertex_id`.
  func set_vertex(vertex_id: int, vertex: Vector3) -> void: pass
