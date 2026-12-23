## SPIR-V intermediate representation as part of an `RDShaderFile` (used by `RenderingDevice`).
class RDShaderSPIRV extends Resource:

  ## Equivalent to getting one of `bytecode_compute`, `bytecode_fragment`, `bytecode_tesselation_control`, `bytecode_tesselation_evaluation`, `bytecode_vertex`.
  func get_stage_bytecode(stage: int) -> PackedByteArray: pass

  ## Returns the compilation error message for the given shader `stage`. Equivalent to getting one of `compile_error_compute`, `compile_error_fragment`, `compile_error_tesselation_control`, `compile_error_tesselation_evaluation`, `compile_error_vertex`.
  func get_stage_compile_error(stage: int) -> String: pass

  ## Sets the SPIR-V `bytecode` for the given shader `stage`. Equivalent to setting one of `bytecode_compute`, `bytecode_fragment`, `bytecode_tesselation_control`, `bytecode_tesselation_evaluation`, `bytecode_vertex`.
  func set_stage_bytecode(stage: int, bytecode: PackedByteArray) -> void: pass

  ## Sets the compilation error message for the given shader `stage` to `compile_error`. Equivalent to setting one of `compile_error_compute`, `compile_error_fragment`, `compile_error_tesselation_control`, `compile_error_tesselation_evaluation`, `compile_error_vertex`.
  func set_stage_compile_error(stage: int, compile_error: String) -> void: pass

  ## The SPIR-V bytecode for the any hit shader stage.
  var bytecode_any_hit: PackedByteArray

  ## The SPIR-V bytecode for the closest hit shader stage.
  var bytecode_closest_hit: PackedByteArray

  ## The SPIR-V bytecode for the compute shader stage.
  var bytecode_compute: PackedByteArray

  ## The SPIR-V bytecode for the fragment shader stage.
  var bytecode_fragment: PackedByteArray

  ## The SPIR-V bytecode for the intersection shader stage.
  var bytecode_intersection: PackedByteArray

  ## The SPIR-V bytecode for the miss shader stage.
  var bytecode_miss: PackedByteArray

  ## The SPIR-V bytecode for the ray generation shader stage.
  var bytecode_raygen: PackedByteArray

  ## The SPIR-V bytecode for the tessellation control shader stage.
  var bytecode_tesselation_control: PackedByteArray

  ## The SPIR-V bytecode for the tessellation evaluation shader stage.
  var bytecode_tesselation_evaluation: PackedByteArray

  ## The SPIR-V bytecode for the vertex shader stage.
  var bytecode_vertex: PackedByteArray

  ## The compilation error message for the any hit shader stage (set by the SPIR-V compiler and Godot). If empty, shader compilation was successful.
  var compile_error_any_hit: String

  ## The compilation error message for the closest hit shader stage (set by the SPIR-V compiler and Godot). If empty, shader compilation was successful.
  var compile_error_closest_hit: String

  ## The compilation error message for the compute shader stage (set by the SPIR-V compiler and Godot). If empty, shader compilation was successful.
  var compile_error_compute: String

  ## The compilation error message for the fragment shader stage (set by the SPIR-V compiler and Godot). If empty, shader compilation was successful.
  var compile_error_fragment: String

  ## The compilation error message for the intersection shader stage (set by the SPIR-V compiler and Godot). If empty, shader compilation was successful.
  var compile_error_intersection: String

  ## The compilation error message for the miss shader stage (set by the SPIR-V compiler and Godot). If empty, shader compilation was successful.
  var compile_error_miss: String

  ## The compilation error message for the ray generation shader stage (set by the SPIR-V compiler and Godot). If empty, shader compilation was successful.
  var compile_error_raygen: String

  ## The compilation error message for the tessellation control shader stage (set by the SPIR-V compiler and Godot). If empty, shader compilation was successful.
  var compile_error_tesselation_control: String

  ## The compilation error message for the tessellation evaluation shader stage (set by the SPIR-V compiler and Godot). If empty, shader compilation was successful.
  var compile_error_tesselation_evaluation: String

  ## The compilation error message for the vertex shader stage (set by the SPIR-V compiler and Godot). If empty, shader compilation was successful.
  var compile_error_vertex: String
