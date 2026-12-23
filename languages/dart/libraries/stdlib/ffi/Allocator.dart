import 'dart:ffi';

/// Manages memory on the native heap.
///
/// When allocating memory, prefer calling this allocator directly as a function (see AllocatorAlloc.call for details).
class Allocator {

  /// Allocates `byteCount` bytes of memory on the native heap.
  ///
  /// If `alignment` is provided, the allocated memory will be at least aligned to `alignment` bytes.
  Pointer<T> allocate<T extends NativeType>(int byteCount, { int? alignment, });

  /// Releases memory allocated on the native heap.
  ///
  /// Throws an ArgumentError if the memory pointed to by `pointer` cannot be freed.
  void free(Pointer<NativeType> pointer);

}
