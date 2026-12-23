## OpenXR extension that handles spatial entities.
class OpenXRSpatialEntityExtension extends OpenXRExtensionWrapper:

  ## Registers an entity that was created directly on the OpenXR runtime.
  func add_spatial_entity(spatial_context: RID, entity_id: int, entity: int) -> RID: pass

  ## Creates a new spatial context that handles entities for the provided capability configurations. `capability_configurations` is an array of `OpenXRSpatialCapabilityConfigurationBaseHeader` with the needed capability configuration data.
  func create_spatial_context(capability_configurations: OpenXRSpatialCapabilityConfigurationBaseHeader[], next: OpenXRStructureBase = null, user_callback: Callable = Callable(), failed_callback: Callable = Callable()) -> OpenXRFutureResult: pass

  ## Starts a new discovery query, this will gather all objects tracked by the `spatial_context` that have at least one of the component types specified in `component_types`.
  func discover_spatial_entities(spatial_context: RID, component_types: PackedInt64Array, next: OpenXRStructureBase = null, user_callback: Callable = Callable()) -> OpenXRFutureResult: pass

  ## Convenience method when the caller only has an `Array` of `OpenXRSpatialComponentData` and needs to discover spatial entities.
  func discover_spatial_entities_with_component_data(spatial_context: RID, component_data: OpenXRSpatialComponentData[], next: OpenXRStructureBase = null, user_callback: Callable = Callable()) -> OpenXRFutureResult: pass

  ## Returns the `RID` for the specified spatial entity ID.
  func find_spatial_entity(entity_id: int) -> RID: pass

  ## Frees a spatial context previously created when calling `create_spatial_context`. If the spatial context creation is still ongoing, the asynchronous process is cancelled.
  func free_spatial_context(spatial_context: RID) -> void: pass

  ## Frees an entity previously created when calling `add_spatial_entity` or `make_spatial_entity`.
  func free_spatial_entity(entity: RID) -> void: pass

  ## Frees a spatial snapshot previously created when calling `discover_spatial_entities`. If the spatial snapshot creation is still ongoing, the asynchronous process is cancelled.
  func free_spatial_snapshot(spatial_snapshot: RID) -> void: pass

  ## Returns a buffer with floats from a buffer that was retrieved when taking a snapshot.
  func get_float_buffer(spatial_snapshot: RID, buffer_id: int) -> PackedFloat32Array: pass

  ## Returns the OpenXR spatial context handle for this snapshot.
  func get_spatial_context_handle(spatial_context: RID) -> int: pass

  ## Returns `true` if the spatial context finished its creation and is ready to be used.
  func get_spatial_context_ready(spatial_context: RID) -> bool: pass

  ## Returns the spatial context for this entity.
  func get_spatial_entity_context(entity: RID) -> RID: pass

  ## Returns the internal `XrSpatialEntityIdEXT` associated with the entity.
  func get_spatial_entity_id(entity: RID) -> int: pass

  ## Returns the spatial context related to this spatial snapshot.
  func get_spatial_snapshot_context(spatial_snapshot: RID) -> RID: pass

  ## Returns the OpenXR spatial snapshot handle for this snapshot.
  func get_spatial_snapshot_handle(spatial_snapshot: RID) -> int: pass

  ## Returns a string from a buffer that was retrieved when taking a snapshot.
  func get_string(spatial_snapshot: RID, buffer_id: int) -> String: pass

  ## Returns a buffer with 8 bit ints from a buffer that was retrieved when taking a snapshot.
  func get_uint8_buffer(spatial_snapshot: RID, buffer_id: int) -> PackedByteArray: pass

  ## Returns a buffer with 16 bit ints from a buffer that was retrieved when taking a snapshot.
  func get_uint16_buffer(spatial_snapshot: RID, buffer_id: int) -> PackedInt32Array: pass

  ## Returns a buffer with 32 bit ints from a buffer that was retrieved when taking a snapshot.
  func get_uint32_buffer(spatial_snapshot: RID, buffer_id: int) -> PackedInt32Array: pass

  ## Returns a buffer with `Vector2` entries from a buffer that was retrieved when taking a snapshot.
  func get_vector2_buffer(spatial_snapshot: RID, buffer_id: int) -> PackedVector2Array: pass

  ## Returns a buffer with `Vector3` entries from a buffer that was retrieved when taking a snapshot.
  func get_vector3_buffer(spatial_snapshot: RID, buffer_id: int) -> PackedVector3Array: pass

  ## Creates a new entity for this `entity_id`. The `spatial_context` should match the context that discovered the entity.
  func make_spatial_entity(spatial_context: RID, entity_id: int) -> RID: pass

  ## Queries the snapshot data. This will find all entities in the snapshot that contain all requested components in `component_data`. The objects held within `component_data` will then be populated with the queried data. `component_data` must always have an object of `OpenXRSpatialQueryResultData` as the first entry.
  func query_snapshot(spatial_snapshot: RID, component_data: OpenXRSpatialComponentData[], next: OpenXRStructureBase = null) -> bool: pass

  ## Returns `true` if this spatial entity `capability` is supported by the hardware used.
  func supports_capability(capability: int) -> bool: pass

  ## Returns `true` if this `capability` supports the `component_type`.
  func supports_component_type(capability: int, component_type: int) -> bool: pass

  ## Performs a snapshot for a limited number of entities. This is NOT an asynchronous method and will return the snapshot immediately.
  func update_spatial_entities(spatial_context: RID, entities: RID[], component_types: PackedInt64Array, next: OpenXRStructureBase = null) -> RID: pass

  ## Emitted when OpenXR recommends running a discovery query because entities managed by this spatial context have (likely) changed.
  signal spatial_discovery_recommended(spatial_context: RID)

  ## Plane tracking capability.
  const CAPABILITY_PLANE_TRACKING = 1000741000

  ## QR code based marker tracking capability.
  const CAPABILITY_MARKER_TRACKING_QR_CODE = 1000743000

  ## Micro QR code based marker tracking capability.
  const CAPABILITY_MARKER_TRACKING_MICRO_QR_CODE = 1000743001

  ## ArUco marker based marker tracking capability.
  const CAPABILITY_MARKER_TRACKING_ARUCO_MARKER = 1000743002

  ## April tag based marker tracking capability.
  const CAPABILITY_MARKER_TRACKING_APRIL_TAG = 1000743003

  ## Anchor capability.
  const CAPABILITY_ANCHOR = 1000762000

  ## Component that provides the 2D bounds for a spatial entity. The corresponding list structure is `XrSpatialComponentBounded2DListEXT`; the corresponding data structure is `XrSpatialBounded2DDataEXT`.
  const COMPONENT_TYPE_BOUNDED_2D = 1

  ## Component that provides the 3D bounds for a spatial entity. The corresponding list structure is `XrSpatialComponentBounded3DListEXT`; the corresponding data structure is `XrBoxf`.
  const COMPONENT_TYPE_BOUNDED_3D = 2

  ## Component that provides the XrSpatialEntityIdEXT of the parent for a spatial entity. The corresponding list structure is `XrSpatialComponentParentListEXT`; the corresponding data structure is `XrSpatialEntityIdEXT`.
  const COMPONENT_TYPE_PARENT = 3

  ## Component that provides a 3D mesh for a spatial entity. The corresponding list structure is `XrSpatialComponentMesh3DListEXT`; the corresponding data structure is `XrSpatialMeshDataEXT`.
  const COMPONENT_TYPE_MESH_3D = 4

  ## Component that provides the plane alignment enum for a spatial entity. The corresponding list structure is `XrSpatialComponentPlaneAlignmentListEXT`; the corresponding data structure is `XrSpatialPlaneAlignmentEXT` (Added by the `XR_EXT_spatial_plane_tracking` extension).
  const COMPONENT_TYPE_PLANE_ALIGNMENT = 1000741000

  ## Component that provides a 2D mesh for a spatial entity. The corresponding list structure is `XrSpatialComponentMesh2DListEXT`; the corresponding data structure is `XrSpatialMeshDataEXT` (Added by the `XR_EXT_spatial_plane_tracking` extension).
  const COMPONENT_TYPE_MESH_2D = 1000741001

  ## Component that provides a 2D boundary polygon for a spatial entity. The corresponding list structure is `XrSpatialComponentPolygon2DListEXT`; the corresponding data structure is `XrSpatialPolygon2DDataEXT` (Added by the `XR_EXT_spatial_plane_tracking` extension).
  const COMPONENT_TYPE_POLYGON_2D = 1000741002

  ## Component that provides a semantic label for a plane. The corresponding list structure is `XrSpatialComponentPlaneSemanticLabelListEXT`; the corresponding data structure is `XrSpatialPlaneSemanticLabelEXT` (Added by the `XR_EXT_spatial_plane_tracking` extension).
  const COMPONENT_TYPE_PLANE_SEMANTIC_LABEL = 1000741003

  ## A component describing the marker type, ID and location. The corresponding list structure is `XrSpatialComponentMarkerListEXT`; the corresponding data structure is `XrSpatialMarkerDataEXT` (Added by the `XR_EXT_spatial_marker_tracking` extension).
  const COMPONENT_TYPE_MARKER = 1000743000

  ## Component that provides the location for an anchor. The corresponding list structure is `XrSpatialComponentAnchorListEXT`; the corresponding data structure is `XrPosef` (Added by the `XR_EXT_spatial_anchor` extension).
  const COMPONENT_TYPE_ANCHOR = 1000762000

  ## Component that provides the persisted UUID for a spatial entity. The corresponding list structure is `XrSpatialComponentPersistenceListEXT; the corresponding data structure is `code`XrSpatialPersistenceDataEXT` (Added by the `XR_EXT_spatial_persistence` extension).
  const COMPONENT_TYPE_PERSISTENCE = 1000763000

  ## A capability supplied when creating the spatial context for tracking is unsupported.
  const TRACKING_UNSUPPORTED_CAPABILITY = -3

  ## A permission required by the tracking logic is missing.
  const TRACKING_NO_PERMISSION = -2

  ## Setup of the tracking logic failed, consult the logs for more details.
  const TRACKING_SETUP_FAILED = -1

  ## Tracking is currently not active.
  const TRACKING_NOT_ACTIVE = 0

  ## Tracking is being set up.
  const TRACKING_SETTING_UP = 1

  ## Tracking is enabled and running.
  const TRACKING_ENABLED = 2
