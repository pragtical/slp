## Object for storing the main query result data.
class OpenXRSpatialQueryResultData extends OpenXRSpatialComponentData:

  ## Returns the number of entities that were retrieved.
  func get_capacity() -> int: pass

  ## Returns the entity id (`XrSpatialEntityIdEXT`) for the entity at this `index`.
  func get_entity_id(index: int) -> int: pass

  ## Returns the entity state for the entity at this `index`.
  func get_entity_state(index: int) -> int: pass
