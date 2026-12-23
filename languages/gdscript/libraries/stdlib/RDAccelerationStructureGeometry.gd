## Acceleration structure geometry (used by `RenderingDevice`).
class RDAccelerationStructureGeometry extends RefCounted:

  ## Flags for the geometry.
  var flags: int

  ## Buffer containing vertex indices. If `null`, triangles are non-indexed.
  var index_buffer: RID

  ## Number of indices used by this geometry in `index_buffer`.
  var index_count: int

  ## Byte offset of the first index in `index_buffer`.
  var index_offset: int

  ## Buffer containing vertices.
  var vertex_buffer: RID

  ## Number of vertices used by this geometry in `vertex_buffer`.
  var vertex_count: int

  ## Format of the vertices in `vertex_buffer`.
  var vertex_format: int

  ## Byte offset of the first vertex in `vertex_buffer`.
  var vertex_offset: int

  ## Number of bytes between each vertex in `vertex_buffer`.
  var vertex_stride: int
