## This class implements the OpenXR Render Model Extension.
class OpenXRRenderModelExtension extends OpenXRExtensionWrapper:

  ## Returns `true` if OpenXR's render model extension is supported and enabled.
  func is_active() -> bool: pass

  ## Creates a render model object within OpenXR using a render model id.
  func render_model_create(render_model_id: int) -> RID: pass

  ## Destroys a render model object within OpenXR that was previously created with `render_model_create`.
  func render_model_destroy(render_model: RID) -> void: pass

  ## Returns an array of all currently active render models registered with this extension.
  func render_model_get_all() -> RID[]: pass

  ## Returns the number of animatable nodes this render model has.
  func render_model_get_animatable_node_count(render_model: RID) -> int: pass

  ## Returns the name of the given animatable node.
  func render_model_get_animatable_node_name(render_model: RID, index: int) -> String: pass

  ## Returns the current local transform for an animatable node. This is updated every frame.
  func render_model_get_animatable_node_transform(render_model: RID, index: int) -> Transform3D: pass

  ## Returns the tracking confidence of the tracking data for the render model.
  func render_model_get_confidence(render_model: RID) -> int: pass

  ## Returns the root transform of a render model. This is the tracked position relative to our `XROrigin3D` node.
  func render_model_get_root_transform(render_model: RID) -> Transform3D: pass

  ## Returns a list of active subaction paths for this `render_model`.
  func render_model_get_subaction_paths(render_model: RID) -> PackedStringArray: pass

  ## Returns the top level path associated with this `render_model`. If provided this identifies whether the render model is associated with the player's hands or other body part.
  func render_model_get_top_level_path(render_model: RID) -> String: pass

  ## Returns `true` if this animatable node should be visible.
  func render_model_is_animatable_node_visible(render_model: RID, index: int) -> bool: pass

  ## Returns an instance of a subscene that contains all `MeshInstance3D` nodes that allow you to visualize the render model.
  func render_model_new_scene_instance(render_model: RID) -> Node3D: pass

  ## Emitted when a new render model is added.
  signal render_model_added(render_model: RID)

  ## Emitted when a render model is removed.
  signal render_model_removed(render_model: RID)

  ## Emitted when the top level path associated with a render model changed.
  signal render_model_top_level_path_changed(render_model: RID)
