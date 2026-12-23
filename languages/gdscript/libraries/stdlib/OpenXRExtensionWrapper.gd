## Allows implementing OpenXR extensions with GDExtension.
class OpenXRExtensionWrapper extends Object:

  ## Returns an array of offsets for each view rendered for the given camera, if this camera is handled by this extension. `tracker_name` refers to the camera tracker for which we're retrieving this.
  func _get_camera_offsets(tracker_name: StringName) -> Transform3D[]: pass

  ## Returns an array of projections for each view rendered for the given camera, if this camera is handled by this extension. `tracker_name` refers to the camera tracker for which we're retrieving this.
  func _get_camera_projections(tracker_name: StringName, aspect: float, z_near: float, z_far: float) -> Projection[]: pass

  ## Returns a pointer to an `XrCompositionLayerBaseHeader` struct to provide the given composition layer.
  func _get_composition_layer(index: int) -> int: pass

  ## Returns the number of composition layers this extension wrapper provides via `_get_composition_layer`.
  func _get_composition_layer_count() -> int: pass

  ## Returns an integer that will be used to sort the given composition layer provided via `_get_composition_layer`. Lower numbers will move the layer to the front of the list, and higher numbers to the end. The default projection layer has an order of `0`, so layers provided by this method should probably be above or below (but not exactly) `0`.
  func _get_composition_layer_order(index: int) -> int: pass

  ## Returns a `Dictionary` of OpenXR extensions related to this extension. `xr_version` specifies the OpenXR version we're instantiating. This will be zero if the editor requests this list to flag supported features. The `Dictionary` should contain the name of the extension, mapped to a `bool *` cast to an integer:
  func _get_requested_extensions(xr_version: int) -> Dictionary: pass

  ## Returns a `PackedStringArray` of positional tracker names that are used within the extension wrapper.
  func _get_suggested_tracker_names() -> PackedStringArray: pass

  ## Gets an array of `Dictionary`s that represent properties, just like `Object._get_property_list`, that will be added to `OpenXRCompositionLayer` nodes.
  func _get_viewport_composition_layer_extension_properties() -> Dictionary[]: pass

  ## Gets a `Dictionary` containing the default values for the properties returned by `_get_viewport_composition_layer_extension_properties`.
  func _get_viewport_composition_layer_extension_property_defaults() -> Dictionary: pass

  ## Called before the OpenXR instance is created.
  func _on_before_instance_created() -> void: pass

  ## Called when there is an OpenXR event to process. When implementing, return `true` if the event was handled, return `false` otherwise.
  func _on_event_polled(event: const void*) -> bool: pass

  ## Called right after the OpenXR instance is created.
  func _on_instance_created(instance: int) -> void: pass

  ## Called right before the OpenXR instance is destroyed.
  func _on_instance_destroyed() -> void: pass

  ## Called right after the main swapchains are (re)created.
  func _on_main_swapchains_created() -> void: pass

  ## Called right after the given viewport is rendered.
  func _on_post_draw_viewport(viewport: RID) -> void: pass

  ## Called right before the given viewport is rendered.
  func _on_pre_draw_viewport(viewport: RID) -> void: pass

  ## Called right before the XR viewports begin their rendering step.
  func _on_pre_render() -> void: pass

  ## Called as part of the OpenXR process handling. This happens right before general and physics processing steps of the main loop. During this step controller data is queried and made available to game logic.
  func _on_process() -> void: pass

  ## Allows extensions to register additional controller metadata. This function is called even when the OpenXR API is not constructed as the metadata needs to be available to the editor.
  func _on_register_metadata(interaction_profile_metadata: OpenXRInteractionProfileMetadata) -> void: pass

  ## Called right after the OpenXR session is created.
  func _on_session_created(session: int) -> void: pass

  ## Called right before the OpenXR session is destroyed.
  func _on_session_destroyed() -> void: pass

  ## Called when the OpenXR session state is changed to exiting.
  func _on_state_exiting() -> void: pass

  ## Called when the OpenXR session state is changed to focused. This state is the active state when the game runs.
  func _on_state_focused() -> void: pass

  ## Called when the OpenXR session state is changed to idle.
  func _on_state_idle() -> void: pass

  ## Called when the OpenXR session state is changed to loss pending.
  func _on_state_loss_pending() -> void: pass

  ## Called when the OpenXR session state is changed to ready. This means OpenXR is ready to set up the session.
  func _on_state_ready() -> void: pass

  ## Called when the OpenXR session state is changed to stopping.
  func _on_state_stopping() -> void: pass

  ## Called when the OpenXR session state is changed to synchronized. OpenXR also returns to this state when the application loses focus.
  func _on_state_synchronized() -> void: pass

  ## Called when the OpenXR session state is changed to visible. This means OpenXR is now ready to receive frames.
  func _on_state_visible() -> void: pass

  ## Called when OpenXR has performed its action sync.
  func _on_sync_actions() -> void: pass

  ## Called when a composition layer created via `OpenXRCompositionLayer` is destroyed.
  func _on_viewport_composition_layer_destroyed(layer: const void*) -> void: pass

  ## Called before `_set_view_configuration_and_get_next_pointer` to allow the extension to reserve data for the given number of views.
  func _prepare_view_configuration(view_count: int) -> void: pass

  ## Called to allow an extension to print additional information about its view configuration, if applicable. This will only be called if verbose output is enabled.
  func _print_view_configuration_info(view: int) -> void: pass

  ## Add additional data structures to Android surface swapchains created by `OpenXRCompositionLayer`.
  func _set_android_surface_swapchain_create_info_and_get_next_pointer(property_values: Dictionary, next_pointer: void*) -> int: pass

  ## Add additional data structures to `XrFrameEndInfo`.
  func _set_frame_end_info_and_get_next_pointer(next_pointer: void*) -> int: pass

  ## Add additional data structures to `XrFrameWaitInfo`.
  func _set_frame_wait_info_and_get_next_pointer(next_pointer: void*) -> int: pass

  ## Add additional data structures when each hand tracker is created.
  func _set_hand_joint_locations_and_get_next_pointer(hand_index: int, next_pointer: void*) -> int: pass

  ## Add additional data structures when the OpenXR instance is created. `xr_version` specifies the OpenXR version we're instantiating.
  func _set_instance_create_info_and_get_next_pointer(xr_version: int, next_pointer: void*) -> int: pass

  ## Adds additional data structures to `XrCompositionLayerProjection`.
  func _set_projection_layer_and_get_next_pointer(next_pointer: void*) -> int: pass

  ## Add additional data structures to the projection view of the given `view_index`.
  func _set_projection_views_and_get_next_pointer(view_index: int, next_pointer: void*) -> int: pass

  ## Add additional data structures to `XrReferenceSpaceCreateInfo`.
  func _set_reference_space_create_info_and_get_next_pointer(reference_space_type: int, next_pointer: void*) -> int: pass

  ## Add additional data structures when the OpenXR session is created.
  func _set_session_create_and_get_next_pointer(next_pointer: void*) -> int: pass

  ## Add additional data structures when the spatial container is created.
  func _set_spatial_container_create_info_and_get_next_pointer(spatial_container: RID, next_pointer: void*) -> int: pass

  ## Add additional data structures to `XrSpatialContainerViewsLocateInfoEXT` for the spatial container specified by `spatial_container`.
  func _set_spatial_container_views_locate_info_and_get_next_pointer(spatial_container: RID, next_pointer: void*) -> int: pass

  ## Add additional data structures when creating OpenXR swapchains.
  func _set_swapchain_create_info_and_get_next_pointer(next_pointer: void*) -> int: pass

  ## Add additional data structures when querying OpenXR system abilities.
  func _set_system_properties_and_get_next_pointer(next_pointer: void*) -> int: pass

  ## Add additional data structures when querying OpenXR view configuration.
  func _set_view_configuration_and_get_next_pointer(view: int, next_pointer: void*) -> int: pass

  ## Add additional data structures to `XrViewLocateInfo`.
  func _set_view_locate_info_and_get_next_pointer(next_pointer: void*) -> int: pass

  ## Add additional data structures to composition layers created by `OpenXRCompositionLayer`.
  func _set_viewport_composition_layer_and_get_next_pointer(layer: const void*, property_values: Dictionary, next_pointer: void*) -> int: pass

  ## Returns the created `OpenXRAPIExtension`, which can be used to access the OpenXR API.
  func get_openxr_api() -> OpenXRAPIExtension: pass

  ## Registers the extension. This should happen at core module initialization level.
  func register_extension_wrapper() -> void: pass
