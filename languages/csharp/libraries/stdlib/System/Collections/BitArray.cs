using System.Collections;

/// <summary>Manages a compact array of bit values, which are represented as Booleans, where `true` indicates that the bit is on (1) and `false` indicates the bit is off (0).</summary>
public class BitArray {

  /// <summary>Gets the number of elements contained in the `System.Collections.BitArray`.</summary>
  /// <returns>The number of elements contained in the `System.Collections.BitArray`.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether the `System.Collections.BitArray` is read-only.</summary>
  /// <returns>This property is always `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets a value indicating whether access to the `System.Collections.BitArray` is synchronized (thread safe).</summary>
  /// <returns>This property is always `false`.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets or sets the value of the bit at a specific position in the `System.Collections.BitArray`.</summary>
  /// <param name="index">The zero-based index of the value to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is equal to or greater than `System.Collections.BitArray.Count`.</exception>
  /// <returns>The value of the bit at position `index`.</returns>
  public bool Item { get; set; }

  /// <summary>Gets or sets the number of elements in the `System.Collections.BitArray`.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The property is set to a value that is less than zero.</exception>
  /// <returns>The number of elements in the `System.Collections.BitArray`.</returns>
  public int Length { get; set; }

  /// <summary>Gets an object that can be used to synchronize access to the `System.Collections.BitArray`.</summary>
  /// <returns>An object that can be used to synchronize access to the `System.Collections.BitArray`.</returns>
  public object SyncRoot { get; }

  /// <summary>Initializes a new instance of the `System.Collections.BitArray` class that contains bit values copied from the specified array of Booleans.</summary>
  /// <param name="values">An array of Booleans to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">`values` is `null`.</exception>
  public BitArray(bool[] values);

  /// <summary>Initializes a new instance of the `System.Collections.BitArray` class that contains bit values copied from the specified array of bytes.</summary>
  /// <param name="bytes">An array of bytes containing the values to copy, where each byte represents eight consecutive bits.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The length of `bytes` is greater than `System.Int32.MaxValue`.</exception>
  public BitArray(byte[] bytes);

  /// <summary>Initializes a new instance of the `System.Collections.BitArray` class that contains bit values copied from the specified `System.Collections.BitArray`.</summary>
  /// <param name="bits">The `System.Collections.BitArray` to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">`bits` is `null`.</exception>
  public BitArray(BitArray bits);

  /// <summary>Initializes a new instance of the `System.Collections.BitArray` class that can hold the specified number of bit values, which are initially set to `false`.</summary>
  /// <param name="length">The number of bit values in the new `System.Collections.BitArray`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is less than zero.</exception>
  public BitArray(int length);

  /// <summary>Initializes a new instance of the `System.Collections.BitArray` class that can hold the specified number of bit values, which are initially set to the specified value.</summary>
  /// <param name="length">The number of bit values in the new `System.Collections.BitArray`.</param>
  /// <param name="defaultValue">The Boolean value to assign to each bit.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is less than zero.</exception>
  public BitArray(int length, bool defaultValue);

  /// <summary>Initializes a new instance of the `System.Collections.BitArray` class that contains bit values copied from the specified array of 32-bit integers.</summary>
  /// <param name="values">An array of integers containing the values to copy, where each integer represents 32 consecutive bits.</param>
  /// <exception cref="T:System.ArgumentNullException">`values` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The length of `values` is greater than `System.Int32.MaxValue`</exception>
  public BitArray(int[] values);

  /// <summary>Call `new BitArray(values)`.</summary>
  public BitArray(ReadOnlySpan<bool> values);

  /// <summary>Call `new BitArray(bytes)`.</summary>
  public BitArray(ReadOnlySpan<byte> bytes);

  /// <summary>Call `new BitArray(values)`.</summary>
  public BitArray(ReadOnlySpan<int> values);

  /// <summary>Performs the bitwise AND operation between the elements of the current `System.Collections.BitArray` object and the corresponding elements in the specified array. The current `System.Collections.BitArray` object will be modified to store the result of the bitwise AND operation.</summary>
  /// <param name="value">The array with which to perform the bitwise AND operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` and the current `System.Collections.BitArray` do not have the same number of elements.</exception>
  /// <returns>An array containing the result of the bitwise AND operation, which is a reference to the current `System.Collections.BitArray` object.</returns>
  public BitArray And(BitArray value);

