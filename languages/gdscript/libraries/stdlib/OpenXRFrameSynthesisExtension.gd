## The OpenXR Frame synthesis extension allows for advanced reprojection at low(er) framerates.
class OpenXRFrameSynthesisExtension extends OpenXRExtensionWrapper:

  ## Returns `true` if frame synthesis is enabled in the project settings and the current XR runtime supports frame synthesis. The value returned will only be valid once OpenXR has been initialized.
  func is_available() -> bool: pass

  ## Queues the next frame to be skipped when supplying motion vector and depth data. Call this after teleporting your player or a similar action has moved the player to prevent incorrect reprojection results due to this movement.
  func skip_next_frame() -> void: pass

  ## Enable frame synthesis. When `true` motion vector and depth data is provided to the XR runtime.
  var enabled: bool

  ## If `true` this informs the XR runtime we will be providing frames at a greatly reduced rate. Enable this when you expect your application to run at low framerates and wish to inject multiple reprojected frames.
  var relax_frame_interval: bool
