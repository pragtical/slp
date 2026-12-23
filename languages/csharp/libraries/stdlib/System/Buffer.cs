using System;

/// <summary>Manipulates arrays of primitive types.</summary>
public class Buffer {

  /// <summary>Copies a specified number of bytes from a source array starting at a particular offset to a destination array starting at a particular offset.</summary>
  /// <param name="src">The source buffer.</param>
  /// <param name="srcOffset">The zero-based byte offset into `src`.</param>
  /// <param name="dst">The destination buffer.</param>
  /// <param name="dstOffset">The zero-based byte offset into `dst`.</param>
  /// <param name="count">The number of bytes to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">`src` or `dst` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`src` or `dst` is not an array of primitives. -or- The number of bytes in `src` is less than `srcOffset` plus `count`. -or- The number of bytes in `dst` is less than `dstOffset` plus `count`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`srcOffset`, `dstOffset`, or `count` is less than 0.</exception>
  public static void BlockCopy(Array src, int srcOffset, Array dst, int dstOffset, int count);

  /// <summary>Returns the number of bytes in the specified array.</summary>
  /// <param name="array">An array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is not a primitive.</exception>
  /// <exception cref="T:System.OverflowException">`array` is larger than 2 gigabytes (GB).</exception>
  /// <returns>The number of bytes in the array.</returns>
  public static int ByteLength(Array array);

  /// <summary>Retrieves the byte at the specified location in the specified array.</summary>
  /// <param name="array">An array.</param>
  /// <param name="index">A location in the array.</param>
  /// <exception cref="T:System.ArgumentException">`array` is not a primitive.</exception>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is negative or greater than the length of `array`.</exception>
  /// <exception cref="T:System.OverflowException">`array` is larger than 2 gigabytes (GB).</exception>
  /// <returns>The byte at the specified location in the array.</returns>
  public static byte GetByte(Array array, int index);

  /// <summary>Copies a number of bytes specified as a long integer value from one address in memory to another. This API is not CLS-compliant.</summary>
  /// <param name="source">The address of the bytes to copy.</param>
  /// <param name="destination">The target address.</param>
  /// <param name="destinationSizeInBytes">The number of bytes available in the destination memory block.</param>
  /// <param name="sourceBytesToCopy">The number of bytes to copy.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`sourceBytesToCopy` is greater than `destinationSizeInBytes`.</exception>
  public static void MemoryCopy(void* source, void* destination, long destinationSizeInBytes, long sourceBytesToCopy);

  /// <summary>Copies a number of bytes specified as an unsigned long integer value from one address in memory to another. This API is not CLS-compliant.</summary>
  /// <param name="source">The address of the bytes to copy.</param>
  /// <param name="destination">The target address.</param>
  /// <param name="destinationSizeInBytes">The number of bytes available in the destination memory block.</param>
  /// <param name="sourceBytesToCopy">The number of bytes to copy.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`sourceBytesToCopy` is greater than `destinationSizeInBytes`.</exception>
  public static void MemoryCopy(void* source, void* destination, ulong destinationSizeInBytes, ulong sourceBytesToCopy);

  /// <summary>Assigns a specified value to a byte at a particular location in a specified array.</summary>
  /// <param name="array">An array.</param>
  /// <param name="index">A location in the array.</param>
  /// <param name="value">A value to assign.</param>
  /// <exception cref="T:System.ArgumentException">`array` is not a primitive.</exception>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is negative or greater than the length of `array`.</exception>
  /// <exception cref="T:System.OverflowException">`array` is larger than 2 gigabytes (GB).</exception>
  public static void SetByte(Array array, int index, byte value);
}
