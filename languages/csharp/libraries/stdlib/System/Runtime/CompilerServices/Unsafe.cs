using System.Runtime.CompilerServices;

/// <summary>Contains generic, low-level functionality for manipulating managed and unmanaged pointers.</summary>
public class Unsafe {

  /// <summary>Adds a byte offset to the given managed pointer.</summary>
  /// <param name="source">The managed pointer to add the offset to.</param>
  /// <param name="byteOffset">The offset to add.</param>
  /// <returns>A new managed pointer that reflects the addition of the specified byte offset to the source pointer.</returns>
  public static T AddByteOffset<T>(ref T source, IntPtr byteOffset);

  /// <summary>Adds a byte offset to the given managed pointer.</summary>
  /// <param name="source">The managed pointer to add the offset to.</param>
  /// <param name="byteOffset">The offset to add.</param>
  /// <returns>A new managed pointer that reflects the addition of the specified byte offset to the source pointer.</returns>
  public static T AddByteOffset<T>(ref T source, UIntPtr byteOffset);

  /// <summary>Adds an element offset to the given unmanaged pointer.</summary>
  /// <param name="source">The unmanaged pointer to add the offset to.</param>
  /// <param name="elementOffset">The offset to add.</param>
  /// <returns>A new unmanaged pointer that reflects the addition of the specified offset to the source pointer.</returns>
  public static void* Add<T>(void* source, int elementOffset);

  /// <summary>Adds an offset to the given managed pointer.</summary>
  /// <param name="source">The managed pointer to add the offset to.</param>
  /// <param name="elementOffset">The offset to add.</param>
  /// <returns>A new managed pointer that reflects the addition of the specified offset to the source pointer.</returns>
  public static T Add<T>(ref T source, int elementOffset);

  /// <summary>Adds an element offset to the given managed pointer.</summary>
  /// <param name="source">The managed pointer to add the offset to.</param>
  /// <param name="elementOffset">The offset to add.</param>
  /// <returns>A new managed pointer that reflects the addition of the specified offset to the source pointer.</returns>
  public static T Add<T>(ref T source, IntPtr elementOffset);

  /// <summary>Adds an element offset to the given managed pointer.</summary>
  /// <param name="source">The managed pointer to add the offset to.</param>
  /// <param name="elementOffset">The offset to add.</param>
  /// <returns>A new managed pointer that reflects the addition of the specified offset to the source pointer.</returns>
  public static T Add<T>(ref T source, UIntPtr elementOffset);

  /// <summary>Determines whether the specified managed pointers point to the same location.</summary>
  /// <param name="left">The first managed pointer to compare.</param>
  /// <param name="right">The second managed pointer to compare.</param>
  /// <returns>`true` if `left` and `right` point to the same location; otherwise, `false`.</returns>
  public static bool AreSame<T>(in T left, in T right);

  /// <summary>Converts a managed pointer into an unmanaged pointer.</summary>
  /// <param name="value">The managed pointer to convert.</param>
  /// <returns>An unmanaged pointer corresponding to the original source pointer.</returns>
  public static void* AsPointer<T>(in T value);

  /// <summary>Converts an unmanaged pointer into a managed pointer to a value of type `T`.</summary>
  /// <param name="source">The unmanaged pointer to convert.</param>
  /// <returns>A managed pointer to a value of type `T`.</returns>
  public static T AsRef<T>(void* source);

  /// <summary>Reinterprets the given read-only reference as a mutable reference.</summary>
  /// <param name="source">The read-only reference to reinterpret.</param>
  /// <returns>A mutable reference to a value of type `T`.</returns>
  public static T AsRef<T>(in T source);

  /// <summary>Casts the given object to the specified type.</summary>
  /// <param name="o">The object to cast.</param>
  /// <returns>The original object, cast to the given type.</returns>
  public static T As<T>(object o);

  /// <summary>Reinterprets the given managed pointer as a new managed pointer to a value of type `TTo`.</summary>
  /// <param name="source">The managed pointer to reinterpret.</param>
  /// <returns>A managed pointer to a value of type `TTo`.</returns>
  public static TTo As<TFrom,TTo>(ref TFrom source);

  /// <summary>Reinterprets the given value of type `TFrom` as a value of type `TTo`.</summary>
  /// <exception cref="T:System.NotSupportedException">The size of `TFrom` and `TTo` are not the same.</exception>
  /// <returns>A value of type `TTo`.</returns>
  public static TTo BitCast<TFrom,TTo>(TFrom source);

  /// <summary>Determines the byte offset from origin to target from the given managed pointers.</summary>
  /// <param name="origin">The managed pointer to the origin.</param>
  /// <param name="target">The managed pointer to the target.</param>
  /// <returns>The byte offset from origin to target, that is, `target` - `origin`.</returns>
  public static IntPtr ByteOffset<T>(in T origin, in T target);

  /// <summary>Copies bytes from the source address to the destination address.</summary>
  /// <param name="destination">The managed pointer corresponding to the destination address to copy to.</param>
  /// <param name="source">The managed pointer corresponding to the source address to copy from.</param>
  /// <param name="byteCount">The number of bytes to copy.</param>
  public static void CopyBlock(ref byte destination, in byte source, uint byteCount);

