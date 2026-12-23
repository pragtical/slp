## This class allows for a RenderData implementation to be made in GDExtension.
class RenderDataExtension extends RenderData:

  ## Implement this in GDExtension to return the `RID` for the implementation's camera attributes object.
  func _get_camera_attributes() -> RID: pass

  ## Implement this in GDExtension to return the `RID` of the implementation's environment object.
  func _get_environment() -> RID: pass

  ## Implement this in GDExtension to return the implementation's `RenderSceneBuffers` object.
  func _get_render_scene_buffers() -> RenderSceneBuffers: pass

  ## Implement this in GDExtension to return the implementation's `RenderSceneDataExtension` object.
  func _get_render_scene_data() -> RenderSceneData: pass
