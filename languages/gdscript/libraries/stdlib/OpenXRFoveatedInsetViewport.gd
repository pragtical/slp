## This viewport is used for rendering our foveated inset.
class OpenXRFoveatedInsetViewport extends SubViewport:

  ## Returns the `XRCamera3D` node used for rendering the foveated inset.
  func get_xr_camera3d() -> XRCamera3D: pass

  ## Returns the `XROrigin3D` node used for tracking the foveated inset. Our built-in logic handles positioning this node. It will copy the position and orientation of the `XROrigin3D` node marked as current.
  func get_xr_origin3d() -> XROrigin3D: pass

  ## Overrides `Node.process_priority` on `OpenXRFoveatedInsetViewport`. Defaults to `99999`.
  var process_priority: int

  ## Overrides `SubViewport.render_target_update_mode` on `OpenXRFoveatedInsetViewport`. Defaults to `0`.
  var render_target_update_mode: int
