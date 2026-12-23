## Implementation for handling spatial entity marker tracking logic.
class OpenXRSpatialMarkerTrackingCapability extends OpenXRExtensionWrapper:

  ## Calls `OpenXRSpatialEntityExtension.update_spatial_entities` and `OpenXRSpatialEntityExtension.query_snapshot` with the marker entities associated with `spatial_context`.
  func do_entity_update(spatial_context: RID, component_data: OpenXRSpatialComponentData[], next_snapshot_create: OpenXRStructureBase = null, next_snapshot_query: OpenXRStructureBase = null) -> void: pass

  ## Returns the state of the built-in tracking system.
  func get_built_in_tracking_state() -> int: pass

  ## Returns `true` if April tag marker tracking is supported by the current device.
  func is_april_tag_supported() -> bool: pass

  ## Returns `true` if ArUco marker tracking is supported by the current device.
  func is_aruco_supported() -> bool: pass

  ## Returns `true` if micro QR code marker tracking is supported by the current device.
  func is_micro_qrcode_supported() -> bool: pass

  ## Returns `true` if QR code marker tracking is supported by the current device.
  func is_qrcode_supported() -> bool: pass

  ## Starts the built-in marker tracking logic for the specified marker types. This will fail if built-in tracking is already enabled.
  func start_built_in_tracking(marker_types: int) -> bool: pass

  ## Calls `OpenXRSpatialEntityExtension.discover_spatial_entities` and `OpenXRSpatialEntityExtension.query_snapshot` with the marker entities associated with `spatial_context`.
  func start_entity_discovery(spatial_context: RID, component_data: OpenXRSpatialComponentData[], next_snapshot_create: OpenXRStructureBase = null, next_snapshot_query: OpenXRStructureBase = null, user_callback: Callable = Callable()) -> OpenXRFutureResult: pass

  ## Stops the built-in marker tracking logic.
  func stop_built_in_tracking(clear_trackers: bool = true) -> void: pass

  ## QR Code.
  const MARKER_QR_CODE = 1

  ## Micro QR Code.
  const MARKER_MICRO_QR_CODE = 2

  ## ArUco marker.
  const MARKER_ARUCO = 4

  ## April tag.
  const MARKER_APRIL_TAG = 8
