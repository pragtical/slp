## Represents a glTF buffer view.
class GLTFBufferView extends Resource:

  ## Creates a new GLTFBufferView instance by parsing the given `Dictionary`.
  static func from_dictionary(dictionary: Dictionary) -> GLTFBufferView: pass

  ## Loads the buffer view data from the buffer referenced by this buffer view in the given `GLTFState`. Interleaved data with a byte stride is not yet supported by this method. The data is returned as a `PackedByteArray`.
  func load_buffer_view_data(state: GLTFState) -> PackedByteArray: pass

  ## Serializes this GLTFBufferView instance into a `Dictionary`.
  func to_dictionary() -> Dictionary: pass

  ## The index of the buffer this buffer view is referencing. If `-1`, this buffer view is not referencing any buffer.
  var buffer: int

  ## The length, in bytes, of this buffer view. If `0`, this buffer view is empty.
  var byte_length: int

  ## The offset, in bytes, from the start of the buffer to the start of this buffer view.
  var byte_offset: int

  ## The stride, in bytes, between interleaved data. If `-1`, this buffer view is not interleaved.
  var byte_stride: int

  ## `true` if the GLTFBufferView's OpenGL GPU buffer type is an `ELEMENT_ARRAY_BUFFER` used for vertex indices (integer constant `34963`). `false` if the buffer type is any other value. See [url=https://github.com/KhronosGroup/glTF-Tutorials/blob/master/gltfTutorial/gltfTutorial_005_BuffersBufferViewsAccessors.md]Buffers, BufferViews, and Accessors[/url] for possible values. This property is set on import and used on export.
  var indices: bool

  ## `true` if the GLTFBufferView's OpenGL GPU buffer type is an `ARRAY_BUFFER` used for vertex attributes (integer constant `34962`). `false` if the buffer type is any other value. See [url=https://github.com/KhronosGroup/glTF-Tutorials/blob/master/gltfTutorial/gltfTutorial_005_BuffersBufferViewsAccessors.md]Buffers, BufferViews, and Accessors[/url] for possible values. This property is set on import and used on export.
  var vertex_attributes: bool
