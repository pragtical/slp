## Compiled shader file in SPIR-V form (used by `RenderingDevice`). Not to be confused with Godot's own `Shader`.
class RDShaderFile extends Resource:

  ## Returns the SPIR-V intermediate representation for the specified shader `version`.
  func get_spirv(version: StringName = &"") -> RDShaderSPIRV: pass

  ## Returns the list of compiled versions for this shader.
  func get_version_list() -> StringName[]: pass

  ## Sets the SPIR-V `bytecode` that will be compiled for the specified `version`.
  func set_bytecode(bytecode: RDShaderSPIRV, version: StringName = &"") -> void: pass

  ## The base compilation error message, which indicates errors not related to a specific shader stage if non-empty. If empty, shader compilation is not necessarily successful (check `RDShaderSPIRV`'s error message members).
  var base_error: String
