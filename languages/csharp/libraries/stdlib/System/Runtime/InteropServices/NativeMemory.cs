using System.Runtime.InteropServices;

/// <summary>This class contains methods that are mainly used to manage native memory.</summary>
public class NativeMemory {

  /// <summary>Allocates an aligned block of memory of the specified size and alignment, in bytes.</summary>
  /// <param name="byteCount">The size, in bytes, of the block to allocate.</param>
  /// <param name="alignment">The alignment, in bytes, of the block to allocate. This must be a power of `2`.</param>
  /// <exception cref="T:System.ArgumentException">`alignment` is not a power of two.</exception>
  /// <exception cref="T:System.OutOfMemoryException">Allocating `byteCount` of memory with `alignment` failed.</exception>
  /// <returns>A pointer to the allocated aligned block of memory.</returns>
  public static void* AlignedAlloc(UIntPtr byteCount, UIntPtr alignment);

  /// <summary>Frees an aligned block of memory.</summary>
  /// <param name="ptr">A pointer to the aligned block of memory that should be freed.</param>
  public static void AlignedFree(void* ptr);

  /// <summary>Reallocates an aligned block of memory of the specified size and alignment, in bytes.</summary>
  /// <param name="ptr">The previously allocated block of memory.</param>
  /// <param name="byteCount">The size, in bytes, of the block to allocate.</param>
  /// <param name="alignment">The alignment, in bytes, of the block to allocate. This must be a power of `2`.</param>
  /// <exception cref="T:System.ArgumentException">`alignment` is not a power of two.</exception>
  /// <exception cref="T:System.OutOfMemoryException">Reallocating `byteCount` of memory with `alignment` failed.</exception>
  /// <returns>A pointer to the reallocated aligned block of memory.</returns>
  public static void* AlignedRealloc(void* ptr, UIntPtr byteCount, UIntPtr alignment);

  /// <summary>Allocates a block of memory of the specified size, in bytes.</summary>
  /// <param name="byteCount">The size, in bytes, of the block to allocate.</param>
  /// <exception cref="T:System.OutOfMemoryException">Allocating `byteCount` of memory failed.</exception>
  /// <returns>A pointer to the allocated block of memory.</returns>
  public static void* Alloc(UIntPtr byteCount);

  /// <summary>Allocates a block of memory of the specified size, in elements.</summary>
  /// <param name="elementCount">The count, in elements, of the block to allocate.</param>
  /// <param name="elementSize">The size, in bytes, of each element in the allocation.</param>
  /// <exception cref="T:System.OutOfMemoryException">Allocating `elementCount` * `elementSize` bytes of memory failed.</exception>
  /// <returns>A pointer to the allocated block of memory.</returns>
  public static void* Alloc(UIntPtr elementCount, UIntPtr elementSize);

  /// <summary>Allocates and zeroes a block of memory of the specified size, in bytes.</summary>
  /// <param name="byteCount">The size, in bytes, of the block to allocate.</param>
  /// <exception cref="T:System.OutOfMemoryException">Allocating `byteCount` of memory failed.</exception>
  /// <returns>A pointer to the allocated and zeroed block of memory.</returns>
  public static void* AllocZeroed(UIntPtr byteCount);

  /// <summary>Allocates and zeroes a block of memory of the specified size, in elements.</summary>
  /// <param name="elementCount">The count, in elements, of the block to allocate.</param>
  /// <param name="elementSize">The size, in bytes, of each element in the allocation.</param>
  /// <exception cref="T:System.OutOfMemoryException">Allocating `elementCount` * `elementSize` bytes of memory failed.</exception>
  /// <returns>A pointer to the allocated and zeroed block of memory.</returns>
  public static void* AllocZeroed(UIntPtr elementCount, UIntPtr elementSize);

  /// <summary>Frees a block of memory.</summary>
  /// <param name="ptr">A pointer to the block of memory that should be freed.</param>
  public static void Free(void* ptr);

  /// <summary>Reallocates a block of memory to be the specified size, in bytes.</summary>
  /// <param name="ptr">The previously allocated block of memory.</param>
  /// <param name="byteCount">The size, in bytes, of the reallocated block.</param>
  /// <exception cref="T:System.OutOfMemoryException">Reallocating `byteCount` of memory failed.</exception>
  /// <returns>A pointer to the reallocated block of memory.</returns>
  public static void* Realloc(void* ptr, UIntPtr byteCount);

  /// <summary>Clears a block of memory.</summary>
  /// <param name="ptr">A pointer to the block of memory that should be cleared.</param>
  /// <param name="byteCount">The size, in bytes, of the block to clear.</param>
  public static void Clear(void* ptr, UIntPtr byteCount);

  /// <summary>Copies a block of memory from memory location `source` to memory location `destination`.</summary>
  /// <param name="source">A pointer to the source of data to be copied.</param>
  /// <param name="destination">A pointer to the destination memory block where the data is to be copied.</param>
  /// <param name="byteCount">The size, in bytes, to be copied from the source location to the destination.</param>
  public static void Copy(void* source, void* destination, UIntPtr byteCount);

  /// <summary>Copies the byte `value` to the first `byteCount` bytes of the memory located at `ptr`.</summary>
  /// <param name="ptr">A pointer to the block of memory to fill.</param>
  /// <param name="byteCount">The number of bytes to be set to `value`.</param>
  /// <param name="value">The value to be set.</param>
  public static void Fill(void* ptr, UIntPtr byteCount, byte value);
}