  /// <summary>Copies bytes from the source address to the destination address.</summary>
  /// <param name="destination">The unmanaged pointer corresponding to the destination address to copy to.</param>
  /// <param name="source">The unmanaged pointer corresponding to the source address to copy from.</param>
  /// <param name="byteCount">The number of bytes to copy.</param>
  public static void CopyBlock(void* destination, void* source, uint byteCount);

  /// <summary>Copies bytes from the source address to the destination address without assuming architecture dependent alignment of the addresses.</summary>
  /// <param name="destination">The managed pointer corresponding to the destination address to copy to.</param>
  /// <param name="source">The managed pointer corresponding to the source address to copy from.</param>
  /// <param name="byteCount">The number of bytes to copy.</param>
  public static void CopyBlockUnaligned(ref byte destination, in byte source, uint byteCount);

  /// <summary>Copies bytes from the source address to the destination address without assuming architecture dependent alignment of the addresses.</summary>
  /// <param name="destination">The unmanaged pointer corresponding to the destination address to copy to.</param>
  /// <param name="source">The unmanaged pointer corresponding to the source address to copy from.</param>
  /// <param name="byteCount">The number of bytes to copy.</param>
  public static void CopyBlockUnaligned(void* destination, void* source, uint byteCount);

  /// <summary>Copies a value of type `T` to the given location.</summary>
  /// <param name="destination">The location to copy to.</param>
  /// <param name="source">A reference to the value to copy.</param>
  public static void Copy<T>(void* destination, in T source);

  /// <summary>Copies a value of type `T` to the given location.</summary>
  /// <param name="destination">The location to copy to.</param>
  /// <param name="source">A pointer to the value to copy.</param>
  public static void Copy<T>(ref T destination, void* source);

  /// <summary>Initializes a block of memory at the given location with a given initial value.</summary>
  /// <param name="startAddress">The managed pointer referencing the start of the memory block to initialize.</param>
  /// <param name="value">The value to initialize all bytes of the memory block to.</param>
  /// <param name="byteCount">The number of bytes to initialize.</param>
  public static void InitBlock(ref byte startAddress, byte value, uint byteCount);

  /// <summary>Initializes a block of memory at the given location with a given initial value.</summary>
  /// <param name="startAddress">The unmanaged pointer referencing the start of the memory block to initialize.</param>
  /// <param name="value">The value to initialize all bytes of the memory block to.</param>
  /// <param name="byteCount">The number of bytes to initialize.</param>
  public static void InitBlock(void* startAddress, byte value, uint byteCount);

  /// <summary>Initializes a block of memory at the given location with a given initial value without assuming architecture dependent alignment of the address.</summary>
  /// <param name="startAddress">The managed pointer referencing the start of the memory block to initialize.</param>
  /// <param name="value">The value to initialize all bytes of the memory block to.</param>
  /// <param name="byteCount">The number of bytes to initialize.</param>
  public static void InitBlockUnaligned(ref byte startAddress, byte value, uint byteCount);

  /// <summary>Initializes a block of memory at the given location with a given initial value without assuming architecture dependent alignment of the address.</summary>
  /// <param name="startAddress">The unmanaged pointer referencing the start of the memory block to initialize.</param>
  /// <param name="value">The value to initialize all bytes of the memory block to.</param>
  /// <param name="byteCount">The number of bytes to initialize.</param>
  public static void InitBlockUnaligned(void* startAddress, byte value, uint byteCount);

  /// <summary>Returns a value that indicates whether a specified managed pointer is greater than another specified managed pointer.</summary>
  /// <param name="left">The first managed pointer to compare.</param>
  /// <param name="right">The second managed pointer to compare.</param>
  /// <returns>`true` if `left` is greater than `right`; otherwise, `false`.</returns>
  public static bool IsAddressGreaterThan<T>(in T left, in T right);

  /// <summary>Determines whether the memory address referenced by `left` is greater than or equal to the memory address referenced by `right`.</summary>
  public static bool IsAddressGreaterThanOrEqualTo<T>(in T left, in T right);

  /// <summary>Returns a value that indicates whether a specified managed pointer is less than another specified managed pointer.</summary>
  /// <param name="left">The first managed pointer to compare.</param>
  /// <param name="right">The second managed pointer to compare.</param>
  /// <returns>`true` if `left` is less than `right`; otherwise, `false`.</returns>
  public static bool IsAddressLessThan<T>(in T left, in T right);

  /// <summary>Determines whether the memory address referenced by `left` is less than or equal to the memory address referenced by `right`.</summary>
  public static bool IsAddressLessThanOrEqualTo<T>(in T left, in T right);

  /// <summary>Determines if a given managed pointer to a value of type `T` is a null reference.</summary>
  /// <param name="source">The managed pointer to check.</param>
  /// <returns>`true` if `source` is a null reference; otherwise, `false`.</returns>
  public static bool IsNullRef<T>(in T source);

