using System.Numerics;

/// <summary>Represents a comparison operation that compares floating-point numbers with IEEE 754 totalOrder semantic.</summary>
public struct TotalOrderIeee754Comparer<T> {

  /// <summary>Compares two numbers with IEEE 754 totalOrder semantic and returns a value indicating whether one is less than, equal to, or greater than the other.</summary>
  /// <param name="x">The first number to compare.</param>
  /// <param name="y">The second number to compare.</param>
  /// <returns>A signed integer that indicates the relative values of `x` and `y`, as shown in the following table. ``` Value`` Meaning```` Less than zero```x` is less than `y````` Zero```x` equals `y````` Greater than zero```x` is greater than `y````</returns>
  public int Compare(T x, T y);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to the `other` parameter; otherwise, `false`.</returns>
  public bool Equals(TotalOrderIeee754Comparer<T> other);

  /// <summary>Determines whether this instance and a specified object are equal.</summary>
  /// <param name="obj">The object to compare with the current instance.</param>
  /// <returns>`true` if the current instance and `obj` are equal; otherwise, `false`. If `obj` is `null`, the method returns `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Determines whether the specified numbers are equal.</summary>
  /// <param name="x">The first number of type `T` to compare.</param>
  /// <param name="y">The second number of type `T` to compare.</param>
  /// <returns>`true` if the specified numbers are equal; otherwise, `false`.</returns>
  public bool Equals(T x, T y);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns a hash code for the specified number.</summary>
  /// <param name="obj">The number for which a hash code is to be returned.</param>
  /// <returns>A hash code for the specified number.</returns>
  public int GetHashCode(T obj);
}
