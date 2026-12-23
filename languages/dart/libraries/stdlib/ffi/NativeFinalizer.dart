import 'dart:ffi';

/// A native finalizer which can be attached to Dart objects.
///
/// When attached to a Dart object, this finalizer's native callback is called after the Dart object is garbage collected or becomes inaccessible for other reasons.
class NativeFinalizer {

  /// Creates a finalizer with the given finalization callback.
  ///
  /// The `callback` must be a native function which can be executed outside of a Dart isolate. This also means that passing an FFI trampoline (a function a function pointer obtained via Pointer.fromFunction) is not supported.
  NativeFinalizer(Pointer<NativeFinalizerFunction> callback);

  /// Attaches this finalizer to `value`.
  ///
  /// When `value` is no longer accessible to the program, the finalizer will call its callback function with `token` as argument.
  void attach(Finalizable value, Pointer<Void> token, { Object? detach, int? externalSize, });

  /// The finalization callback this finalizer was created with.
  ///
  /// An object that eagerly releases the native resource it owns, for example in a `dispose` method, can detach from this finalizer and then run the callback itself with NativeFunctionPointer.asFunction, instead of separately keeping track of the callback.
  Pointer<NativeFinalizerFunction> callback;

  /// Detaches this finalizer from values attached with `detach`.
  ///
  /// If this finalizer was attached multiple times to the same object with different detachment keys, only those attachments which used `detach` are removed.
  void detach(Object detach);

}
