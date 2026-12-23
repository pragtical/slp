## Makes the OpenXR API available for GDExtension.
class OpenXRAPIExtension extends RefCounted:

  ## Returns the corresponding `XrAction` OpenXR handle for the given action RID.
  func action_get_handle(action: RID) -> int: pass

  ## Begins a new debug label region, this label will be reported in debug messages for any calls following this until `end_debug_label_region` is called. Debug labels can be stacked.
  func begin_debug_label_region(label_name: String) -> void: pass

  ## Returns `true` if OpenXR is initialized for rendering with an XR viewport.
  func can_render() -> bool: pass

  ## Marks the end of a debug label region. Removes the latest debug label region added by calling `begin_debug_label_region`.
  func end_debug_label_region() -> void: pass

  ## Returns the `RID` corresponding to an `Action` of a matching name, optionally limited to a specified action set.
  func find_action(name: String, action_set: RID) -> RID: pass

  ## Returns an error string for the given [url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrResult.html]XrResult[/url].
  func get_error_string(result: int) -> String: pass

  ## Returns the corresponding `XRHandTrackerEXT` handle for the given hand index value.
  func get_hand_tracker(hand_index: int) -> int: pass

  ## Returns the [url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrInstance.html]XrInstance[/url] created during the initialization of the OpenXR API.
  func get_instance() -> int: pass

  ## Returns the function pointer of the OpenXR function with the specified name, cast to an integer. If the function with the given name does not exist, the method returns `0`.
  func get_instance_proc_addr(name: String) -> int: pass

  ## Returns the predicted display timing for the next frame.
  func get_next_frame_time() -> int: pass

  ## Returns the version of OpenXR that was initialized. Only valid after the OpenXR instance has been created. See [url=https://registry.khronos.org/OpenXR/specs/1.1/html/xrspec.html#XR_MAKE_VERSION]XR_MAKE_VERSION[/url] for how the version is calculated.
  func get_openxr_version() -> int: pass

  ## Returns the play space, which is an [url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrSpace.html]XrSpace[/url] cast to an integer.
  func get_play_space() -> int: pass

  ## Returns the predicted display timing for the current frame.
  func get_predicted_display_time() -> int: pass

  ## Returns the view count for the primary viewport.
  func get_primary_view_count() -> int: pass

  ## Returns a pointer to the render state's `XrCompositionLayerProjection` struct.
  func get_projection_layer() -> int: pass

  ## Returns the far boundary value of the camera frustum.
  func get_render_state_z_far() -> float: pass

  ## Returns the near boundary value of the camera frustum.
  func get_render_state_z_near() -> float: pass

  ## Returns the OpenXR session, which is an [url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrSession.html]XrSession[/url] cast to an integer.
  func get_session() -> int: pass

  ## Returns an array of supported swapchain formats.
  func get_supported_swapchain_formats() -> PackedInt64Array: pass

  ## Returns the name of the specified swapchain format.
  func get_swapchain_format_name(swapchain_format: int) -> String: pass

  ## Returns the ID of the system, which is an [url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrSystemId.html]XrSystemId[/url] cast to an integer.
  func get_system_id() -> int: pass

  ## Returns the view configuration type, which is an [url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrViewConfigurationType.html]XrViewConfigurationType[/url] cast to an integer.
  func get_view_configuration() -> int: pass

  ## Returns the number of views. It is usually two, one for each eye, but may differ with different view configurations.
  func get_view_count() -> int: pass

  ## Inserts a debug label, this label is reported in any debug message resulting from the OpenXR calls that follows, until any of `begin_debug_label_region`, `end_debug_label_region`, or `insert_debug_label` is called.
  func insert_debug_label(label_name: String) -> void: pass

  ## Returns `OpenXRAPIExtension.OpenXRAlphaBlendModeSupport` denoting if `XRInterface.XR_ENV_BLEND_MODE_ALPHA_BLEND` is really supported, emulated or not supported at all.
  func is_environment_blend_mode_alpha_supported() -> int: pass

  ## Returns `true` if OpenXR is initialized.
  func is_initialized() -> bool: pass

  ## Returns `true` if OpenXR is running ([url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/xrBeginSession.html]xrBeginSession[/url] was successfully called and the swapchains were created).
  func is_running() -> bool: pass

  ## Returns `true` if OpenXR is enabled.
  static func openxr_is_enabled(check_run_in_editor: bool) -> bool: pass

  ## Acquires the image of the provided swapchain.
  func openxr_swapchain_acquire(swapchain: int) -> void: pass

  ## Returns a pointer to a new swapchain created using the provided parameters.
  func openxr_swapchain_create(create_flags: int, usage_flags: int, swapchain_format: int, width: int, height: int, sample_count: int, array_size: int) -> int: pass

  ## Destroys the provided swapchain and frees it from memory.
  func openxr_swapchain_free(swapchain: int) -> void: pass

  ## Returns the RID of the provided swapchain's image.
  func openxr_swapchain_get_image(swapchain: int) -> RID: pass

  ## Returns the `XrSwapchain` handle of the provided swapchain.
  func openxr_swapchain_get_swapchain(swapchain: int) -> int: pass

  ## Releases the image of the provided swapchain.
  func openxr_swapchain_release(swapchain: int) -> void: pass

  ## Registers the given extension as a composition layer provider.
  func register_composition_layer_provider(extension: OpenXRExtensionWrapper) -> void: pass

  ## Registers the given extension as modifying frame info via the `OpenXRExtensionWrapper._set_frame_wait_info_and_get_next_pointer`, `OpenXRExtensionWrapper._set_view_locate_info_and_get_next_pointer`, or `OpenXRExtensionWrapper._set_frame_end_info_and_get_next_pointer` virtual methods.
  func register_frame_info_extension(extension: OpenXRExtensionWrapper) -> void: pass

  ## Registers the given extension as modifying `XrCompositionLayerProjection` via the `OpenXRExtensionWrapper._set_projection_layer_and_get_next_pointer` virtual method.
  func register_projection_layer_extension(extension: OpenXRExtensionWrapper) -> void: pass

  ## Registers the given extension as a provider of additional data structures to projections views.
  func register_projection_views_extension(extension: OpenXRExtensionWrapper) -> void: pass

  ## Sets the reference space used by OpenXR to the given [url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrSpace.html]XrSpace[/url] (cast to a `void *`).
  func set_custom_play_space(space: const void*) -> void: pass

  ## If set to `true`, an OpenXR extension is loaded which is capable of emulating the `XRInterface.XR_ENV_BLEND_MODE_ALPHA_BLEND` blend mode.
  func set_emulate_environment_blend_mode_alpha_blend(enabled: bool) -> void: pass

  ## Set the object name of an OpenXR object, used for debug output. `object_type` must be a valid OpenXR `XrObjectType` enum and `object_handle` must be a valid OpenXR object handle.
  func set_object_name(object_type: int, object_handle: int, object_name: String) -> void: pass

  ## Sets the render region to `render_region`, overriding the normal render target's rect.
  func set_render_region(render_region: Rect2i) -> void: pass

  ## Sets the render target of the velocity depth texture.
  func set_velocity_depth_texture(render_target: RID) -> void: pass

  ## Sets the target size of the velocity and velocity depth textures.
  func set_velocity_target_size(target_size: Vector2i) -> void: pass

  ## Sets the render target of the velocity texture.
  func set_velocity_texture(render_target: RID) -> void: pass

  ## Creates a `Transform3D` from an [url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrPosef.html]XrPosef[/url].
  func transform_from_pose(pose: const void*) -> Transform3D: pass

  ## Unregisters the given extension as a composition layer provider.
  func unregister_composition_layer_provider(extension: OpenXRExtensionWrapper) -> void: pass

  ## Unregisters the given extension as modifying frame info.
  func unregister_frame_info_extension(extension: OpenXRExtensionWrapper) -> void: pass

  ## Unregisters the given extension as modifying `XrCompositionLayerProjection`.
  func unregister_projection_layer_extension(extension: OpenXRExtensionWrapper) -> void: pass

  ## Unregisters the given extension as a provider of additional data structures to projections views.
  func unregister_projection_views_extension(extension: OpenXRExtensionWrapper) -> void: pass

  ## Request the recommended resolution from the OpenXR runtime and update the main swapchain size if it has changed.
  func update_main_swapchain_size() -> void: pass

  ## Returns `true` if the provided [url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrResult.html]XrResult[/url] (cast to an integer) is successful. Otherwise returns `false` and prints the [url=https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrResult.html]XrResult[/url] converted to a string, with the specified additional information.
  func xr_result(result: int, format: String, args: Array) -> bool: pass

  ## Means that `XRInterface.XR_ENV_BLEND_MODE_ALPHA_BLEND` isn't supported at all.
  const OPENXR_ALPHA_BLEND_MODE_SUPPORT_NONE = 0

  ## Means that `XRInterface.XR_ENV_BLEND_MODE_ALPHA_BLEND` is really supported.
  const OPENXR_ALPHA_BLEND_MODE_SUPPORT_REAL = 1

  ## Means that `XRInterface.XR_ENV_BLEND_MODE_ALPHA_BLEND` is emulated.
  const OPENXR_ALPHA_BLEND_MODE_SUPPORT_EMULATING = 2
