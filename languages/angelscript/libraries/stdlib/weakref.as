/// Observe an object without extending its lifetime. Check the result of `get()` before
/// accessing it. Available when the host registers this SDK add-on.
class weakref {
  /// Acquire a handle to the target, or `null` if it no longer exists. Keep the returned
  /// handle while you use the object.
  T@ get();
}

/// Read-only weak handle. Check the result of `get()` for null.
class const_weakref {
  /// Acquire a read-only handle to the target. Check for `null` because a weak reference
  /// does not keep the object alive.
  const T@ get();
}
