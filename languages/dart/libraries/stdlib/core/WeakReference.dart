/// A weak reference to a Dart object.
///
/// A weak reference to the target object which may be cleared (set to reference `null` instead) at any time when there is no other way for the program to access the target object.
///
/// Available since Dart 2.17.
class WeakReference {

  /// Creates a WeakReference pointing to the given `target`.
  ///
  /// The `target` must be an object supported as an Expando key, which means `target` cannot be a number, a string, a boolean, a record, the `null` value, or certain other types of special objects.
  WeakReference(T target);

  /// The current object weakly referenced by this WeakReference, if any.
  ///
  /// The value is either the object supplied in the constructor, or `null` if the weak reference has been cleared.
  T? target;

}
