## Wrapper base class for OpenXR Spatial Capability Configuration headers.
class OpenXRSpatialCapabilityConfigurationBaseHeader extends RefCounted:

  ## Return a pointer (encoded as an `int64_t`) to a struct holding the spatial capability configuration data. The memory for this struct should remain accessible as long as this object remains instantiated.
  func _get_configuration() -> int: pass

  ## Return `true` if this object contains a valid configuration that can be retrieved when calling `_get_configuration`.
  func _has_valid_configuration() -> bool: pass

  ## Gets a pointer to the `XrSpatialCapabilityConfigurationBaseHeaderEXT` struct.
  func get_configuration() -> int: pass

  ## Returns `true` if this object contains a valid configuration that can be used when calling `OpenXRSpatialEntityExtension.create_spatial_context`.
  func has_valid_configuration() -> bool: pass
