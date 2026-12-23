## Represents a glTF accessor.
class GLTFAccessor extends Resource:

  ## Creates a new GLTFAccessor instance by parsing the given `Dictionary`.
  static func from_dictionary(dictionary: Dictionary) -> GLTFAccessor: pass

  ## Serializes this GLTFAccessor instance into a `Dictionary`.
  func to_dictionary() -> Dictionary: pass

  ## The glTF accessor type, as an enum.
  var accessor_type: int

  ## The index of the buffer view this accessor is referencing. If `-1`, this accessor is not referencing any buffer view.
  var buffer_view: int

  ## The offset relative to the start of the buffer view in bytes.
  var byte_offset: int

  ## The glTF component type as an enum. See `GLTFComponentType` for possible values. Within the core glTF specification, a value of 5125 or "UNSIGNED_INT" must not be used for any accessor that is not referenced by mesh.primitive.indices.
  var component_type: int

  ## The number of elements referenced by this accessor.
  var count: int

  ## Maximum value of each component in this accessor.
  var max: PackedFloat64Array

  ## Minimum value of each component in this accessor.
  var min: PackedFloat64Array

  ## Specifies whether integer data values are normalized before usage.
  var normalized: bool

  ## Number of deviating accessor values stored in the sparse array.
  var sparse_count: int

  ## The index of the buffer view with sparse indices. The referenced buffer view MUST NOT have its target or byteStride properties defined. The buffer view and the optional byteOffset MUST be aligned to the componentType byte length.
  var sparse_indices_buffer_view: int

  ## The offset relative to the start of the buffer view in bytes.
  var sparse_indices_byte_offset: int

  ## The indices component data type as an enum. Possible values are 5121 for "UNSIGNED_BYTE", 5123 for "UNSIGNED_SHORT", and 5125 for "UNSIGNED_INT".
  var sparse_indices_component_type: int

  ## The index of the bufferView with sparse values. The referenced buffer view MUST NOT have its target or byteStride properties defined.
  var sparse_values_buffer_view: int

  ## The offset relative to the start of the bufferView in bytes.
  var sparse_values_byte_offset: int

  ## The glTF accessor type, as an `int`. Possible values are `0` for "SCALAR", `1` for "VEC2", `2` for "VEC3", `3` for "VEC4", `4` for "MAT2", `5` for "MAT3", and `6` for "MAT4".
  var type: int

  ## Accessor type "SCALAR". For the glTF object model, this can be used to map to a single float, int, or bool value, or a float array.
  const TYPE_SCALAR = 0

  ## Accessor type "VEC2". For the glTF object model, this maps to "float2", represented in the glTF JSON as an array of two floats.
  const TYPE_VEC2 = 1

  ## Accessor type "VEC3". For the glTF object model, this maps to "float3", represented in the glTF JSON as an array of three floats.
  const TYPE_VEC3 = 2

  ## Accessor type "VEC4". For the glTF object model, this maps to "float4", represented in the glTF JSON as an array of four floats.
  const TYPE_VEC4 = 3

  ## Accessor type "MAT2". For the glTF object model, this maps to "float2x2", represented in the glTF JSON as an array of four floats.
  const TYPE_MAT2 = 4

  ## Accessor type "MAT3". For the glTF object model, this maps to "float3x3", represented in the glTF JSON as an array of nine floats.
  const TYPE_MAT3 = 5

  ## Accessor type "MAT4". For the glTF object model, this maps to "float4x4", represented in the glTF JSON as an array of sixteen floats.
  const TYPE_MAT4 = 6

  ## Component type "NONE". This is not a valid component type, and is used to indicate that the component type is not set.
  const COMPONENT_TYPE_NONE = 0

  ## Component type "BYTE". The value is `0x1400` which comes from OpenGL. This indicates data is stored in 1-byte or 8-bit signed integers. This is a core part of the glTF specification.
  const COMPONENT_TYPE_SIGNED_BYTE = 5120

  ## Component type "UNSIGNED_BYTE". The value is `0x1401` which comes from OpenGL. This indicates data is stored in 1-byte or 8-bit unsigned integers. This is a core part of the glTF specification.
  const COMPONENT_TYPE_UNSIGNED_BYTE = 5121

  ## Component type "SHORT". The value is `0x1402` which comes from OpenGL. This indicates data is stored in 2-byte or 16-bit signed integers. This is a core part of the glTF specification.
  const COMPONENT_TYPE_SIGNED_SHORT = 5122

  ## Component type "UNSIGNED_SHORT". The value is `0x1403` which comes from OpenGL. This indicates data is stored in 2-byte or 16-bit unsigned integers. This is a core part of the glTF specification.
  const COMPONENT_TYPE_UNSIGNED_SHORT = 5123

  ## Component type "INT". The value is `0x1404` which comes from OpenGL. This indicates data is stored in 4-byte or 32-bit signed integers. This is NOT a core part of the glTF specification, and may not be supported by all glTF importers. May be used by some extensions including `KHR_interactivity`.
  const COMPONENT_TYPE_SIGNED_INT = 5124

  ## Component type "UNSIGNED_INT". The value is `0x1405` which comes from OpenGL. This indicates data is stored in 4-byte or 32-bit unsigned integers. This is a core part of the glTF specification.
  const COMPONENT_TYPE_UNSIGNED_INT = 5125

  ## Component type "FLOAT". The value is `0x1406` which comes from OpenGL. This indicates data is stored in 4-byte or 32-bit floating-point numbers. This is a core part of the glTF specification.
  const COMPONENT_TYPE_SINGLE_FLOAT = 5126

  ## Component type "DOUBLE". The value is `0x140A` which comes from OpenGL. This indicates data is stored in 8-byte or 64-bit floating-point numbers. This is NOT a core part of the glTF specification, and may not be supported by all glTF importers. May be used by some extensions including `KHR_interactivity`.
  const COMPONENT_TYPE_DOUBLE_FLOAT = 5130

  ## Component type "HALF_FLOAT". The value is `0x140B` which comes from OpenGL. This indicates data is stored in 2-byte or 16-bit floating-point numbers. This is NOT a core part of the glTF specification, and may not be supported by all glTF importers. May be used by some extensions including `KHR_interactivity`.
  const COMPONENT_TYPE_HALF_FLOAT = 5131

  ## Component type "LONG". The value is `0x140E` which comes from OpenGL. This indicates data is stored in 8-byte or 64-bit signed integers. This is NOT a core part of the glTF specification, and may not be supported by all glTF importers. May be used by some extensions including `KHR_interactivity`.
  const COMPONENT_TYPE_SIGNED_LONG = 5134

  ## Component type "UNSIGNED_LONG". The value is `0x140F` which comes from OpenGL. This indicates data is stored in 8-byte or 64-bit unsigned integers. This is NOT a core part of the glTF specification, and may not be supported by all glTF importers. May be used by some extensions including `KHR_interactivity`.
  const COMPONENT_TYPE_UNSIGNED_LONG = 5135
