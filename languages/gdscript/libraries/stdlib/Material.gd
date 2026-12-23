## Virtual base class for applying visual properties to an object, such as color and roughness.
class Material extends Resource:

  ## Only exposed for the purpose of overriding. You cannot call this function directly. Used internally to determine if `next_pass` should be shown in the editor or not.
  func _can_do_next_pass() -> bool: pass

  ## Only exposed for the purpose of overriding. You cannot call this function directly. Used internally to determine if `render_priority` should be shown in the editor or not.
  func _can_use_render_priority() -> bool: pass

  ## Only exposed for the purpose of overriding. You cannot call this function directly. Used internally by various editor tools.
  func _get_shader_mode() -> int: pass

  ## Only exposed for the purpose of overriding. You cannot call this function directly. Used internally by various editor tools. Used to access the RID of the `Material`'s `Shader`.
  func _get_shader_rid() -> RID: pass

  ## Creates a placeholder version of this resource (`PlaceholderMaterial`).
  func create_placeholder() -> Resource: pass

  ## Only available when running in the editor. Opens a popup that visualizes the generated shader code, including all variants and internal shader code. See also `Shader.inspect_native_shader_code`.
  func inspect_native_shader_code() -> void: pass

  ## Sets the `Material` to be used for the next pass. This renders the object again using a different material.
  var next_pass: Material

  ## Sets the render priority for objects in 3D scenes. Higher priority objects will be sorted in front of lower priority objects. In other words, all objects with `render_priority` `1` will render on top of all objects with `render_priority` `0`.
  var render_priority: int

  ## Maximum value for the `render_priority` parameter.
  const RENDER_PRIORITY_MAX = 127

  ## Minimum value for the `render_priority` parameter.
  const RENDER_PRIORITY_MIN = -128
