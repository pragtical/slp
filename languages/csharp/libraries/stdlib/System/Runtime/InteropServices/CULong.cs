using System.Runtime.InteropServices;

/// <summary>`System.Runtime.InteropServices.CULong` is an immutable value type that represents the `unsigned long` type in C and C++. It is meant to be used as an exchange type at the managed/unmanaged boundary to accurately represent in managed code unmanaged APIs that use the `unsigned long` type. This type has 32-bits of storage on all Windows platforms and 32-bit Unix-based platforms. It has 64-bits of storage on 64-bit Unix platforms.</summary>
public struct CULong {

  /// <summary>The underlying integer value of this instance.</summary>
  public UIntPtr Value { get; }

  /// <summary>Constructs an instance from a 32-bit unsigned integer.</summary>
  /// <param name="value">The integer value.</param>
  public CULong(uint value);

  /// <summary>Constructs an instance from a native-sized unsigned integer.</summary>
  /// <param name="value">The integer value.</param>
  /// <exception cref="T:System.OverflowException">`value` is outside the range of the underlying storage type.</exception>
  public CULong(UIntPtr value);

  /// <summary>Returns a value indicating whether this instance is equal to a specified object.</summary>
  /// <param name="o">An object to compare with this instance.</param>
  /// <returns>`true` if `o` is an instance of `System.Runtime.InteropServices.CULong` and equals the value of this instance; otherwise, `false`.</returns>
  public bool Equals(object o);

  /// <summary>Returns a value indicating whether this instance is equal to a specified `System.Runtime.InteropServices.CLong` value.</summary>
  /// <param name="other">A `System.Runtime.InteropServices.CULong` value to compare to this instance.</param>
  /// <returns>`true` if `other` has the same value as this instance; otherwise, `false`.</returns>
  public bool Equals(CULong other);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Converts the numeric value of this instance to its equivalent string representation.</summary>
  /// <returns>The string representation of the value of this instance, consisting of a sequence of digits ranging from 0 to 9 with no leading zeroes.</returns>
  public string ToString();
}
