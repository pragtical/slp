using System.Runtime.InteropServices;

/// <summary>Provides methods to interoperate with `System.Memory`, `System.ReadOnlyMemory`, `System.Span`, and `System.ReadOnlySpan`.</summary>
public class MemoryMarshal {

  /// <summary>Casts a `System.ReadOnlySpan` of one primitive type, `T`, to a `ReadOnlySpan&lt;Byte&gt;`.</summary>
  /// <param name="span">The source slice to convert.</param>
  /// <exception cref="T:System.ArgumentException">`T` contains managed object references.</exception>
  /// <exception cref="T:System.OverflowException">The `System.ReadOnlySpan.Length` property of the new `System.ReadOnlySpan` would exceed `System.Int32.MaxValue`</exception>
  /// <returns>A read-only span of type `System.Byte`.</returns>
  public static ReadOnlySpan<byte> AsBytes<T>(ReadOnlySpan<T> span);

  /// <summary>Casts a `System.Span` of one primitive type, `T`, to a `Span&lt;Byte&gt;`.</summary>
  /// <param name="span">The source slice to convert.</param>
  /// <exception cref="T:System.ArgumentException">`T` contains managed object references.</exception>
  /// <exception cref="T:System.OverflowException">The `System.ReadOnlySpan.Length` property of the new `System.ReadOnlySpan` would exceed `System.Int32.MaxValue`</exception>
  /// <returns>A span of type `System.Byte`.</returns>
  public static Span<byte> AsBytes<T>(Span<T> span);

  /// <summary>Creates a `System.Memory` instance from a `System.ReadOnlyMemory`.</summary>
  /// <param name="memory">The read-only memory buffer.</param>
  /// <returns>A memory block that represents the same memory as the `System.ReadOnlyMemory`.</returns>
  public static Memory<T> AsMemory<T>(ReadOnlyMemory<T> memory);

  /// <summary>Reinterprets a read-only span of bytes as a read-only reference to the structure of type `T`.</summary>
  /// <param name="span">The read-only span to reinterpret.</param>
  /// <exception cref="T:System.ArgumentException">`T` contains managed object references.</exception>
  /// <returns>The read-only reference to the structure of type `T`.</returns>
  public static T AsRef<T>(ReadOnlySpan<byte> span);

  /// <summary>Reinterprets a span of bytes as a reference to the structure of type `T`.</summary>
  /// <param name="span">The span to reinterpret.</param>
  /// <exception cref="T:System.ArgumentException">`T` contains managed object references.</exception>
  /// <returns>The reference to the structure of type `T`.</returns>
  public static T AsRef<T>(Span<byte> span);

  /// <summary>Casts a read-only span of one primitive type to a read-only span of another primitive type.</summary>
  /// <param name="span">The source slice to convert.</param>
  /// <exception cref="T:System.ArgumentException">`TFrom` or `TTo` contains managed object references.</exception>
  /// <exception cref="T:System.OverflowException">The `System.ReadOnlySpan.Length` property of the new `System.ReadOnlySpan` would exceed `System.Int32.MaxValue`.</exception>
  /// <returns>The converted read-only span.</returns>
  public static ReadOnlySpan<TTo> Cast<TFrom,TTo>(ReadOnlySpan<TFrom> span);

  /// <summary>Casts a span of one primitive type to a span of another primitive type.</summary>
  /// <param name="span">The source slice to convert.</param>
  /// <exception cref="T:System.ArgumentException">`TFrom` or `TTo` contains managed object references.</exception>
  /// <exception cref="T:System.OverflowException">The `System.ReadOnlySpan.Length` property of the new `System.ReadOnlySpan` would exceed `System.Int32.MaxValue`.</exception>
  /// <returns>The converted span.</returns>
  public static Span<TTo> Cast<TFrom,TTo>(Span<TFrom> span);