  /// <summary>Returns a null managed pointer to a value of type `T`.</summary>
  /// <returns>A null managed pointer to a value of type `T`.</returns>
  public static T NullRef<T>();

  /// <summary>Reads a value of type `T` from the given address without assuming architecture dependent alignment of the source address.</summary>
  /// <param name="source">A managed pointer containing the address to read from.</param>
  /// <returns>A value of type `T` read from the given address.</returns>
  public static T ReadUnaligned<T>(in byte source);

  /// <summary>Reads a value of type `T` from the given location without assuming architecture dependent alignment of the source address.</summary>
  /// <param name="source">An unmanaged pointer containing the address to read from.</param>
  /// <returns>A value of type `T` read from the given location.</returns>
  public static T ReadUnaligned<T>(void* source);

  /// <summary>Reads a value of type `T` from the given location.</summary>
  /// <param name="source">An unmanaged pointer containing the address to read from.</param>
  /// <returns>A value of type `T` read from the given location.</returns>
  public static T Read<T>(void* source);

  /// <summary>Returns the size of a value of the given type parameter.</summary>
  /// <returns>The size, in bytes, of a value of type `T`.</returns>
  public static int SizeOf<T>();

  /// <summary>Bypasses definite assignment rules for a given reference.</summary>
  /// <param name="value">The reference whose initialization should be skipped.</param>
  public static void SkipInit<T>(out T value);

  /// <summary>Subtracts a byte offset from the given managed pointer.</summary>
  /// <param name="source">The managed pointer to subtract the offset from.</param>
  /// <param name="byteOffset">The offset to subtract.</param>
  /// <returns>A new managed pointer that reflects the subtraction of the specified byte offset from the source pointer.</returns>
  public static T SubtractByteOffset<T>(ref T source, IntPtr byteOffset);

  /// <summary>Subtracts a byte offset from the given managed pointer.</summary>
  /// <param name="source">The managed pointer to subtract the offset from.</param>
  /// <param name="byteOffset">The offset to subtract.</param>
  /// <returns>A new managed pointer that reflects the subtraction of the specified byte offset from the source pointer.</returns>
  public static T SubtractByteOffset<T>(ref T source, UIntPtr byteOffset);

  /// <summary>Subtracts an element offset from the given unmanaged pointer.</summary>
  /// <param name="source">The unmanaged pointer to subtract the offset from.</param>
  /// <param name="elementOffset">The offset to subtract.</param>
  /// <returns>A new unmanaged pointer that reflects the subtraction of the specified offset from the source pointer.</returns>
  public static void* Subtract<T>(void* source, int elementOffset);

  /// <summary>Subtracts an offset from the given managed pointer.</summary>
  /// <param name="source">The managed pointer to subtract the offset from.</param>
  /// <param name="elementOffset">The offset to subtract.</param>
  /// <returns>A new managed pointer that reflects the subtraction of the specified offset from the source pointer.</returns>
  public static T Subtract<T>(ref T source, int elementOffset);

  /// <summary>Subtracts an element offset from the given managed pointer.</summary>
  /// <param name="source">The managed pointer to subtract the offset from.</param>
  /// <param name="elementOffset">The offset to subtract.</param>
  /// <returns>A new managed pointer that reflects the subtraction of the specified offset from the source pointer.</returns>
  public static T Subtract<T>(ref T source, IntPtr elementOffset);

  /// <summary>Subtracts an element offset from the given managed pointer.</summary>
  /// <param name="source">The managed pointer to subtract the offset from.</param>
  /// <param name="elementOffset">The offset to subtract.</param>
  /// <returns>A new managed pointer that reflects the subtraction of the specified offset from the source pointer.</returns>
  public static T Subtract<T>(ref T source, UIntPtr elementOffset);

  /// <summary>Returns a `mutable ref` to a boxed value.</summary>
  /// <param name="box">The value to unbox.</param>
  /// <exception cref="T:System.NullReferenceException">`box` is `null`, and `T` is a non-nullable value type.</exception>
  /// <exception cref="T:System.InvalidCastException">`box` is not a boxed value type. -or- `box` is not a boxed `T`.</exception>
  /// <exception cref="T:System.TypeLoadException">`T` cannot be found.</exception>
  /// <returns>A `mutable ref` to the boxed value `box`.</returns>
  public static T Unbox<T>(object box);

  /// <summary>Writes a value of type `T` to the given location without assuming architecture dependent alignment of the destination address.</summary>
  /// <param name="destination">A managed pointer containing the address to write to.</param>
  /// <param name="value">The value to write.</param>
  public static void WriteUnaligned<T>(ref byte destination, T value);

  /// <summary>Writes a value of type `T` to the given location without assuming architecture dependent alignment of the destination address.</summary>
  /// <param name="destination">A managed pointer containing the address to write to.</param>
  /// <param name="value">The value to write.</param>
  public static void WriteUnaligned<T>(void* destination, T value);

  /// <summary>Writes a value of type `T` to the given location.</summary>
  /// <param name="destination">The location to write to.</param>
  /// <param name="value">The value to write.</param>
  public static void Write<T>(void* destination, T value);
}
