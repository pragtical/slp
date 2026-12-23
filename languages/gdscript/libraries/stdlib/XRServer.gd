## Server for AR and VR features.
class XRServer extends Object:

  ## Registers an `XRInterface` object.
  func add_interface(interface: XRInterface) -> void: pass

  ## Registers a new `XRTracker` that tracks a physical object.
  func add_tracker(tracker: XRTracker) -> void: pass

  ## This is an important function to understand correctly. AR and VR platforms all handle positioning slightly differently.
  func center_on_hmd(rotation_mode: int, keep_height: bool) -> void: pass

  ## Clears the reference frame that was set by previous calls to `center_on_hmd`.
  func clear_reference_frame() -> void: pass

  ## Finds an interface by its `name`. For example, if your project uses capabilities of an AR/VR platform, you can find the interface for that platform by name and initialize it.
  func find_interface(name: String) -> XRInterface: pass

  ## Gets an array of offset transforms for each view for tracker `tracker_name`. `tracker_name` must refer to an `XRPositionalTracker` used as a camera.
  func get_camera_offsets(tracker_name: StringName) -> Transform3D[]: pass

  ## Gets an array of projection matrices for each view for tracker `tracker_name`. `tracker_name` must refer to an `XRPositionalTracker` used as a camera.
  func get_camera_projections(tracker_name: StringName, aspect: float, near: float, far: float) -> Projection[]: pass

  ## Returns the primary interface's transformation.
  func get_hmd_transform() -> Transform3D: pass

  ## Returns the interface registered at the given `idx` index in the list of interfaces.
  func get_interface(idx: int) -> XRInterface: pass

  ## Returns the number of interfaces currently registered with the AR/VR server. If your project supports multiple AR/VR platforms, you can look through the available interface, and either present the user with a selection or simply try to initialize each interface and use the first one that returns `true`.
  func get_interface_count() -> int: pass

  ## Returns a list of available interfaces the ID and name of each interface.
  func get_interfaces() -> Dictionary[]: pass

  ## Returns the reference frame transform. Mostly used internally and exposed for GDExtension build interfaces.
  func get_reference_frame() -> Transform3D: pass

  ## Returns the positional tracker with the given `tracker_name`.
  func get_tracker(tracker_name: StringName) -> XRTracker: pass

  ## Returns a dictionary of trackers for `tracker_types`.
  func get_trackers(tracker_types: int) -> Dictionary: pass

  ## Removes this `interface`.
  func remove_interface(interface: XRInterface) -> void: pass

  ## Removes this `tracker`.
  func remove_tracker(tracker: XRTracker) -> void: pass

  ## Emitted when a new interface has been added.
  signal interface_added(interface_name: StringName)

  ## Emitted when an interface is removed.
  signal interface_removed(interface_name: StringName)

  ## Emitted when the reference frame transform changes.
  signal reference_frame_changed()

  ## Emitted when a new tracker has been added. If you don't use a fixed number of controllers or if you're using `XRAnchor3D`s for an AR solution, it is important to react to this signal to add the appropriate `XRController3D` or `XRAnchor3D` nodes related to this new tracker.
  signal tracker_added(tracker_name: StringName, type: int)

  ## Emitted when a tracker is removed. You should remove any `XRController3D` or `XRAnchor3D` points if applicable. This is not mandatory, the nodes simply become inactive and will be made active again when a new tracker becomes available (i.e. a new controller is switched on that takes the place of the previous one).
  signal tracker_removed(tracker_name: StringName, type: int)

  ## Emitted when an existing tracker has been updated. This can happen if the user switches controllers.
  signal tracker_updated(tracker_name: StringName, type: int)

  ## Emitted when the world origin transform changes.
  signal world_origin_changed()

  ## If set to `true`, the scene will be rendered as if the camera is locked to the `XROrigin3D`.
  var camera_locked_to_origin: bool

  ## The primary `XRInterface` currently bound to the `XRServer`.
  var primary_interface: XRInterface

  ## The current origin of our tracking space in the virtual world. This is used by the renderer to properly position the camera with new tracking data.
  var world_origin: Transform3D

  ## The scale of the game world compared to the real world. By default, most AR/VR platforms assume that 1 game unit corresponds to 1 real world meter.
  var world_scale: float

  ## The tracker tracks the position of an XR camera (HMD, external camera, phone camera for phone based AR).
  const TRACKER_CAMERA = 1

  ## The tracker tracks the location of a controller.
  const TRACKER_CONTROLLER = 2

  ## The tracker tracks the location of a base station.
  const TRACKER_BASESTATION = 4

  ## The tracker tracks the location and size of an AR anchor.
  const TRACKER_ANCHOR = 8

  ## The tracker tracks the location and joints of a hand.
  const TRACKER_HAND = 16

  ## The tracker tracks the location and joints of a body.
  const TRACKER_BODY = 32

  ## The tracker tracks the expressions of a face.
  const TRACKER_FACE = 64

  ## Used internally to filter trackers of any known type.
  const TRACKER_ANY_KNOWN = 127

  ## Used internally if we haven't set the tracker type yet.
  const TRACKER_UNKNOWN = 128

  ## Used internally to select all trackers.
  const TRACKER_ANY = 255

  ## The tracker tracks the location of the player's head. This is usually a location centered between the player's eyes. Note that for handheld AR devices this can be the current location of the device.
  const TRACKER_HEAD = 1

  ## Fully reset the orientation of the HMD. Regardless of what direction the user is looking to in the real world. The user will look dead ahead in the virtual world.
  const RESET_FULL_ROTATION = 0

  ## Resets the orientation but keeps the tilt of the device. So if we're looking down, we keep looking down but heading will be reset.
  const RESET_BUT_KEEP_TILT = 1

  ## Does not reset the orientation of the HMD, only the position of the player gets centered.
  const DONT_RESET_ROTATION = 2