  /// <summary>Creates a new memory buffer over the portion of the pre-pinned target array beginning at the `start` index and consisting of `length` items.</summary>
  /// <param name="array">The pre-pinned source array.</param>
  /// <param name="start">The index of `array` at which to begin the memory block.</param>
  /// <param name="length">The number of items to include in the memory block.</param>
  /// <exception cref="T:System.ArrayTypeMismatchException">`array` is covariant, and the type of `array` is not exactly `T[]`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `start` or the end index is not in the range of 0 to `System.Array.Length`.</exception>
  /// <returns>A block of memory over the specified elements of `array`. If `array` is `null`, or if `start` and `length` are 0, the method returns a `System.Memory` instance of `System.Memory.Length` zero.</returns>
  public static Memory<T> CreateFromPinnedArray<T>(T[] array, int start, int length);

  /// <summary>Creates a new read-only span for a null-terminated sequence of bytes.</summary>
  /// <param name="value">The pointer to the null-terminated sequence of bytes.</param>
  /// <exception cref="T:System.ArgumentException">The `System.ReadOnlySpan.Length` property of the new `System.ReadOnlySpan` would exceed `System.Int32.MaxValue`.</exception>
  /// <returns>A read-only span representing the specified sequence of bytes, or an empty span if the pointer is `null`.</returns>
  public static ReadOnlySpan<byte> CreateReadOnlySpanFromNullTerminated(byte* value);

  /// <summary>Creates a new read-only span for a null-terminated string.</summary>
  /// <param name="value">The pointer to the null-terminated string of characters.</param>
  /// <exception cref="T:System.ArgumentException">The `System.ReadOnlySpan.Length` property of the new `System.ReadOnlySpan` would exceed `System.Int32.MaxValue`.</exception>
  /// <returns>A read-only span representing the specified null-terminated string, or an empty span if the pointer is `null`.</returns>
  public static ReadOnlySpan<char> CreateReadOnlySpanFromNullTerminated(char* value);

  /// <summary>Creates a new read-only span over a portion of a regular managed object.</summary>
  /// <param name="reference">A reference to data.</param>
  /// <param name="length">The number of `T` elements that `reference` contains.</param>
  /// <returns>A read-only span.</returns>
  public static ReadOnlySpan<T> CreateReadOnlySpan<T>(in T reference, int length);

  /// <summary>Creates a new span over a portion of a regular managed object.</summary>
  /// <param name="reference">A reference to data.</param>
  /// <param name="length">The number of `T` elements that `reference` contains.</param>
  /// <returns>A span.</returns>
  public static Span<T> CreateSpan<T>(ref T reference, int length);

  /// <summary>Returns a reference to the 0th element of `array`. If the array is empty, returns a reference to where the 0th element would have been stored. Such a reference may be used for pinning but must never be dereferenced.</summary>
  /// <param name="array">The array to analyze.</param>
  /// <exception cref="T:System.NullReferenceException">`array` is `null`.</exception>
  /// <returns>A reference to the 0th element of `array`.</returns>
  public static byte GetArrayDataReference(Array array);

  /// <summary>Returns a reference to the 0th element of `array`. If the array is empty, returns a reference to where the 0th element would have been stored. Such a reference may be used for pinning but must never be dereferenced.</summary>
  /// <param name="array">The array to analyze.</param>
  /// <exception cref="T:System.NullReferenceException">`array` is `null`.</exception>
  /// <returns>Reference to the 0th element in `array`.</returns>
  public static T GetArrayDataReference<T>(T[] array);

  /// <summary>Returns a reference to the element of the read-only span at index 0.</summary>
  /// <param name="span">The read-only span from which the reference is retrieved.</param>
  /// <returns>A reference to the element at index 0.</returns>
  public static T GetReference<T>(ReadOnlySpan<T> span);

  /// <summary>Returns a reference to the element of the span at index 0.</summary>
  /// <param name="span">The span from which the reference is retrieved.</param>
  /// <returns>A reference to the element at index 0.</returns>
  public static T GetReference<T>(Span<T> span);

  /// <summary>Reads a structure of type `T` out of a read-only span of bytes.</summary>
  /// <param name="source">A read-only span.</param>
  /// <exception cref="T:System.ArgumentException">`T` contains managed object references.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is smaller than `T`'s length in bytes.</exception>
  /// <returns>The structure retrieved from the read-only span.</returns>
  public static T Read<T>(ReadOnlySpan<byte> source);

