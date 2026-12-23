## Spatial entity tracker for our spatial entity marker tracking extension.
class OpenXRMarkerTracker extends OpenXRSpatialEntityTracker:

  ## Returns the marker data for this marker. This can return a `String` or `PackedByteArray`. Only applicable to QR Code based markers.
  func get_marker_data() -> Variant: pass

  ## Sets the marker data for this marker.
  func set_marker_data(marker_data: Variant) -> void: pass

  ## The bounds size for this marker.
  var bounds_size: Vector2

  ## The marker ID for this marker, this is only returned for ArUco and April Tag markers. Call `get_marker_data` for QRCode markers.
  var marker_id: int

  ## The type of marker.
  var marker_type: int
