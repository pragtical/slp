## This node will display an OpenXR render model.
class OpenXRRenderModel extends Node3D:

  ## Returns the top level path related to this render model.
  func get_top_level_path() -> String: pass

  ## Emitted when the top level path of this render model has changed.
  signal render_model_top_level_path_changed()

  ## The render model RID for the render model to load, as returned by `OpenXRRenderModelExtension.render_model_create` or `OpenXRRenderModelExtension.render_model_get_all`.
  var render_model: RID
