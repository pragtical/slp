## Implementation for handling spatial entity plane tracking logic.
class OpenXRSpatialPlaneTrackingCapability extends OpenXRExtensionWrapper:

  ## Returns the state of the built-in tracking system.
  func get_built_in_tracking_state() -> int: pass

  ## Returns `true` if plane tracking is supported by the current device.
  func is_supported() -> bool: pass

  ## Starts the built-in plane tracking logic. This will fail if built-in tracking is already enabled.
  func start_built_in_tracking() -> bool: pass

  ## Calls `OpenXRSpatialEntityExtension.discover_spatial_entities` and `OpenXRSpatialEntityExtension.query_snapshot` with the plane entities associated with `spatial_context`.
  func start_entity_discovery(spatial_context: RID, component_data: OpenXRSpatialComponentData[], next_snapshot_create: OpenXRStructureBase = null, next_snapshot_query: OpenXRStructureBase = null, user_callback: Callable = Callable()) -> OpenXRFutureResult: pass

  ## Stops the built-in plane tracking logic.
  func stop_built_in_tracking(clear_trackers: bool = true) -> void: pass
