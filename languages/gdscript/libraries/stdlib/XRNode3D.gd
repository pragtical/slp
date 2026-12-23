## A 3D node that has its position automatically updated by the `XRServer`.
class XRNode3D extends Node3D:

  ## Returns `true` if the `tracker` has current tracking data for the `pose` being tracked.
  func get_has_tracking_data() -> bool: pass

  ## Returns `true` if the `tracker` has been registered and the `pose` is being tracked.
  func get_is_active() -> bool: pass

  ## Returns the `XRPose` containing the current state of the pose being tracked. This gives access to additional properties of this pose.
  func get_pose() -> XRPose: pass

  ## Triggers a haptic pulse on a device associated with this interface.
  func trigger_haptic_pulse(action_name: String, frequency: float, amplitude: float, duration_sec: float, delay_sec: float) -> void: pass

  ## Emitted when the `tracker` starts or stops receiving updated tracking data for the `pose` being tracked. The `tracking` argument indicates whether the tracker is getting updated tracking data.
  signal tracking_changed(tracking: bool)

  ## Overrides `Node.physics_interpolation_mode` on `XRNode3D`. Defaults to `2`.
  var physics_interpolation_mode: int

  ## The name of the pose we're bound to. Which poses a tracker supports is not known during design time.
  var pose: StringName

  ## Enables showing the node when tracking starts, and hiding the node when tracking is lost.
  var show_when_tracked: bool

  ## The name of the tracker we're bound to. Which trackers are available is not known during design time.
  var tracker: StringName
