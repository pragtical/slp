## Holds an `Object`. If the object is `RefCounted`, it doesn't update the reference count.
class WeakRef extends RefCounted:

  ## Returns the `Object` this weakref is referring to. Returns `null` if that object no longer exists.
  func get_ref() -> Variant: pass
