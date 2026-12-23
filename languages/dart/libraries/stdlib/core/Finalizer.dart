/// A finalizer which can be attached to Dart objects.
///
/// A finalizer can create attachments between the finalizer and any number of Dart values, by calling attach with the value, along with a finalization token and an optional attach key, which are part of the attachment.
///
/// Available since Dart 2.17.
class Finalizer {

  /// Creates a finalizer with the given finalization callback.
  ///
  /// The `callback` is bound to the current zone when the Finalizer is created, and will run in that zone when called.
  Finalizer(void callback( T ));

  /// Attaches this finalizer to `value`.
  ///
  /// When `value` is no longer accessible to the program, while still having an attachment to this finalizer, the callback of this finalizer may be called with `finalizationToken` as argument. The callback may be called at most once per active attachment, ones which have not been detached by calling Finalizer.detach.
  void attach(Object value, T finalizationToken, { Object? detach, });

  /// Detaches this finalizer from values attached with `detach`.
  ///
  /// Each attachment between this finalizer and a value, which was created by calling attach with the `detach` object as `detach` argument, is removed.
  void detach(Object detach);

}
