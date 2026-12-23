## A handle for a `Resource`'s unique identifier.
class RID:

  ## Returns the ID of the referenced low-level resource.
  func get_id() -> int: pass

  ## Returns `true` if the `RID` is not `0`.
  func is_valid() -> bool: pass
