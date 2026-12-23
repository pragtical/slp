## Object for storing OpenXR spatial entity component data.
class OpenXRSpatialComponentData extends RefCounted:

  ## Return the component type for the component we store data for.
  func _get_component_type() -> int: pass

  ## Return a pointer to the structure data that will be submitted along with the snapshot query. This pointer must remain valid as long as this object is instantiated.
  func _get_structure_data(next: int) -> int: pass

  ## Sets the expected capacity as provided by the spatial entities query system. Buffers should be initialized with the correct storage.
  func _set_capacity(capacity: int) -> void: pass

  ## Gets this `OpenXRSpatialComponentData`'s `XrSpatialComponentTypeEXT`.
  func get_component_type() -> int: pass

  ## Sets the expected capacity as provided by the spatial entities query system. Buffers should be initialized with the correct storage.
  func set_capacity(capacity: int) -> void: pass
