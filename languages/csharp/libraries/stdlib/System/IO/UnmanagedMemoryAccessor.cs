using System.IO;

/// <summary>Provides random access to unmanaged blocks of memory from managed code.</summary>
public class UnmanagedMemoryAccessor {

  /// <summary>Determines whether the accessor is readable.</summary>
  /// <returns>`true` if the accessor is readable; otherwise, `false`.</returns>
  public bool CanRead { get; }

  /// <summary>Determines whether the accessory is writable.</summary>
  /// <returns>`true` if the accessor is writable; otherwise, `false`.</returns>
  public bool CanWrite { get; }

  /// <summary>Gets the capacity of the accessor.</summary>
  /// <returns>The capacity of the accessor.</returns>
  public long Capacity { get; }

  /// <summary>Initializes a new instance of the `System.IO.UnmanagedMemoryAccessor` class with a specified buffer, offset, and capacity.</summary>
  /// <param name="buffer">The buffer to contain the accessor.</param>
  /// <param name="offset">The byte at which to start the accessor.</param>
  /// <param name="capacity">The size, in bytes, of memory to allocate.</param>
  /// <exception cref="T:System.ArgumentException">`offset` plus `capacity` is greater than `buffer`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `capacity` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">`offset` plus `capacity` would wrap around the high end of the address space.</exception>
  public UnmanagedMemoryAccessor(SafeBuffer buffer, long offset, long capacity);

  /// <summary>Initializes a new instance of the `System.IO.UnmanagedMemoryAccessor` class with a specified buffer, offset, capacity, and access right.</summary>
  /// <param name="buffer">The buffer to contain the accessor.</param>
  /// <param name="offset">The byte at which to start the accessor.</param>
  /// <param name="capacity">The size, in bytes, of memory to allocate.</param>
  /// <param name="access">The type of access allowed to the memory. The default is `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.ReadWrite`.</param>
  /// <exception cref="T:System.ArgumentException">`offset` plus `capacity` is greater than `buffer`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `capacity` is less than zero. -or- `access` is not a valid `System.IO.MemoryMappedFiles.MemoryMappedFileAccess` enumeration value.</exception>
  /// <exception cref="T:System.InvalidOperationException">`offset` plus `capacity` would wrap around the high end of the address space.</exception>
  public UnmanagedMemoryAccessor(SafeBuffer buffer, long offset, long capacity, FileAccess access);

  /// <summary>Releases all resources used by the `System.IO.UnmanagedMemoryAccessor`.</summary>
  public void Dispose();

  /// <summary>Reads structures of type `T` from the accessor into an array of type `T`.</summary>
  /// <param name="position">The number of bytes in the accessor at which to begin reading.</param>
  /// <param name="array">The array to contain the structures read from the accessor.</param>
  /// <param name="offset">The index in `array` in which to place the first copied structure.</param>
  /// <param name="count">The number of structures of type `T` to read from the accessor.</param>
  /// <exception cref="T:System.ArgumentException">`array` is not large enough to contain `count` of structures (starting from `position`).</exception>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  /// <returns>The number of structures read into `array`. This value can be less than `count` if there are fewer structures available, or zero if the end of the accessor is reached.</returns>
  public int ReadArray<T>(long position, T[] array, int offset, int count);

  /// <summary>Reads a Boolean value from the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin reading.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to read a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  /// <returns>`true` or `false`.</returns>
  public bool ReadBoolean(long position);

  /// <summary>Reads a byte value from the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin reading.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to read a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  /// <returns>The value that was read.</returns>
  public byte ReadByte(long position);

  /// <summary>Reads a character from the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin reading.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to read a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  /// <returns>The value that was read.</returns>
  public char ReadChar(long position);

  /// <summary>Reads a decimal value from the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin reading.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to read a value. -or- The decimal to read is invalid.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  /// <returns>The value that was read.</returns>
  public decimal ReadDecimal(long position);

  /// <summary>Reads a double-precision floating-point value from the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin reading.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to read a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  /// <returns>The value that was read.</returns>
  public double ReadDouble(long position);

