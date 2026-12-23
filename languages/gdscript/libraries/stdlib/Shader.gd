## A shader implemented in the Godot shading language.
class Shader extends Resource:

  ## Returns the texture that is set as default for the specified parameter.
  func get_default_texture_parameter(name: StringName, index: int = 0) -> Texture: pass

  ## Returns the shader mode for the shader.
  func get_mode() -> int: pass

  ## Returns the list of shader uniforms that can be assigned to a `ShaderMaterial`, for use with `ShaderMaterial.set_shader_parameter` and `ShaderMaterial.get_shader_parameter`. The parameters returned are contained in dictionaries in a similar format to the ones returned by `Object.get_property_list`.
  func get_shader_uniform_list(get_groups: bool = false) -> Array: pass

  ## Only available when running in the editor. Opens a popup that visualizes the generated shader code, including all variants and internal shader code. See also `Material.inspect_native_shader_code`.
  func inspect_native_shader_code() -> void: pass

  ## Sets the default texture to be used with a texture uniform. The default is used if a texture is not set in the `ShaderMaterial`.
  func set_default_texture_parameter(name: StringName, texture: Texture, index: int = 0) -> void: pass

  ## Sets the include path for this shader. Used only if the shader does not have a resource path set, for example when created by code.
  func set_include_path(path: String) -> void: pass

  ## Returns the shader's code as the user has written it, not the full generated code used internally.
  var code: String

  ## Mode used to draw all 3D objects.
  const MODE_SPATIAL = 0

  ## Mode used to draw all 2D objects.
  const MODE_CANVAS_ITEM = 1

  ## Mode used to calculate particle information on a per-particle basis. Not used for drawing.
  const MODE_PARTICLES = 2

  ## Mode used for drawing skies. Only works with shaders attached to `Sky` objects.
  const MODE_SKY = 3

  ## Mode used for setting the color and density of volumetric fog effect.
  const MODE_FOG = 4

  ## Mode used for drawing to DrawableTexture resources via blit calls.
  const MODE_TEXTURE_BLIT = 5
