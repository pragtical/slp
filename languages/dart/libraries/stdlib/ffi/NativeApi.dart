import 'dart:ffi';

/// Utilities for accessing the Dart VM API from Dart code or from C code via `dart_api_dl.h`.
class NativeApi {

  /// A function pointer to `bool Dart_CloseNativePort(Dart_Port native_port_id)` in `dart_native_api.h`.
  Pointer<NativeFunction<Int8 Function(Int64)>> closeNativePort;

  /// Pass this to `Dart_InitializeApiDL` in your native code to enable using the symbols in `dart_api_dl.h`.
  Pointer<Void> initializeApiDLData;

  /// On breaking changes the major version is increased.
  ///
  /// The versioning covers the API surface in `dart_api_dl.h`.
  int majorVersion;

  /// On backwards compatible changes the minor version is increased.
  ///
  /// The versioning covers the API surface in `dart_api_dl.h`.
  int minorVersion;

  /// A function pointer to
  ///
  /// in `dart_native_api.h`.
  Pointer<NativeFunction<Int64 Function(Pointer<Uint8>, Pointer<NativeFunction<Dart_NativeMessageHandler>>, Int8)>> newNativePort;

  /// A function pointer to `bool Dart_PostCObject(Dart_Port port_id, Dart_CObject* message)` in `dart_native_api.h`.
  Pointer<NativeFunction<Int8 Function(Int64, Pointer<Dart_CObject>)>> postCObject;

}
