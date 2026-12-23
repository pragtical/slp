import 'dart:ffi';

/// A dynamically loaded native library.
///
/// A dynamically loaded library is a mapping from symbols to memory addresses. These memory addresses can be accessed through lookup.
class DynamicLibrary {

  /// Loads a code asset registered with `assetId` in a build hook.
  ///
  /// EXPERIMENAL: Not available yet in Flutter under Dart 3.13.
  DynamicLibrary.codeAsset(String assetId);

  /// Creates a DynamicLibrary containing all the symbols of the running executable.
  ///
  /// This is useful for using dart:ffi with static libraries.
  DynamicLibrary.executable();

  /// Loads a library file and provides access to its symbols.
  ///
  /// The `path` must refer to a native library file which can be successfully loaded.
  DynamicLibrary.open(String path);

  /// Creates a DynamicLibrary holding all global symbols.
  ///
  /// Any symbol in a library currently loaded with global visibility (including the executable itself) may be resolved through this library.
  DynamicLibrary.process();

  /// Closes this dynamic library.
  ///
  /// After calling close, this library object can no longer be used for lookups. Further, this information is forwarded to the operating system, which may unload the library if there are no remaining references to it in the current process.
  void close();

  /// The opaque handle to the dynamic library.
  ///
  /// Similar to the return value of dlopen(3). Can be used as arguments to other functions in the `dlopen` API through FFI calls.
  Pointer<Void> handle;

  /// The hash code for a DynamicLibrary only depends on the loaded library.
  int hashCode;

  /// Looks up a symbol in the DynamicLibrary and returns its address in memory.
  ///
  /// Similar to the functionality of the dlsym(3) system call.
  Pointer<T> lookup<T extends NativeType>(String symbolName);

  /// Dynamic libraries are equal if they load the same library.
  bool operator ==(Object other);

  /// Checks whether this dynamic library provides a symbol with the given name.
  bool providesSymbol(String symbolName);

}
