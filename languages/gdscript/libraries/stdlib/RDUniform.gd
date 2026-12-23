## Shader uniform (used by `RenderingDevice`).
class RDUniform extends RefCounted:

  ## Binds the given id to the uniform. The data associated with the id is then used when the uniform is passed to a shader.
  func add_id(id: RID) -> void: pass

  ## Unbinds all ids currently bound to the uniform.
  func clear_ids() -> void: pass

  ## Returns an array of all ids currently bound to the uniform.
  func get_ids() -> RID[]: pass

  ## The uniform's binding.
  var binding: int

  ## The uniform's data type.
  var uniform_type: int
