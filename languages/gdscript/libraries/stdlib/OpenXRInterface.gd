## Our OpenXR interface.
class OpenXRInterface extends XRInterface:

  ## Returns a list of action sets registered with Godot (loaded from the action map at runtime).
  func get_action_sets() -> Array: pass

  ## Gets the active view configuration.
  func get_active_view_configuration() -> int: pass

  ## Returns a list of display refresh rates supported by the current HMD. Only returned if this feature is supported by the OpenXR runtime and after the interface has been initialized.
  func get_available_display_refresh_rates() -> Array: pass

  ## If handtracking is enabled, returns the angular velocity of a joint (`joint`) of a hand (`hand`) as provided by OpenXR. This is relative to `XROrigin3D`!
  func get_hand_joint_angular_velocity(hand: int, joint: int) -> Vector3: pass

  ## If handtracking is enabled, returns flags that inform us of the validity of the tracking data.
  func get_hand_joint_flags(hand: int, joint: int) -> int: pass

  ## If handtracking is enabled, returns the linear velocity of a joint (`joint`) of a hand (`hand`) as provided by OpenXR. This is relative to `XROrigin3D` without worldscale applied!
  func get_hand_joint_linear_velocity(hand: int, joint: int) -> Vector3: pass

  ## If handtracking is enabled, returns the position of a joint (`joint`) of a hand (`hand`) as provided by OpenXR. This is relative to `XROrigin3D` without worldscale applied!
  func get_hand_joint_position(hand: int, joint: int) -> Vector3: pass

  ## If handtracking is enabled, returns the radius of a joint (`joint`) of a hand (`hand`) as provided by OpenXR. This is without worldscale applied!
  func get_hand_joint_radius(hand: int, joint: int) -> float: pass

  ## If handtracking is enabled, returns the rotation of a joint (`joint`) of a hand (`hand`) as provided by OpenXR.
  func get_hand_joint_rotation(hand: int, joint: int) -> Quaternion: pass

  ## If handtracking is enabled and hand tracking source is supported, gets the source of the hand tracking data for `hand`.
  func get_hand_tracking_source(hand: int) -> int: pass

  ## If handtracking is enabled and motion range is supported, gets the currently configured motion range for `hand`.
  func get_motion_range(hand: int) -> int: pass

  ## Returns the recommended render target size from the OpenXR runtime.
  func get_recommended_target_size() -> Vector2: pass

  ## Returns the current state of our OpenXR session.
  func get_session_state() -> int: pass

  ## Returns `true` if the given action set is active.
  func is_action_set_active(name: String) -> bool: pass

  ## Returns the capabilities of the eye gaze interaction extension.
  func is_eye_gaze_interaction_supported() -> bool: pass

  ## Returns `true` if OpenXR's foveation extension is supported. The interface must be initialized before this returns a valid value.
  func is_foveation_supported() -> bool: pass

  ## Returns `true` if OpenXR's hand interaction profile is supported and enabled.
  func is_hand_interaction_supported() -> bool: pass

  ## Returns `true` if OpenXR's hand tracking is supported and enabled.
  func is_hand_tracking_supported() -> bool: pass

  ## Returns `true` if OpenXR's user presence extension is supported and enabled.
  func is_user_presence_supported() -> bool: pass

  ## Returns `true` if system has detected the presence of a user in the XR experience.
  func is_user_present() -> bool: pass

  ## Sets the given action set as active or inactive.
  func set_action_set_active(name: String, active: bool) -> void: pass

  ## Sets the CPU performance level of the OpenXR device.
  func set_cpu_level(level: int) -> void: pass

  ## Sets the GPU performance level of the OpenXR device.
  func set_gpu_level(level: int) -> void: pass

  ## If handtracking is enabled and motion range is supported, sets the currently configured motion range for `hand` to `motion_range`.
  func set_motion_range(hand: int, motion_range: int) -> void: pass

  ## Informs the device CPU performance level has changed in the specified subdomain.
  signal cpu_level_changed(sub_domain: int, from_level: int, to_level: int)

  ## Informs the device GPU performance level has changed in the specified subdomain.
  signal gpu_level_changed(sub_domain: int, from_level: int, to_level: int)

  ## Informs our OpenXR instance is exiting.
  signal instance_exiting()

  ## Informs the user queued a recenter of the player position.
  signal pose_recentered()

  ## Informs the user the HMD refresh rate has changed.
  signal refresh_rate_changed(refresh_rate: float)

  ## Informs our OpenXR session has been started.
  signal session_begun()

  ## Informs our OpenXR session now has focus, for example output is sent to the HMD and we're receiving XR input.
  signal session_focussed()

  ## Informs our OpenXR session is in the process of being lost.
  signal session_loss_pending()

  ## Informs our OpenXR session is stopping.
  signal session_stopping()

  ## Informs our OpenXR session has been synchronized.
  signal session_synchronized()

  ## Informs our OpenXR session is now visible, for example output is sent to the HMD but we don't receive XR input.
  signal session_visible()

  ## Signal emitted when the user presence value changes.
  signal user_presence_changed(is_user_present: bool)

  ## The display refresh rate for the current HMD. Only functional if this feature is supported by the OpenXR runtime and after the interface has been initialized.
  var display_refresh_rate: float

  ## If `true`, enables dynamic foveation adjustment. The interface must be initialized before this is accessible. If enabled, foveation will automatically be adjusted between low and `foveation_level`.
  var foveation_dynamic: bool

  ## The foveation level, from `0` (off) to `3` (high). The interface must be initialized before this is accessible.
  var foveation_level: int

  ## If `true`, enables subsampled images with foveation, which can provide a performance boost on Vulkan.
  var foveation_with_subsampled_images: bool

  ## The render size multiplier for the current HMD. Must be set before the interface has been initialized.
  var render_target_size_multiplier: float

  ## The minimum radius around the focal point where full quality is guaranteed if VRS is used as a percentage of screen size.
  var vrs_min_radius: float

  ## The strength used to calculate the VRS density map. The greater this value, the more noticeable VRS is. This improves performance at the cost of quality.
  var vrs_strength: float

  ## The state of the session is unknown, we haven't tried setting up OpenXR yet.
  const SESSION_STATE_UNKNOWN = 0

  ## The initial state after the OpenXR session is created or after the session is destroyed.
  const SESSION_STATE_IDLE = 1

  ## OpenXR is ready to begin our session. `session_begun` is emitted when we change to this state.
  const SESSION_STATE_READY = 2

  ## The application has synched its frame loop with the runtime but we're not rendering anything. `session_synchronized` is emitted when we change to this state.
  const SESSION_STATE_SYNCHRONIZED = 3

  ## The application has synched its frame loop with the runtime and we're rendering output to the user, however we receive no user input. `session_visible` is emitted when we change to this state.
  const SESSION_STATE_VISIBLE = 4

  ## The application has synched its frame loop with the runtime, we're rendering output to the user and we're receiving XR input. `session_focussed` is emitted when we change to this state.
  const SESSION_STATE_FOCUSED = 5

  ## Our session is being stopped. `session_stopping` is emitted when we change to this state.
  const SESSION_STATE_STOPPING = 6

  ## The session is about to be lost. `session_loss_pending` is emitted when we change to this state.
  const SESSION_STATE_LOSS_PENDING = 7

  ## The OpenXR instance is about to be destroyed and we're exiting. `instance_exiting` is emitted when we change to this state.
  const SESSION_STATE_EXITING = 8

  ## Our XR output configuration is monoscopic.
  const VIEW_CONFIGURATION_MONO = 0

  ## Our XR output configuration is stereoscopic.
  const VIEW_CONFIGURATION_STEREO = 1

  ## Our XR output configuration is stereoscopic with an additional foveated inset render.
  const VIEW_CONFIGURATION_STEREO_WITH_INSET = 2

  ## Our XR output configuration has not yet been determined.
  const VIEW_CONFIGURATION_UNSET = 254

  ## Our XR output configuration is unknown.
  const VIEW_CONFIGURATION_UNKNOWN = 255

  ## Left hand.
  const HAND_LEFT = 0

  ## Right hand.
  const HAND_RIGHT = 1

  ## Maximum value for the hand enum.
  const HAND_MAX = 2

  ## Full hand range, if user closes their hands, we make a full fist.
  const HAND_MOTION_RANGE_UNOBSTRUCTED = 0

  ## Conform to controller, if user closes their hands, the tracked data conforms to the shape of the controller.
  const HAND_MOTION_RANGE_CONFORM_TO_CONTROLLER = 1

  ## Maximum value for the motion range enum.
  const HAND_MOTION_RANGE_MAX = 2

  ## The source of hand tracking data is unknown (the extension is likely unsupported).
  const HAND_TRACKED_SOURCE_UNKNOWN = 0

  ## The source of hand tracking is unobstructed, this means that an accurate method of hand tracking is used, e.g. optical hand tracking, data gloves, etc.
  const HAND_TRACKED_SOURCE_UNOBSTRUCTED = 1

  ## The source of hand tracking is a controller, bone positions are inferred from controller inputs.
  const HAND_TRACKED_SOURCE_CONTROLLER = 2

  ## Represents the size of the `HandTrackedSource` enum.
  const HAND_TRACKED_SOURCE_MAX = 3

  ## Palm joint.
  const HAND_JOINT_PALM = 0

  ## Wrist joint.
  const HAND_JOINT_WRIST = 1

  ## Thumb metacarpal joint.
  const HAND_JOINT_THUMB_METACARPAL = 2

  ## Thumb proximal joint.
  const HAND_JOINT_THUMB_PROXIMAL = 3

  ## Thumb distal joint.
  const HAND_JOINT_THUMB_DISTAL = 4

  ## Thumb tip joint.
  const HAND_JOINT_THUMB_TIP = 5

  ## Index finger metacarpal joint.
  const HAND_JOINT_INDEX_METACARPAL = 6

  ## Index finger phalanx proximal joint.
  const HAND_JOINT_INDEX_PROXIMAL = 7

  ## Index finger phalanx intermediate joint.
  const HAND_JOINT_INDEX_INTERMEDIATE = 8

  ## Index finger phalanx distal joint.
  const HAND_JOINT_INDEX_DISTAL = 9

  ## Index finger tip joint.
  const HAND_JOINT_INDEX_TIP = 10

  ## Middle finger metacarpal joint.
  const HAND_JOINT_MIDDLE_METACARPAL = 11

  ## Middle finger phalanx proximal joint.
  const HAND_JOINT_MIDDLE_PROXIMAL = 12

  ## Middle finger phalanx intermediate joint.
  const HAND_JOINT_MIDDLE_INTERMEDIATE = 13

  ## Middle finger phalanx distal joint.
  const HAND_JOINT_MIDDLE_DISTAL = 14

  ## Middle finger tip joint.
  const HAND_JOINT_MIDDLE_TIP = 15

  ## Ring finger metacarpal joint.
  const HAND_JOINT_RING_METACARPAL = 16

  ## Ring finger phalanx proximal joint.
  const HAND_JOINT_RING_PROXIMAL = 17

  ## Ring finger phalanx intermediate joint.
  const HAND_JOINT_RING_INTERMEDIATE = 18

  ## Ring finger phalanx distal joint.
  const HAND_JOINT_RING_DISTAL = 19

  ## Ring finger tip joint.
  const HAND_JOINT_RING_TIP = 20

  ## Pinky finger metacarpal joint.
  const HAND_JOINT_LITTLE_METACARPAL = 21

  ## Pinky finger phalanx proximal joint.
  const HAND_JOINT_LITTLE_PROXIMAL = 22

  ## Pinky finger phalanx intermediate joint.
  const HAND_JOINT_LITTLE_INTERMEDIATE = 23

  ## Pinky finger phalanx distal joint.
  const HAND_JOINT_LITTLE_DISTAL = 24

  ## Pinky finger tip joint.
  const HAND_JOINT_LITTLE_TIP = 25

  ## Represents the size of the `HandJoints` enum.
  const HAND_JOINT_MAX = 26

  ## The application has entered a non-XR section (head-locked / static screen), during which power savings are to be prioritized.
  const PERF_SETTINGS_LEVEL_POWER_SAVINGS = 0

  ## The application has entered a low and stable complexity section, during which reducing power is more important than occasional late rendering frames.
  const PERF_SETTINGS_LEVEL_SUSTAINED_LOW = 1

  ## The application has entered a high or dynamic complexity section, during which the XR Runtime strives for consistent XR compositing and frame rendering within a thermally sustainable range.
  const PERF_SETTINGS_LEVEL_SUSTAINED_HIGH = 2

  ## The application has entered a section with very high complexity, during which the XR Runtime is allowed to step up beyond the thermally sustainable range.
  const PERF_SETTINGS_LEVEL_BOOST = 3

  ## The compositing performance within the runtime has reached a new level.
  const PERF_SETTINGS_SUB_DOMAIN_COMPOSITING = 0

  ## The application rendering performance has reached a new level.
  const PERF_SETTINGS_SUB_DOMAIN_RENDERING = 1

  ## The temperature of the device has reached a new level.
  const PERF_SETTINGS_SUB_DOMAIN_THERMAL = 2

  ## The sub-domain has reached a level where no further actions other than currently applied are necessary.
  const PERF_SETTINGS_NOTIF_LEVEL_NORMAL = 0

  ## The sub-domain has reached an early warning level where the application should start proactive mitigation actions.
  const PERF_SETTINGS_NOTIF_LEVEL_WARNING = 1

  ## The sub-domain has reached a critical level where the application should start drastic mitigation actions.
  const PERF_SETTINGS_NOTIF_LEVEL_IMPAIRED = 2

  ## No flags are set.
  const HAND_JOINT_NONE = 0

  ## If set, the orientation data is valid, otherwise, the orientation data is unreliable and should not be used.
  const HAND_JOINT_ORIENTATION_VALID = 1

  ## If set, the orientation data comes from tracking data, otherwise, the orientation data contains predicted data.
  const HAND_JOINT_ORIENTATION_TRACKED = 2

  ## If set, the positional data is valid, otherwise, the positional data is unreliable and should not be used.
  const HAND_JOINT_POSITION_VALID = 4

  ## If set, the positional data comes from tracking data, otherwise, the positional data contains predicted data.
  const HAND_JOINT_POSITION_TRACKED = 8

  ## If set, our linear velocity data is valid, otherwise, the linear velocity data is unreliable and should not be used.
  const HAND_JOINT_LINEAR_VELOCITY_VALID = 16

  ## If set, our angular velocity data is valid, otherwise, the angular velocity data is unreliable and should not be used.
  const HAND_JOINT_ANGULAR_VELOCITY_VALID = 32
