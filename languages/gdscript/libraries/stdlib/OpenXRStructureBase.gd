## Object for storing OpenXR structure data.
class OpenXRStructureBase extends RefCounted:

  ## Return the OpenXR structure header for use in a structure chain.
  func _get_header(next: int) -> int: pass

  ## Returns the structure pointer (any OpenXR structure that has an `XrStructureType`) used for this structure. The pointer is valid as long as the instance exists.
  func get_header(next: int) -> int: pass

  ## Returns the structure type (OpenXR `XrStructureType`) used for this structure.
  func get_structure_type() -> int: pass

  ## Setting another structure object here chains these structures together to extend the API functionality. Consult the OpenXR documentation for which structures can be used with a given API call.
  var next: OpenXRStructureBase
