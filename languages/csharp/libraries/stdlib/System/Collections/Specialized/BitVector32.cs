using System.Collections.Specialized;

/// <summary>Provides a simple structure that stores Boolean values and small integers in 32 bits of memory.</summary>
public struct BitVector32 {

  /// <summary>Gets the value of the `System.Collections.Specialized.BitVector32` as an integer.</summary>
  /// <returns>The value of the `System.Collections.Specialized.BitVector32` as an integer.</returns>
  public int Data { get; }

  /// <summary>Gets or sets the value stored in the specified `System.Collections.Specialized.BitVector32.Section`.</summary>
  /// <param name="section">A `System.Collections.Specialized.BitVector32.Section` that contains the value to get or set.</param>
  /// <returns>The value stored in the specified `System.Collections.Specialized.BitVector32.Section`.</returns>
  public int Item { get; set; }

  /// <summary>Gets or sets the state of the bit flag indicated by the specified mask.</summary>
  /// <param name="bit">A mask that indicates the bit to get or set.</param>
  /// <returns>`true` if the specified bit flag is on (1); otherwise, `false`.</returns>
  public bool Item { get; set; }

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.BitVector32` structure containing the data represented in an existing `System.Collections.Specialized.BitVector32` structure.</summary>
  /// <param name="value">A `System.Collections.Specialized.BitVector32` structure that contains the data to copy.</param>
  public BitVector32(BitVector32 value);

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.BitVector32` structure containing the data represented in an integer.</summary>
  /// <param name="data">An integer representing the data of the new `System.Collections.Specialized.BitVector32`.</param>
  public BitVector32(int data);

  /// <summary>Creates the first mask in a series of masks that can be used to retrieve individual bits in a `System.Collections.Specialized.BitVector32` that is set up as bit flags.</summary>
  /// <returns>A mask that isolates the first bit flag in the `System.Collections.Specialized.BitVector32`.</returns>
  public static int CreateMask();

  /// <summary>Creates an additional mask following the specified mask in a series of masks that can be used to retrieve individual bits in a `System.Collections.Specialized.BitVector32` that is set up as bit flags.</summary>
  /// <param name="previous">The mask that indicates the previous bit flag.</param>
  /// <exception cref="T:System.InvalidOperationException">`previous` indicates the last bit flag in the `System.Collections.Specialized.BitVector32`.</exception>
  /// <returns>A mask that isolates the bit flag following the one that `previous` points to in `System.Collections.Specialized.BitVector32`.</returns>
  public static int CreateMask(int previous);

  /// <summary>Creates the first `System.Collections.Specialized.BitVector32.Section` in a series of sections that contain small integers.</summary>
  /// <param name="maxValue">A 16-bit signed integer that specifies the maximum value for the new `System.Collections.Specialized.BitVector32.Section`.</param>
  /// <exception cref="T:System.ArgumentException">`maxValue` is less than 1.</exception>
  /// <returns>A `System.Collections.Specialized.BitVector32.Section` that can hold a number from zero to `maxValue`.</returns>
  public static Section CreateSection(short maxValue);

  /// <summary>Creates a new `System.Collections.Specialized.BitVector32.Section` following the specified `System.Collections.Specialized.BitVector32.Section` in a series of sections that contain small integers.</summary>
  /// <param name="maxValue">A 16-bit signed integer that specifies the maximum value for the new `System.Collections.Specialized.BitVector32.Section`.</param>
  /// <param name="previous">The previous `System.Collections.Specialized.BitVector32.Section` in the `System.Collections.Specialized.BitVector32`.</param>
  /// <exception cref="T:System.ArgumentException">`maxValue` is less than 1.</exception>
  /// <exception cref="T:System.InvalidOperationException">`previous` includes the final bit in the `System.Collections.Specialized.BitVector32`. -or- `maxValue` is greater than the highest value that can be represented by the number of bits after `previous`.</exception>
  /// <returns>A `System.Collections.Specialized.BitVector32.Section` that can hold a number from zero to `maxValue`.</returns>
  public static Section CreateSection(short maxValue, Section previous);

