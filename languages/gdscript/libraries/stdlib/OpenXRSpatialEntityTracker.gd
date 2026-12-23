## Base class for Positional trackers managed by OpenXR's spatial entity extensions.
class OpenXRSpatialEntityTracker extends XRPositionalTracker:

  ## Adds a new `OpenXRStructureBase` to the next-chain.
  func add_next(next: OpenXRStructureBase) -> void: pass

  ## Gets the head `OpenXRStructureBase` in the next-chain.
  func get_next() -> OpenXRStructureBase: pass

  ## Gets the spatial context used to create this `OpenXRSpatialEntityTracker`.
  func get_spatial_context() -> RID: pass

  ## Removes a `next` object previously added in `add_next` from the next-chain.
  func remove_next(next: OpenXRStructureBase) -> void: pass

  ## Sets the spatial context used to create this tracker.
  func set_spatial_context(spatial_context: RID) -> void: pass

  ## Emitted when the next-chain changes, from either `add_next` or `remove_next`.
  signal next_changed()

  ## Emitted when this entity's tracking state changes.
  signal spatial_tracking_state_changed(spatial_tracking_state: int)

  ## The spatial entity associated with this tracker.
  var entity: RID

  ## The spatial tracking state for this tracker.
  var spatial_tracking_state: int

  ## Overrides `XRTracker.type` on `OpenXRSpatialEntityTracker`. Defaults to `8`.
  var type: int

  ## This anchor has stopped tracking.
  const ENTITY_TRACKING_STATE_STOPPED = 1

  ## Tracking is currently paused.
  const ENTITY_TRACKING_STATE_PAUSED = 2

  ## This anchor is currently being tracked.
  const ENTITY_TRACKING_STATE_TRACKING = 3