  /// <summary>Creates a shallow copy of the `System.Collections.BitArray`.</summary>
  /// <returns>A shallow copy of the `System.Collections.BitArray`.</returns>
  public object Clone();

  /// <summary>Copies the entire `System.Collections.BitArray` to a compatible one-dimensional `System.Array`, starting at the specified index of the target array.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.BitArray`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in the source `System.Collections.BitArray` is greater than the available space from `index` to the end of the destination `array`.</exception>
  /// <exception cref="T:System.InvalidCastException">The type of the source `System.Collections.BitArray` cannot be cast automatically to the type of the destination `array`.</exception>
  public void CopyTo(Array array, int index);

  /// <summary>Gets the value of the bit at a specific position in the `System.Collections.BitArray`.</summary>
  /// <param name="index">The zero-based index of the value to get.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is greater than or equal to the number of elements in the `System.Collections.BitArray`.</exception>
  /// <returns>The value of the bit at position `index`.</returns>
  public bool Get(int index);

  /// <summary>Returns an enumerator that iterates through the `System.Collections.BitArray`.</summary>
  /// <returns>An `System.Collections.IEnumerator` for the entire `System.Collections.BitArray`.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Determines whether all bits in the `System.Collections.BitArray` are set to `true`.</summary>
  /// <returns>`true` if every bit in the `System.Collections.BitArray` is set to `true`, or if `System.Collections.BitArray` is empty; otherwise, `false`.</returns>
  public bool HasAllSet();

  /// <summary>Determines whether any bit in the `System.Collections.BitArray` is set to `true`.</summary>
  /// <returns>`true` if `System.Collections.BitArray` is not empty and at least one of its bit is set to `true`; otherwise, `false`.</returns>
  public bool HasAnySet();

  /// <summary>Shifts all the bit values of the current `System.Collections.BitArray` to the left on `count` bits.</summary>
  /// <param name="count">The number of shifts to make for each bit.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than zero.</exception>
  /// <returns>The current `System.Collections.BitArray`.</returns>
  public BitArray LeftShift(int count);

  /// <summary>Inverts all the bit values in the current `System.Collections.BitArray`, so that elements set to `true` are changed to `false`, and elements set to `false` are changed to `true`.</summary>
  /// <returns>The current instance with inverted bit values.</returns>
  public BitArray Not();

  /// <summary>Performs the bitwise OR operation between the elements of the current `System.Collections.BitArray` object and the corresponding elements in the specified array. The current `System.Collections.BitArray` object will be modified to store the result of the bitwise OR operation.</summary>
  /// <param name="value">The array with which to perform the bitwise OR operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` and the current `System.Collections.BitArray` do not have the same number of elements.</exception>
  /// <returns>An array containing the result of the bitwise OR operation, which is a reference to the current `System.Collections.BitArray` object.</returns>
  public BitArray Or(BitArray value);

  /// <summary>Call `PopCount()` to obtain a `int` value.</summary>
  public int PopCount();

  /// <summary>Shifts all the bit values of the current `System.Collections.BitArray` to the right on `count` bits.</summary>
  /// <param name="count">The number of shifts to make for each bit.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than zero.</exception>
  /// <returns>The current `System.Collections.BitArray`.</returns>
  public BitArray RightShift(int count);

  /// <summary>Sets the bit at a specific position in the `System.Collections.BitArray` to the specified value.</summary>
  /// <param name="index">The zero-based index of the bit to set.</param>
  /// <param name="value">The Boolean value to assign to the bit.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is greater than or equal to the number of elements in the `System.Collections.BitArray`.</exception>
  public void Set(int index, bool value);

  /// <summary>Sets all bits in the `System.Collections.BitArray` to the specified value.</summary>
  /// <param name="value">The Boolean value to assign to all bits.</param>
  public void SetAll(bool value);

  /// <summary>Performs the bitwise exclusive OR operation between the elements of the current `System.Collections.BitArray` object against the corresponding elements in the specified array. The current `System.Collections.BitArray` object will be modified to store the result of the bitwise exclusive OR operation.</summary>
  /// <param name="value">The array with which to perform the bitwise exclusive OR operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` and the current `System.Collections.BitArray` do not have the same number of elements.</exception>
  /// <returns>An array containing the result of the bitwise exclusive OR operation, which is a reference to the current `System.Collections.BitArray` object.</returns>
  public BitArray Xor(BitArray value);
}