  /// <summary>Indicates whether the current instance is equal to another instance of the same type.</summary>
  /// <param name="other">An instance to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
  public bool Equals(BitVector32 other);

  /// <summary>Determines whether the specified object is equal to the `System.Collections.Specialized.BitVector32`.</summary>
  /// <param name="o">The object to compare with the current `System.Collections.Specialized.BitVector32`.</param>
  /// <returns>`true` if the specified object is equal to the `System.Collections.Specialized.BitVector32`; otherwise, `false`.</returns>
  public bool Equals(object o);

  /// <summary>Serves as a hash function for the `System.Collections.Specialized.BitVector32`.</summary>
  /// <returns>A hash code for the `System.Collections.Specialized.BitVector32`.</returns>
  public int GetHashCode();

  /// <summary>Returns a string that represents the current `System.Collections.Specialized.BitVector32`.</summary>
  /// <returns>A string that represents the current `System.Collections.Specialized.BitVector32`.</returns>
  public string ToString();

  /// <summary>Returns a string that represents the specified `System.Collections.Specialized.BitVector32`.</summary>
  /// <param name="value">The `System.Collections.Specialized.BitVector32` to represent.</param>
  /// <returns>A string that represents the specified `System.Collections.Specialized.BitVector32`.</returns>
  public static string ToString(BitVector32 value);

  /// <summary>Represents a section of the vector that can contain an integer number.</summary>
  public struct Section {

    /// <summary>Gets a mask that isolates this section within the `System.Collections.Specialized.BitVector32`.</summary>
    /// <returns>A mask that isolates this section within the `System.Collections.Specialized.BitVector32`.</returns>
    public short Mask { get; }

    /// <summary>Gets the offset of this section from the start of the `System.Collections.Specialized.BitVector32`.</summary>
    /// <returns>The offset of this section from the start of the `System.Collections.Specialized.BitVector32`.</returns>
    public short Offset { get; }

    /// <summary>Determines whether the specified `System.Collections.Specialized.BitVector32.Section` object is the same as the current `System.Collections.Specialized.BitVector32.Section` object.</summary>
    /// <param name="obj">The `System.Collections.Specialized.BitVector32.Section` object to compare with the current `System.Collections.Specialized.BitVector32.Section` object.</param>
    /// <returns>`true` if the `obj` parameter is the same as the current `System.Collections.Specialized.BitVector32.Section` object; otherwise `false`.</returns>
    public bool Equals(Section obj);

    /// <summary>Determines whether the specified object is the same as the current `System.Collections.Specialized.BitVector32.Section` object.</summary>
    /// <param name="o">The object to compare with the current `System.Collections.Specialized.BitVector32.Section`.</param>
    /// <returns>`true` if the specified object is the same as the current `System.Collections.Specialized.BitVector32.Section` object; otherwise, `false`.</returns>
    public bool Equals(object o);

    /// <summary>Serves as a hash function for the current `System.Collections.Specialized.BitVector32.Section`, suitable for hashing algorithms and data structures, such as a hash table.</summary>
    /// <returns>A hash code for the current `System.Collections.Specialized.BitVector32.Section`.</returns>
    public int GetHashCode();

    /// <summary>Returns a string that represents the current `System.Collections.Specialized.BitVector32.Section`.</summary>
    /// <returns>A string that represents the current `System.Collections.Specialized.BitVector32.Section`.</returns>
    public string ToString();

    /// <summary>Returns a string that represents the specified `System.Collections.Specialized.BitVector32.Section`.</summary>
    /// <param name="value">The `System.Collections.Specialized.BitVector32.Section` to represent.</param>
    /// <returns>A string that represents the specified `System.Collections.Specialized.BitVector32.Section`.</returns>
    public static string ToString(Section value);
  }
}
