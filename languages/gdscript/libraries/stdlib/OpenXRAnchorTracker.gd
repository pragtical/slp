## Positional tracker for our spatial entity anchor extension.
class OpenXRAnchorTracker extends OpenXRSpatialEntityTracker:

  ## Returns `true` if a non-zero UUID is set.
  func has_uuid() -> bool: pass

  ## Emitted when the UUID for this anchor was changed.
  signal uuid_changed()

  ## The UUID provided for persistent anchors.
  var uuid: String
