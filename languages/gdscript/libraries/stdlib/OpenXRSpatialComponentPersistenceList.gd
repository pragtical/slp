## Object for storing the query persistence result data.
class OpenXRSpatialComponentPersistenceList extends OpenXRSpatialComponentData:

  ## Returns the persistent state (`XrSpatialPersistenceStateEXT`) for the entity at this `index`.
  func get_persistent_state(index: int) -> int: pass

  ## Returns the persistent uuid for the entity at this `index`.
  func get_persistent_uuid(index: int) -> String: pass
