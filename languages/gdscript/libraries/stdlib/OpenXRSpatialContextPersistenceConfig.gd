## Configuration header for spatial persistence.
class OpenXRSpatialContextPersistenceConfig extends OpenXRStructureBase:

  ## Adds a persistence context to this configuration. You must add at least one persistence context to create a valid configuration. You can create a persistence context by calling `OpenXRSpatialAnchorCapability.create_persistence_context`.
  func add_persistence_context(persistence_context: RID) -> void: pass

  ## Gets the persistence context(s) (as `RID`s) received by `add_persistence_context`.
  func get_persistence_contexts() -> Array: pass

  ## Removes a persistence context.
  func remove_persistence_context(persistence_context: RID) -> void: pass
