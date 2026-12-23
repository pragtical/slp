## Shader source code (used by `RenderingDevice`).
class RDShaderSource extends RefCounted:

  ## Returns source code for the specified shader `stage`. Equivalent to getting one of `source_compute`, `source_fragment`, `source_tesselation_control`, `source_tesselation_evaluation` or `source_vertex`.
  func get_stage_source(stage: int) -> String: pass

  ## Sets `source` code for the specified shader `stage`. Equivalent to setting one of `source_compute`, `source_fragment`, `source_tesselation_control`, `source_tesselation_evaluation` or `source_vertex`.
  func set_stage_source(stage: int, source: String) -> void: pass

  ## The language the shader is written in.
  var language: int

  ## Source code for the shader's any hit stage.
  var source_any_hit: String

  ## Source code for the shader's closest hit stage.
  var source_closest_hit: String

  ## Source code for the shader's compute stage.
  var source_compute: String

  ## Source code for the shader's fragment stage.
  var source_fragment: String

  ## Source code for the shader's intersection stage.
  var source_intersection: String

  ## Source code for the shader's miss stage.
  var source_miss: String

  ## Source code for the shader's ray generation stage.
  var source_raygen: String

  ## Source code for the shader's tessellation control stage.
  var source_tesselation_control: String

  ## Source code for the shader's tessellation evaluation stage.
  var source_tesselation_evaluation: String

  ## Source code for the shader's vertex stage.
  var source_vertex: String
