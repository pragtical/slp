## Base class for an XR interface implementation.
class XRInterface extends RefCounted:

  ## If this is an AR interface that requires displaying a camera feed as the background, this method returns the feed ID in the `CameraServer` for this interface.
  func get_camera_feed_id() -> int: pass

  ## Gets an array of offset transforms for each view for tracker `tracker_name`. `tracker_name` must refer to an `XRPositionalTracker` used as a camera. Returns an empty array if this interface is not responsible for this tracker.
  func get_camera_offsets(tracker_name: StringName) -> Transform3D[]: pass

  ## Gets an array of projection matrices for each view for tracker `tracker_name`. `tracker_name` must refer to an `XRPositionalTracker` used as a camera. Returns an empty array if this interface is not responsible for this tracker.
  func get_camera_projections(tracker_name: StringName, aspect: float, near: float, far: float) -> Projection[]: pass

  ## Returns a combination of `Capabilities` flags providing information about the capabilities of this interface.
  func get_capabilities() -> int: pass

  ## Returns the name of this interface (`"OpenXR"`, `"OpenVR"`, `"OpenHMD"`, `"ARKit"`, etc.).
  func get_name() -> StringName: pass

  ## Returns an array of vectors that represent the physical play area mapped to the virtual space around the `XROrigin3D` point. The points form a convex polygon that can be used to react to or visualize the play area. This returns an empty array if this feature is not supported or if the information is not yet available.
  func get_play_area() -> PackedVector3Array: pass

  ## Returns the projection matrix for a view/eye.
  func get_projection_for_view(view: int, aspect: float, near: float, far: float) -> Projection: pass

  ## Returns the resolution at which we should render our intermediate results before things like lens distortion are applied by the VR platform.
  func get_render_target_size() -> Vector2: pass

  ## Returns the an array of supported environment blend modes, see `XRInterface.EnvironmentBlendMode`.
  func get_supported_environment_blend_modes() -> Array: pass

  ## Returns a `Dictionary` with extra system info. Interfaces are expected to return `XRRuntimeName` and `XRRuntimeVersion` providing info about the used XR runtime. Additional entries may be provided specific to an interface.
  func get_system_info() -> Dictionary: pass

  ## If supported, returns the status of our tracking. This will allow you to provide feedback to the user whether there are issues with positional tracking.
  func get_tracking_status() -> int: pass

  ## Returns the transform for a view/eye.
  func get_transform_for_view(view: int, cam_transform: Transform3D) -> Transform3D: pass

  ## Returns the number of views that need to be rendered for this device. 1 for Monoscopic, 2 for Stereoscopic.
  func get_view_count() -> int: pass

  ## Call this to initialize this interface. The first interface that is initialized is identified as the primary interface and it will be used for rendering output.
  func initialize() -> bool: pass

  ## Returns `true` if this interface has been initialized.
  func is_initialized() -> bool: pass

  ## Returns `true` if passthrough is enabled.
  func is_passthrough_enabled() -> bool: pass

  ## Returns `true` if this interface supports passthrough.
  func is_passthrough_supported() -> bool: pass

  ## Sets the active environment blend mode.
  func set_environment_blend_mode(mode: int) -> bool: pass

  ## Sets the active play area mode, will return `false` if the mode can't be used with this interface.
  func set_play_area_mode(mode: int) -> bool: pass

  ## Starts passthrough, will return `false` if passthrough couldn't be started.
  func start_passthrough() -> bool: pass

  ## Stops passthrough.
  func stop_passthrough() -> void: pass

  ## Call this to find out if a given play area mode is supported by this interface.
  func supports_play_area_mode(mode: int) -> bool: pass

  ## Triggers a haptic pulse on a device associated with this interface.
  func trigger_haptic_pulse(action_name: String, tracker_name: StringName, frequency: float, amplitude: float, duration_sec: float, delay_sec: float) -> void: pass

  ## Turns the interface off.
  func uninitialize() -> void: pass

  ## Emitted when the play area is changed. This can be a result of the player resetting the boundary or entering a new play area, the player changing the play area mode, the world scale changing or the player resetting their headset orientation.
  signal play_area_changed(mode: int)

  ## On an AR interface, `true` if anchor detection is enabled.
  var ar_is_anchor_detection_enabled: bool

  ## Specify how XR should blend in the environment. This is specific to certain AR and passthrough devices where camera images are blended in by the XR compositor.
  var environment_blend_mode: int

  ## `true` if this is the primary interface.
  var interface_is_primary: bool

  ## The play area mode for this interface.
  var xr_play_area_mode: int

  ## No XR capabilities.
  const XR_NONE = 0

  ## This interface can work with normal rendering output (non-HMD based AR).
  const XR_MONO = 1

  ## This interface supports stereoscopic rendering.
  const XR_STEREO = 2

  ## This interface supports quad rendering (not yet supported by Godot).
  const XR_QUAD = 4

  ## This interface supports VR.
  const XR_VR = 8

  ## This interface supports AR (video background and real world tracking).
  const XR_AR = 16

  ## This interface outputs to an external device. If the main viewport is used, the on screen output is an unmodified buffer of either the left or right eye (stretched if the viewport size is not changed to the same aspect ratio of `get_render_target_size`). Using a separate viewport node frees up the main viewport for other purposes.
  const XR_EXTERNAL = 32

  ## Tracking is behaving as expected.
  const XR_NORMAL_TRACKING = 0

  ## Tracking is hindered by excessive motion (the player is moving faster than tracking can keep up).
  const XR_EXCESSIVE_MOTION = 1

  ## Tracking is hindered by insufficient features, it's too dark (for camera-based tracking), player is blocked, etc.
  const XR_INSUFFICIENT_FEATURES = 2

  ## We don't know the status of the tracking or this interface does not provide feedback.
  const XR_UNKNOWN_TRACKING = 3

  ## Tracking is not functional (camera not plugged in or obscured, lighthouses turned off, etc.).
  const XR_NOT_TRACKING = 4

  ## Play area mode not set or not available.
  const XR_PLAY_AREA_UNKNOWN = 0

  ## Play area only supports orientation tracking, no positional tracking, area will center around player.
  const XR_PLAY_AREA_3DOF = 1

  ## Player is in seated position, limited positional tracking, fixed guardian around player.
  const XR_PLAY_AREA_SITTING = 2

  ## Player is free to move around, full positional tracking.
  const XR_PLAY_AREA_ROOMSCALE = 3

  ## Same as `XR_PLAY_AREA_ROOMSCALE` but origin point is fixed to the center of the physical space. In this mode, system-level recentering may be disabled, requiring the use of `XRServer.center_on_hmd`.
  const XR_PLAY_AREA_STAGE = 4

  ## Custom play area set by a GDExtension.
  const XR_PLAY_AREA_CUSTOM = 2147483647

  ## Opaque blend mode. This is typically used for VR devices.
  const XR_ENV_BLEND_MODE_OPAQUE = 0

  ## Additive blend mode. This is typically used for AR devices or VR devices with passthrough.
  const XR_ENV_BLEND_MODE_ADDITIVE = 1

  ## Alpha blend mode. This is typically used for AR or VR devices with passthrough capabilities. The alpha channel controls how much of the passthrough is visible. Alpha of 0.0 means the passthrough is visible and this pixel works in ADDITIVE mode. Alpha of 1.0 means that the passthrough is not visible and this pixel works in OPAQUE mode.
  const XR_ENV_BLEND_MODE_ALPHA_BLEND = 2

  ## The texture format is the same as returned by `XRVRS.make_vrs_texture`.
  const XR_VRS_TEXTURE_FORMAT_UNIFIED = 0

  ## The texture format is the same as expected by the Vulkan `VK_KHR_fragment_shading_rate` extension.
  const XR_VRS_TEXTURE_FORMAT_FRAGMENT_SHADING_RATE = 1

  ## The texture format is the same as expected by the Vulkan `VK_EXT_fragment_density_map` extension.
  const XR_VRS_TEXTURE_FORMAT_FRAGMENT_DENSITY_MAP = 2

  ## The texture contains a Metal `rasterizationRateMap`, used for foveated rendering on Apple platforms. It's not a real texture, but instead an opaque wrapper for an `MTLRasterizationRateMap` object.
  const XR_VRS_TEXTURE_FORMAT_RASTERIZATION_RATE_MAP = 3
