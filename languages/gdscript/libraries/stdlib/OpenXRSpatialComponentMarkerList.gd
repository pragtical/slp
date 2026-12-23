## Object for storing the queries marker result data.
class OpenXRSpatialComponentMarkerList extends OpenXRSpatialComponentData:

  ## Returns either a `String` or a `PackedByteArray` buffer with data for the marker at this `index`. Only applicable for QR code markers.
  func get_marker_data(snapshot: RID, index: int) -> Variant: pass

  ## Returns the marker ID for the marker at this `index`. Only applicable for ArUco or April Tag markers.
  func get_marker_id(index: int) -> int: pass

  ## Returns the marker type for the marker at this `index`.
  func get_marker_type(index: int) -> int: pass

  ## Unknown or unset marker type.
  const MARKER_TYPE_UNKNOWN = 0

  ## Marker based on a QR code.
  const MARKER_TYPE_QRCODE = 1

  ## Marker based on a micro QR code.
  const MARKER_TYPE_MICRO_QRCODE = 2

  ## Marker based on an ArUco code.
  const MARKER_TYPE_ARUCO = 3

  ## Marker based on an April Tag.
  const MARKER_TYPE_APRIL_TAG = 4

  ## Maximum value for this enum.
  const MARKER_TYPE_MAX = 5
