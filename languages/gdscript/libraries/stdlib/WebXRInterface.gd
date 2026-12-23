## XR interface using WebXR.
class WebXRInterface extends XRInterface:

  ## Returns display refresh rates supported by the current HMD. Only returned if this feature is supported by the web browser and after the interface has been initialized.
  func get_available_display_refresh_rates() -> Array: pass

  ## Returns the display refresh rate for the current HMD. Not supported on all HMDs and browsers. It may not report an accurate value until after using `set_display_refresh_rate`.
  func get_display_refresh_rate() -> float: pass

  ## Returns the target ray mode for the given `input_source_id`.
  func get_input_source_target_ray_mode(input_source_id: int) -> int: pass

  ## Gets an `XRControllerTracker` for the given `input_source_id`.
  func get_input_source_tracker(input_source_id: int) -> XRControllerTracker: pass

  ## Returns `true` if there is an active input source with the given `input_source_id`.
  func is_input_source_active(input_source_id: int) -> bool: pass

  ## Checks if the given `session_mode` is supported by the user's browser.
  func is_session_supported(session_mode: String) -> void: pass

  ## Sets the display refresh rate for the current HMD. Not supported on all HMDs and browsers. It won't take effect right away until after `display_refresh_rate_changed` is emitted.
  func set_display_refresh_rate(refresh_rate: float) -> void: pass

  ## Emitted after the display's refresh rate has changed.
  signal display_refresh_rate_changed()

  ## Emitted to indicate that the reference space has been reset or reconfigured.
  signal reference_space_reset()

  ## Emitted after one of the input sources has finished its "primary action".
  signal select(input_source_id: int)

  ## Emitted when one of the input sources has finished its "primary action".
  signal selectend(input_source_id: int)

  ## Emitted when one of the input source has started its "primary action".
  signal selectstart(input_source_id: int)

  ## Emitted when the user ends the WebXR session (which can be done using UI from the browser or device).
  signal session_ended()

  ## Emitted by `XRInterface.initialize` if the session fails to start.
  signal session_failed(message: String)

  ## Emitted by `XRInterface.initialize` if the session is successfully started.
  signal session_started()

  ## Emitted by `is_session_supported` to indicate if the given `session_mode` is supported or not.
  signal session_supported(session_mode: String, supported: bool)

  ## Emitted after one of the input sources has finished its "primary squeeze action".
  signal squeeze(input_source_id: int)

  ## Emitted when one of the input sources has finished its "primary squeeze action".
  signal squeezeend(input_source_id: int)

  ## Emitted when one of the input sources has started its "primary squeeze action".
  signal squeezestart(input_source_id: int)

  ## Emitted when `visibility_state` has changed.
  signal visibility_state_changed()

  ## If `true`, the WebXR Layers API won't be used even when the browser supports it.
  var disable_webxr_layers: bool

  ## A comma-separated list of features that were successfully enabled by `XRInterface.initialize` when setting up the WebXR session.
  var enabled_features: String

  ## A comma-separated list of optional features used by `XRInterface.initialize` when setting up the WebXR session.
  var optional_features: String

  ## The reference space type (from the list of requested types set in the `requested_reference_space_types` property), that was ultimately used by `XRInterface.initialize` when setting up the WebXR session.
  var reference_space_type: String

  ## A comma-separated list of reference space types used by `XRInterface.initialize` when setting up the WebXR session.
  var requested_reference_space_types: String

  ## A comma-separated list of required features used by `XRInterface.initialize` when setting up the WebXR session.
  var required_features: String

  ## The session mode used by `XRInterface.initialize` when setting up the WebXR session.
  var session_mode: String

  ## Indicates if the WebXR session's imagery is visible to the user.
  var visibility_state: String

  ## We don't know the target ray mode.
  const TARGET_RAY_MODE_UNKNOWN = 0

  ## Target ray originates at the viewer's eyes and points in the direction they are looking.
  const TARGET_RAY_MODE_GAZE = 1

  ## Target ray from a handheld pointer, most likely a VR touch controller.
  const TARGET_RAY_MODE_TRACKED_POINTER = 2

  ## Target ray from touch screen, mouse or other tactile input device.
  const TARGET_RAY_MODE_SCREEN = 3
