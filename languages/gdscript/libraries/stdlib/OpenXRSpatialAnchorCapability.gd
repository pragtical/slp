## Implementation for handling spatial entity anchor logic.
class OpenXRSpatialAnchorCapability extends OpenXRExtensionWrapper:

  ## Calls `create_persistence_context` with a configuration that likely works with the XR runtime.
  func create_default_persistence_context(user_callback: Callable = Callable()) -> OpenXRFutureResult: pass

  ## Creates a new anchor that will be tracked by the XR runtime. The `transform` should be a transform in the local space of your `XROrigin3D` node. If `spatial_context` is not specified the default will be used, this requires [member ProjectSettings.xr/openxr/extensions/spatial_entity/enable_builtin_anchor_detection] to be set. The returned tracker will track the location in case our reference space changes.
  func create_new_anchor(transform: Transform3D, spatial_context: RID = RID(), next: OpenXRStructureBase = null) -> OpenXRAnchorTracker: pass

  ## Creates a new persistence context for storing persistent data.
  func create_persistence_context(scope: int, user_callback: Callable = Callable()) -> OpenXRFutureResult: pass

  ## Calls `OpenXRSpatialEntityExtension.update_spatial_entities` and `OpenXRSpatialEntityExtension.query_snapshot` with the anchor entities associated with `spatial_context`.
  func do_entity_update(spatial_context: RID, component_data: OpenXRSpatialComponentData[], next_snapshot_create: OpenXRStructureBase = null, next_snapshot_query: OpenXRStructureBase = null) -> void: pass

  ## Frees a persistence context previously created with `create_persistence_context`.
  func free_persistence_context(persistence_context: RID) -> void: pass

  ## Returns the internal handle for this persistence context.
  func get_persistence_context_handle(persistence_context: RID) -> int: pass

  ## Returns `true` if this persistence scope is supported by our spatial anchor capability.
  func is_persistence_scope_supported(scope: int) -> bool: pass

  ## Returns `true` if spatial anchors are supported by the hardware. Only returns a valid value after OpenXR has been initialized.
  func is_spatial_anchor_supported() -> bool: pass

  ## Returns `true` if persistent spatial anchors are supported by the hardware. Only returns a valid value after OpenXR has been initialized.
  func is_spatial_persistence_supported() -> bool: pass

  ## Changes this anchor into a persistent anchor. This means its location will be stored on the device and the anchor will be restored the next time your application starts. If `persistence_context` is not specified the default will be used, this requires [member ProjectSettings.xr/openxr/extensions/spatial_entity/enable_builtin_anchor_detection] to be set.
  func persist_anchor(anchor_tracker: OpenXRAnchorTracker, persistence_context: RID = RID(), user_callback: Callable = Callable()) -> OpenXRFutureResult: pass

  ## Remove an anchor previously created with `create_new_anchor`. If this anchor was persistent you must first call `unpersist_anchor` and await its callback.
  func remove_anchor(anchor_tracker: OpenXRAnchorTracker) -> void: pass

  ## Calls `OpenXRSpatialEntityExtension.discover_spatial_entities` and `OpenXRSpatialEntityExtension.query_snapshot` with the anchor entities associated with `spatial_context`.
  func start_entity_discovery(spatial_context: RID, component_data: OpenXRSpatialComponentData[], next_snapshot_create: OpenXRStructureBase = null, next_snapshot_query: OpenXRStructureBase = null, user_callback: Callable = Callable()) -> OpenXRFutureResult: pass

  ## Removes the persistent data from this anchor. The runtime will not recreate the anchor when your application restarts. If `persistence_context` is not specified the default will be used, this requires [member ProjectSettings.xr/openxr/extensions/spatial_entity/enabled] to be set.
  func unpersist_anchor(anchor_tracker: OpenXRAnchorTracker, persistence_context: RID = RID(), user_callback: Callable = Callable()) -> OpenXRFutureResult: pass

  ## Provides the application with read-only access (i.e. application cannot modify this scope) to spatial entities persisted and managed by the system. The application can use the UUID in the persistence component for this scope to correlate entities across spatial contexts and device reboots.
  const PERSISTENCE_SCOPE_SYSTEM_MANAGED = 1

  ## Persistence operations and data access is limited to spatial anchors, on the same device, for the same user and same app (using `persist_anchor` and `unpersist_anchor` functions)
  const PERSISTENCE_SCOPE_LOCAL_ANCHORS = 1000781000
