import 'dart:ffi';

/// The supertype of all FFI struct types.
///
/// FFI struct types should extend this class and declare fields corresponding to the underlying native structure.
class Struct implements SizedNativeType, NativeType {

  /// Construct a reference to the nullptr.
  ///
  /// Use StructPointer's `.ref` to gain references to native memory backed structs.
  Struct();

  /// Creates a struct view of bytes in `typedData`.
  ///
  /// The created instance of the struct subclass will then be backed by the bytes at TypedData.offsetInBytes plus `offset` times TypedData.elementSizeInBytes. That is, the getters and setters of the external instance variables declared by the subclass, will read an write their values from the bytes of the TypedData.buffer of `typedData`, starting at TypedData.offsetInBytes plus `offset` times TypedData.elementSizeInBytes. The TypedData.lengthInBytes of `typedData` must be sufficient to contain the sizeOf of the struct subclass. It doesn't matter whether the `typedData` is, for example, a Uint8List, a Float64List, or any other TypedData, it's only treated as a view into a ByteBuffer, through its TypedData.buffer, TypedData.offsetInBytes and TypedData.lengthInBytes.
  static T create<T extends Struct>([ TypedData typedData, int offset ]);

}
