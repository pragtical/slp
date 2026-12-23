## A material defined by a custom `Shader` program and the values of its shader parameters.
class ShaderMaterial extends Material:

  ## Returns the current value set for this material of a uniform in the shader.
  func get_shader_parameter(param: StringName) -> Variant: pass

  ## Changes the value set for this material of a uniform in the shader.
  func set_shader_parameter(param: StringName, value: Variant) -> void: pass

  ## The `Shader` program used to render this material.
  var shader: Shader
