import 'dart:ffi';

/// A native callable which listens for calls to a native function.
///
/// Creates a native function linked to a Dart function, so that calling the native function will call the Dart function in some way, with the arguments converted to Dart values.
class NativeCallable {

  /// Constructs a NativeCallable that can be invoked from any thread.
  ///
  /// When the native code invokes the function nativeFunction, the `callback` will be executed within the isolate group of the Isolate which originally constructed the callable. Specifically, this means that an attempt to access any static or global field which is not shared between isolates in a group will result in a Error.
  NativeCallable.isolateGroupBound(@DartRepresentationOf("T") Function callback, { Object? exceptionalReturn, });

  /// Constructs a NativeCallable that must be invoked from the same thread that created it.
  ///
  /// If an exception is thrown by the `callback`, the native function will return the `exceptionalReturn`, which must be assignable to the return type of the `callback`.
  NativeCallable.isolateLocal(@DartRepresentationOf("T") Function callback, { Object? exceptionalReturn, });

  /// Constructs a NativeCallable that can be invoked from any thread.
  ///
  /// When the native code invokes the function nativeFunction, the arguments will be sent over a SendPort to the Isolate that created the NativeCallable, and the callback will be invoked.
  NativeCallable.listener(@DartRepresentationOf("T") Function callback);

  /// Closes this callback and releases its resources.
  ///
  /// Further calls to existing nativeFunctions will result in undefined behavior.
  void close();

  /// Whether this NativeCallable keeps its Isolate alive.
  ///
  /// By default, NativeCallables keep the Isolate that created them alive until close is called. If keepIsolateAlive is set to `false`, the isolate may exit even if the NativeCallable isn't closed.
  bool keepIsolateAlive;

  /// The native function pointer which can be used to invoke the `callback` passed to the constructor.
  ///
  /// This pointer must not be read after the callable has been closed.
  Pointer<NativeFunction<T>> nativeFunction;

}
