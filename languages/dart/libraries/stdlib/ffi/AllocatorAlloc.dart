import 'dart:ffi';

/// Extension on Allocator to provide allocation with NativeType.
extension AllocatorAlloc {

  /// Allocates `sizeOf<T>() * count` bytes of memory using allocate.
  ///
  /// This extension method must be invoked with a compile-time constant `T`.
  Pointer<T> call<T extends SizedNativeType>([ int count = 1 ]);

}