  /// <summary>Creates an `System.Collections.Generic.IEnumerable` view of the given read-only memory buffer.</summary>
  /// <param name="memory">A read-only memory buffer.</param>
  /// <returns>An enumerable view of `memory`.</returns>
  public static IEnumerable<T> ToEnumerable<T>(ReadOnlyMemory<T> memory);

  /// <summary>Tries to get an array segment from the underlying memory buffer. The return value indicates the success of the operation.</summary>
  /// <param name="memory">A read-only memory buffer.</param>
  /// <param name="segment">When this method returns, contains the array segment retrieved from the underlying read-only memory buffer. If the method fails, the method returns a default array segment.</param>
  /// <returns>`true` if the method call succeeds; `false` otherwise.</returns>
  public static bool TryGetArray<T>(ReadOnlyMemory<T> memory, out ArraySegment<T> segment);

  /// <summary>Tries to retrieve a `System.Buffers.MemoryManager` from the underlying read-only memory buffer.</summary>
  /// <param name="memory">The read-only memory buffer for which to get the memory manager.</param>
  /// <param name="manager">When the method returns, the manager of `memory`.</param>
  /// <returns>`true` if the method retrieved the memory manager; otherwise, `false`.</returns>
  public static bool TryGetMemoryManager<T,TManager>(ReadOnlyMemory<T> memory, out TManager manager);

  /// <summary>Tries to retrieve a `System.Buffers.MemoryManager`, start index, and length from the underlying read-only memory buffer.</summary>
  /// <param name="memory">The read-only memory buffer for which to get the memory manager.</param>
  /// <param name="manager">When the method returns, the manager of `memory`.</param>
  /// <param name="start">When the method returns, the offset from the start of the `manager` that the `memory` represents.</param>
  /// <param name="length">When the method returns, the length of the `manager` that the `memory` represents.</param>
  /// <returns>`true` if the method succeeded; otherwise, `false`.</returns>
  public static bool TryGetMemoryManager<T,TManager>(ReadOnlyMemory<T> memory, out TManager manager, out int start, out int length);

  /// <summary>Tries to get the underlying string from a `System.ReadOnlyMemory&lt;Char&gt;`.</summary>
  /// <param name="memory">Read-only memory containing a block of characters.</param>
  /// <param name="text">When the method returns, the string contained in the memory buffer.</param>
  /// <param name="start">The starting location in `text`.</param>
  /// <param name="length">The number of characters in `text`.</param>
  /// <returns>`true` if the method successfully retrieves the underlying string; otherwise, `false`.</returns>
  public static bool TryGetString(ReadOnlyMemory<char> memory, out string text, out int start, out int length);

  /// <summary>Tries to read a structure of type `T` from a read-only span of bytes.</summary>
  /// <param name="source">A read-only span of bytes.</param>
  /// <param name="value">When the method returns, an instance of `T`.</param>
  /// <exception cref="T:System.ArgumentException">`T` contains managed object references.</exception>
  /// <returns>`true` if the method succeeds in retrieving an instance of the structure; otherwise, `false`.</returns>
  public static bool TryRead<T>(ReadOnlySpan<byte> source, out T value);

  /// <summary>Tries to write a structure of type `T` into a span of bytes.</summary>
  /// <param name="destination">The span of bytes to contain the structure.</param>
  /// <param name="value">The structure to be written to the span.</param>
  /// <exception cref="T:System.ArgumentException">`T` contains managed object references.</exception>
  /// <returns>`true` if the write operation succeeded; otherwise, `false`. The method returns `false` if the span is too small to contain `T`.</returns>
  public static bool TryWrite<T>(Span<byte> destination, in T value);

  /// <summary>Writes a structure of type `T` into a span of bytes.</summary>
  /// <param name="destination">The span of bytes to contain the structure.</param>
  /// <param name="value">The structure to be written to the span.</param>
  /// <exception cref="T:System.ArgumentException">`T` contains managed object references.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain `value`.</exception>
  public static void Write<T>(Span<byte> destination, in T value);
}
