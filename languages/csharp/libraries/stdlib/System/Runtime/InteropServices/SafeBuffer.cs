using System.Runtime.InteropServices;

/// <summary>Provides a controlled memory buffer that can be used for reading and writing. Attempts to access memory outside the controlled buffer (underruns and overruns) raise exceptions.</summary>
public class SafeBuffer : SafeHandleZeroOrMinusOneIsInvalid {

  /// <summary>Gets the size of the buffer, in bytes.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `erload:System.Runtime.InteropServices.SafeBuffer.Initialize` method has not been called.</exception>
  /// <returns>The number of bytes in the memory buffer.</returns>
  public ulong ByteLength { get; }

  /// <summary>Obtains a pointer from a `System.Runtime.InteropServices.SafeBuffer` object for a block of memory.</summary>
  /// <param name="pointer">A byte pointer, passed by reference, to receive the pointer from within the `System.Runtime.InteropServices.SafeBuffer` object. You must set this pointer to `null` before you call this method.</param>
  /// <exception cref="T:System.InvalidOperationException">The `erload:System.Runtime.InteropServices.SafeBuffer.Initialize` method has not been called.</exception>
  public void AcquirePointer(ref byte* pointer);

  /// <summary>Specifies the allocation size of the memory buffer by using the specified number of elements and element size. You must call this method before you use the `System.Runtime.InteropServices.SafeBuffer` instance.</summary>
  /// <param name="numElements">The number of elements in the buffer.</param>
  /// <param name="sizeOfEachElement">The size of each element in the buffer.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`numElements` is less than zero. -or- `sizeOfEachElement` is less than zero. -or- `numElements` multiplied by `sizeOfEachElement` is greater than the available address space.</exception>
  public void Initialize(uint numElements, uint sizeOfEachElement);

  /// <summary>Defines the allocation size of the memory region in bytes. You must call this method before you use the `System.Runtime.InteropServices.SafeBuffer` instance.</summary>
  /// <param name="numBytes">The number of bytes in the buffer.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`numBytes` is less than zero. -or- `numBytes` is greater than the available address space.</exception>
  public void Initialize(ulong numBytes);

  /// <summary>Defines the allocation size of the memory region by specifying the number of value types. You must call this method before you use the `System.Runtime.InteropServices.SafeBuffer` instance.</summary>
  /// <param name="numElements">The number of elements of the value type to allocate memory for.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`numElements` is less than zero. -or- `numElements` multiplied by the size of each element is greater than the available address space.</exception>
  public void Initialize<T>(uint numElements);

  /// <summary>Reads the specified number of value types from memory starting at the offset, and writes them into an array starting at the index.</summary>
  /// <param name="byteOffset">The location from which to start reading.</param>
  /// <param name="array">The output array to write to.</param>
  /// <param name="index">The location in the output array to begin writing to.</param>
  /// <param name="count">The number of value types to read from the input array and to write to the output array.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `count` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The length of the array minus the index is less than `count`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `erload:System.Runtime.InteropServices.SafeBuffer.Initialize` method has not been called.</exception>
  public void ReadArray<T>(ulong byteOffset, T[] array, int index, int count);

  /// <summary>Reads value types from memory starting at the offset, and writes them into a span. The number of value types that will be read is determined by the length of the span.</summary>
  /// <param name="byteOffset">The location from which to start reading.</param>
  /// <param name="buffer">The output span to write to.</param>
  public void ReadSpan<T>(ulong byteOffset, Span<T> buffer);

  /// <summary>Reads a value type from memory at the specified offset.</summary>
  /// <param name="byteOffset">The location from which to read the value type. You may have to consider alignment issues.</param>
  /// <exception cref="T:System.InvalidOperationException">The `erload:System.Runtime.InteropServices.SafeBuffer.Initialize` method has not been called.</exception>
  /// <returns>The value type that was read from memory.</returns>
  public T Read<T>(ulong byteOffset);

  /// <summary>Releases a pointer that was obtained by the `System.Runtime.InteropServices.SafeBuffer.AcquirePointer(System.Byte*@)` method.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `erload:System.Runtime.InteropServices.SafeBuffer.Initialize` method has not been called.</exception>
  public void ReleasePointer();

  /// <summary>Writes the specified number of value types to a memory location by reading bytes starting from the specified location in the input array.</summary>
  /// <param name="byteOffset">The location in memory to write to.</param>
  /// <param name="array">The input array.</param>
  /// <param name="index">The offset in the array to start reading from.</param>
  /// <param name="count">The number of value types to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">The length of the input array minus `index` is less than `count`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `erload:System.Runtime.InteropServices.SafeBuffer.Initialize` method has not been called.</exception>
  public void WriteArray<T>(ulong byteOffset, T[] array, int index, int count);

  /// <summary>Writes the value types from a read-only span to a memory location.</summary>
  /// <param name="byteOffset">The location in memory to write to.</param>
  /// <param name="data">The input span.</param>
  public void WriteSpan<T>(ulong byteOffset, ReadOnlySpan<T> data);

  /// <summary>Writes a value type to memory at the given location.</summary>
  /// <param name="byteOffset">The location at which to start writing. You may have to consider alignment issues.</param>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.InvalidOperationException">The `erload:System.Runtime.InteropServices.SafeBuffer.Initialize` method has not been called.</exception>
  public void Write<T>(ulong byteOffset, T value);
}
