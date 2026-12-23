## OpenXR extension that handles spatial containers.
class OpenXRSpatialContainerExtension extends OpenXRExtensionWrapper:

  ## Retrieves the bounds of the main spatial container.
  func get_spatial_container_bounds() -> Vector3: pass

  ## Retrieves the `OpenXRSpatialContainerState` of the main spatial container.
  func get_spatial_container_state() -> OpenXRSpatialContainerState: pass

  ## Returns an array of supported spatial container bounds mode, see `OpenXRSpatialContainerState.BoundsMode`.
  func get_supported_bounds_modes() -> Array: pass

  ## Returns `true` if spatial containers are enabled in the project settings and available on the current runtime.
  func is_enabled() -> bool: pass

  ## Returns `true` if the main spatial container is active.
  func is_spatial_container_active() -> bool: pass

  ## Sends a request to the runtime to update the bounds mode of the main spatial container.
  func request_spatial_container_bounds_mode(bounds_mode: int) -> bool: pass

  ## Sends a request to the runtime to update the visibility of the spatial container.
  func request_spatial_container_visible(visible: bool) -> bool: pass

  ## Emitted when the bounds of the spatial container specified by `spatial_container_rid` are updated.
  signal spatial_container_bounds_changed(spatial_container_rid: RID, spatial_container_infinite_bounds: bool, spatial_container_bounds_mode: int, spatial_container_bounds: Vector3)

  ## Emitted when a request to update the bounds mode of the spatial container specified by `spatial_container_rid` is denied by the runtime.
  signal spatial_container_bounds_mode_request_denied(spatial_container_rid: RID)

  ## Emitted when the spatial container specified by `spatial_container_rid` is closed.
  signal spatial_container_closed(spatial_container_rid: RID)

  ## Emitted when the interactability of the spatial container specified by `spatial_container_rid` is updated.
  signal spatial_container_interactable_changed(spatial_container_rid: RID, spatial_container_interactable: bool)

  ## Emitted when the visibility of the spatial container specified by `spatial_container_rid` is updated.
  signal spatial_container_visible_changed(spatial_container_rid: RID, spatial_container_visible: bool)

  ## Emitted when the runtime denies the visibility request of the spatial container specified by `spatial_container_rid`.
  signal spatial_container_visible_request_denied(spatial_container_rid: RID)