  /// <summary>Reads a 16-bit integer from the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin reading.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to read a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  /// <returns>The value that was read.</returns>
  public short ReadInt16(long position);

  /// <summary>Reads a 32-bit integer from the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin reading.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to read a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  /// <returns>The value that was read.</returns>
  public int ReadInt32(long position);

  /// <summary>Reads a 64-bit integer from the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin reading.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to read a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  /// <returns>The value that was read.</returns>
  public long ReadInt64(long position);

  /// <summary>Reads an 8-bit signed integer from the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin reading.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to read a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  /// <returns>The value that was read.</returns>
  public sbyte ReadSByte(long position);

  /// <summary>Reads a single-precision floating-point value from the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin reading.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to read a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  /// <returns>The value that was read.</returns>
  public float ReadSingle(long position);

  /// <summary>Reads an unsigned 16-bit integer from the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin reading.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to read a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  /// <returns>The value that was read.</returns>
  public ushort ReadUInt16(long position);

  /// <summary>Reads an unsigned 32-bit integer from the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin reading.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to read a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  /// <returns>The value that was read.</returns>
  public uint ReadUInt32(long position);

  /// <summary>Reads an unsigned 64-bit integer from the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin reading.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to read a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  /// <returns>The value that was read.</returns>
  public ulong ReadUInt64(long position);

  /// <summary>Reads a structure of type `T` from the accessor into a provided reference.</summary>
  /// <param name="position">The position in the accessor at which to begin reading.</param>
  /// <param name="structure">The structure to contain the read data.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to read in a structure of type `T`. -or- `T` is a value type that contains one or more reference types.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  public void Read<T>(long position, out T structure);

  /// <summary>Writes a Boolean value into the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin writing.</param>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to write a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  public void Write(long position, bool value);

  /// <summary>Writes a byte value into the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin writing.</param>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to write a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  public void Write(long position, byte value);

  /// <summary>Writes a character into the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin writing.</param>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to write a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  public void Write(long position, char value);

  /// <summary>Writes a decimal value into the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin writing.</param>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to write a value. -or- The decimal is invalid.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  public void Write(long position, decimal value);

  /// <summary>Writes a `System.Double` value into the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin writing.</param>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to write a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  public void Write(long position, double value);

  /// <summary>Writes a 16-bit integer into the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin writing.</param>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to write a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  public void Write(long position, short value);

  /// <summary>Writes a 32-bit integer into the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin writing.</param>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to write a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  public void Write(long position, int value);

  /// <summary>Writes a 64-bit integer into the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin writing.</param>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after position to write a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  public void Write(long position, long value);

  /// <summary>Writes an 8-bit integer into the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin writing.</param>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to write a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  public void Write(long position, sbyte value);

  /// <summary>Writes a `System.Single` into the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin writing.</param>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to write a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  public void Write(long position, float value);

  /// <summary>Writes an unsigned 16-bit integer into the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin writing.</param>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to write a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  public void Write(long position, ushort value);

  /// <summary>Writes an unsigned 32-bit integer into the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin writing.</param>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to write a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  public void Write(long position, uint value);

  /// <summary>Writes an unsigned 64-bit integer into the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin writing.</param>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes after `position` to write a value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  public void Write(long position, ulong value);

  /// <summary>Writes structures from an array of type `T` into the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin writing.</param>
  /// <param name="array">The array to write into the accessor.</param>
  /// <param name="offset">The index in `array` to start writing from.</param>
  /// <param name="count">The number of structures in `array` to write.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes in the accessor after `position` to write the number of structures specified by `count`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor. -or- `offset` or `count` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  public void WriteArray<T>(long position, T[] array, int offset, int count);

  /// <summary>Writes a structure into the accessor.</summary>
  /// <param name="position">The number of bytes into the accessor at which to begin writing.</param>
  /// <param name="structure">The structure to write.</param>
  /// <exception cref="T:System.ArgumentException">There are not enough bytes in the accessor after `position` to write a structure of type `T`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is less than zero or greater than the capacity of the accessor.</exception>
  /// <exception cref="T:System.NotSupportedException">The accessor does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The accessor has been disposed.</exception>
  public void Write<T>(long position, ref T structure);
}
