## Represents the input shader parameter within the visual shader graph.
class VisualShaderNodeInput extends VisualShaderNode:

  ## Returns a translated name of the current constant in the Godot Shader Language. E.g. `"ALBEDO"` if the `input_name` equal to `"albedo"`.
  func get_input_real_name() -> String: pass

  ## Emitted when input is changed via `input_name`.
  signal input_type_changed()

  ## One of the several input constants in lower-case style like: "vertex" (`VERTEX`) or "point_size" (`POINT_SIZE`).
  var input_name: String
