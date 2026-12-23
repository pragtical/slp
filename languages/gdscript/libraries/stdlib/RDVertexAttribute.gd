## Vertex attribute (used by `RenderingDevice`).
class RDVertexAttribute extends RefCounted:

  ## The index of the buffer in the vertex buffer array to bind this vertex attribute. When set to `-1`, it defaults to the index of the attribute.
  var binding: int

  ## The way that this attribute's data is interpreted when sent to a shader.
  var format: int

  ## The rate at which this attribute is pulled from its vertex buffer.
  var frequency: int

  ## The location in the shader that this attribute is bound to.
  var location: int

  ## The number of bytes between the start of the vertex buffer and the first instance of this attribute.
  var offset: int

  ## The number of bytes between the starts of consecutive instances of this attribute.
  var stride: int
