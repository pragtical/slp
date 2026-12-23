## Configuration header for plane tracking.
class OpenXRSpatialCapabilityConfigurationPlaneTracking extends OpenXRSpatialCapabilityConfigurationBaseHeader:

  ## Returns the components enabled by this configuration.
  func get_enabled_components() -> PackedInt64Array: pass

  ## Returns `true` if we support the plane semantic label component (only valid after the OpenXR session has started). You can query these using the `OpenXRSpatialComponentPlaneSemanticLabelList` data object.
  func supports_labels() -> bool: pass

  ## Returns `true` if we support the mesh 2D component (only valid after the OpenXR session has started). You can query these using the `OpenXRSpatialComponentMesh2DList` data object.
  func supports_mesh_2d() -> bool: pass

  ## Returns `true` if we support the polygon 2D component (only valid after the OpenXR session has started). You can query these using the `OpenXRSpatialComponentPolygon2DList` data object.
  func supports_polygons() -> bool: pass
