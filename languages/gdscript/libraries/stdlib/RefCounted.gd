## Base class for reference-counted objects.
class RefCounted extends Object:

  ## Returns the current reference count.
  func get_reference_count() -> int: pass

  ## Initializes the internal reference counter. Use this only if you really know what you are doing.
  func init_ref() -> bool: pass

  ## Increments the internal reference counter. Use this only if you really know what you are doing.
  func reference() -> bool: pass

  ## Decrements the internal reference counter. Use this only if you really know what you are doing.
  func unreference() -> bool: pass
