import 'dart:ffi';

/// Annotation binding an external declaration to its native implementation.
///
/// Can only be applied to `external` declarations of static and top-level functions and variables.
class Native {

  /// Declared by `dart:ffi`. Use `Native({ String? assetId, bool isLeaf = false, String? symbol, });` on `Native`.
  Native({ String? assetId, bool isLeaf = false, String? symbol, });

  /// The native address of the implementation of `native`.
  ///
  /// When calling this function, the argument for `native` must be an expression denoting a variable or function declaration which is annotated with Native. For a variable declaration, the type `T` must be the same native type as the type argument to that `@Native` annotation. For a function declaration, the type `T` must be `NativeFunction<F>` where `F` was the type argument to that `@Native` annotation.
  static Pointer<T> addressOf<T extends NativeType>(@DartRepresentationOf('T') Object native);

  /// The ID of the asset in which symbol is resolved, if not using the default.
  ///
  /// If no asset name is specified, the default is to use an asset ID specified using an DefaultAsset annotation on the current library's `library` declaration, and if there is no DefaultAsset annotation on the current library, the library's URI (as a string) is used instead.
  String? assetId;

  /// Whether the function is a leaf function.
  ///
  /// Leaf functions are small, short-running, non-blocking functions which are not allowed to call back into Dart or use any Dart VM APIs. Leaf functions are invoked bypassing some of the heavier parts of the standard Dart-to-Native calling sequence which reduces the invocation overhead, making leaf calls faster than non-leaf calls. However, this implies that a thread executing a leaf function can't cooperate with the Dart runtime. A long running or blocking leaf function will delay any operation which requires synchronization between all threads associated with an isolate group until after the leaf function returns. For example, if one isolate in a group is trying to perform a GC and a second isolate is blocked in a leaf call, then the first isolate will have to pause and wait until this leaf call returns.
  bool isLeaf;

  /// The native symbol to be resolved, if not using the default.
  ///
  /// If not specified, the default symbol used for native function lookup is the annotated function's name.
  String? symbol;

}
