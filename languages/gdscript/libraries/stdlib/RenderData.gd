## Abstract render data object, holds frame data related to rendering a single frame of a viewport.
class RenderData extends Object:

  ## Returns the `RID` of the camera attributes object in the `RenderingServer` being used to render this viewport.
  func get_camera_attributes() -> RID: pass

  ## Returns the `RID` of the environment object in the `RenderingServer` being used to render this viewport.
  func get_environment() -> RID: pass

  ## Returns the `RenderSceneBuffers` object managing the scene buffers for rendering this viewport.
  func get_render_scene_buffers() -> RenderSceneBuffers: pass

  ## Returns the `RenderSceneData` object managing this frames scene data.
  func get_render_scene_data() -> RenderSceneData: pass
