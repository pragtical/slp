## Base class for XR interface extensions (plugins).
class XRInterfaceExtension extends XRInterface:

  ## Called if interface is active and queues have been submitted.
  func _end_frame() -> void: pass

  ## Return `true` if anchor detection is enabled for this interface.
  func _get_anchor_detection_is_enabled() -> bool: pass

  ## Returns the camera feed ID for the `CameraFeed` registered with the `CameraServer` that should be presented as the background on an AR capable device (if applicable).
  func _get_camera_feed_id() -> int: pass

  ## Gets an array of offset transforms for each view for tracker `tracker_name`. `tracker_name` must refer to an `XRPositionalTracker` used as a camera. Returns an empty array if this interface is not responsible for this tracker.
  func _get_camera_offsets(tracker_name: StringName) -> Transform3D[]: pass

  ## Gets an array of projection matrices for each view for tracker `tracker_name`. `tracker_name` must refer to an `XRPositionalTracker` used as a camera. Returns an empty array if this interface is not responsible for this tracker.
  func _get_camera_projections(tracker_name: StringName, aspect: float, z_near: float, z_far: float) -> Projection[]: pass

  ## Returns the `Transform3D` that positions the `XRCamera3D` in the world.
  func _get_camera_transform() -> Transform3D: pass

  ## Returns the capabilities of this interface.
  func _get_capabilities() -> int: pass

  ## Return color texture into which to render (if applicable).
  func _get_color_texture() -> RID: pass

  ## Return depth texture into which to render (if applicable).
  func _get_depth_texture() -> RID: pass

  ## Returns the name of this interface.
  func _get_name() -> StringName: pass

  ## Returns a `PackedVector3Array` that represents the play areas boundaries (if applicable).
  func _get_play_area() -> PackedVector3Array: pass

  ## Returns the play area mode that sets up our play area.
  func _get_play_area_mode() -> int: pass

  ## Returns the projection matrix for the given view as a `PackedFloat64Array`.
  func _get_projection_for_view(view: int, aspect: float, z_near: float, z_far: float) -> PackedFloat64Array: pass

  ## Returns the size of our render target for this interface, this overrides the size of the `Viewport` marked as the xr viewport.
  func _get_render_target_size() -> Vector2: pass

  ## Returns a `PackedStringArray` with pose names configured by this interface. Note that user configuration can override this list.
  func _get_suggested_pose_names(tracker_name: StringName) -> PackedStringArray: pass

  ## Returns a `PackedStringArray` with tracker names configured by this interface. Note that user configuration can override this list.
  func _get_suggested_tracker_names() -> PackedStringArray: pass

  ## Returns a `Dictionary` with system information related to this interface.
  func _get_system_info() -> Dictionary: pass

  ## Returns the current status of our tracking.
  func _get_tracking_status() -> int: pass

  ## Returns a `Transform3D` for a given view.
  func _get_transform_for_view(view: int, cam_transform: Transform3D) -> Transform3D: pass

  ## Return velocity texture into which to render (if applicable).
  func _get_velocity_texture() -> RID: pass

  ## Returns the number of views this interface requires, 1 for mono, 2 for stereoscopic.
  func _get_view_count() -> int: pass
  ## Return the vrs texture requested by Godot from this `XRInterfaceExtension` implementation.
  func _get_vrs_texture() -> RID: pass

  ## Returns the format of the texture returned by `_get_vrs_texture`.
  func _get_vrs_texture_format() -> int: pass

  ## Initializes the interface, returns `true` on success.
  func _initialize() -> bool: pass

  ## Returns `true` if this interface has been initialized.
  func _is_initialized() -> bool: pass

  ## Called after the XR `Viewport` draw logic has completed.
  func _post_draw_viewport(render_target: RID, screen_rect: Rect2) -> void: pass

  ## Called if this is our primary `XRInterfaceExtension` before we start processing a `Viewport` for every active XR `Viewport`, returns `true` if that viewport should be rendered. An XR interface may return `false` if the user has taken off their headset and we can pause rendering.
  func _pre_draw_viewport(render_target: RID) -> bool: pass

  ## Called if this `XRInterfaceExtension` is active before rendering starts. Most XR interfaces will sync tracking at this point in time.
  func _pre_render() -> void: pass

  ## Called if this `XRInterfaceExtension` is active before our physics and game process is called. Most XR interfaces will update its `XRPositionalTracker`s at this point in time.
  func _process() -> void: pass

  ## Enables anchor detection on this interface if supported.
  func _set_anchor_detection_is_enabled(enabled: bool) -> void: pass

  ## Set the play area mode for this interface.
  func _set_play_area_mode(mode: int) -> bool: pass

  ## Returns `true` if this interface supports this play area mode.
  func _supports_play_area_mode(mode: int) -> bool: pass

  ## Triggers a haptic pulse to be emitted on the specified tracker.
  func _trigger_haptic_pulse(action_name: String, tracker_name: StringName, frequency: float, amplitude: float, duration_sec: float, delay_sec: float) -> void: pass

  ## Uninitialize the interface.
  func _uninitialize() -> void: pass

  ## Blits our render results to screen optionally applying lens distortion. This can only be called while processing `_commit_views`.
  func add_blit(render_target: RID, src_rect: Rect2, dst_rect: Rect2i, use_layer: bool, layer: int, apply_lens_distortion: bool, eye_center: Vector2, k1: float, k2: float, upscale: float, aspect_ratio: float) -> void: pass
  ## Engine callback for get color texture in `XRInterfaceExtension`. Provide the result as `RID`.
  func get_color_texture() -> RID: pass
  ## Engine callback for get depth texture in `XRInterfaceExtension`. Provide the result as `RID`.
  func get_depth_texture() -> RID: pass

  ## Returns a valid `RID` for a texture to which we should render the current frame if supported by the interface.
  func get_render_target_texture(render_target: RID) -> RID: pass
  ## Engine callback for get velocity texture in `XRInterfaceExtension`. Provide the result as `RID`.
  func get_velocity_texture() -> RID: pass
