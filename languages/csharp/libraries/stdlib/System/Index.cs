using System;

/// <summary>Represents a type that can be used to index a collection either from the beginning or the end.</summary>
public struct Index {

  /// <summary>Gets an `System.Index` that points beyond the last element.</summary>
  /// <returns>An index that points beyond the last element.</returns>
  public static Index End { get; }

  /// <summary>Gets a value that indicates whether the index is from the start or the end.</summary>
  /// <returns>`true` if the Index is from the end; otherwise, `false`.</returns>
  public bool IsFromEnd { get; }

  /// <summary>Gets an `System.Index` that points to the first element of a collection.</summary>
  /// <returns>An instance that points to the first element of a collection.</returns>
  public static Index Start { get; }

  /// <summary>Gets the index value.</summary>
  /// <returns>The index value.</returns>
  public int Value { get; }

  /// <summary>Initializes a new `System.Index` with a specified index position and a value that indicates if the index is from the beginning or the end of a collection.</summary>
  /// <param name="value">The index value. It has to be greater then or equal to zero.</param>
  /// <param name="fromEnd">`true` to index from the end of the collection, or `false` to index from the beginning of the collection.</param>
  public Index(int value, bool fromEnd = false);

  /// <summary>Returns a value that indicates whether the current object is equal to another `System.Index` object.</summary>
  /// <param name="other">The object to compare with this instance.</param>
  /// <returns>`true` if the current Index object is equal to `other`; `false` otherwise.</returns>
  public bool Equals(Index other);

  /// <summary>Indicates whether the current Index object is equal to a specified object.</summary>
  /// <param name="value">An object to compare with this instance.</param>
  /// <returns>`true` if `value` is of type `System.Index` and is equal to the current instance; `false` otherwise.</returns>
  public bool Equals(object value);

  /// <summary>Creates an `System.Index` from the end of a collection at a specified index position.</summary>
  /// <param name="value">The index value from the end of a collection.</param>
  /// <returns>The index value.</returns>
  public static Index FromEnd(int value);

  /// <summary>Creates an `System.Index` from the specified index at the start of a collection.</summary>
  /// <param name="value">The index position from the start of a collection.</param>
  /// <returns>The index value.</returns>
  public static Index FromStart(int value);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code.</returns>
  public int GetHashCode();

  /// <summary>Calculates the offset from the start of the collection using the specified collection length.</summary>
  /// <param name="length">The length of the collection that the Index will be used with. Must be a positive value.</param>
  /// <returns>The offset.</returns>
  public int GetOffset(int length);

  /// <summary>Returns the string representation of the current `System.Index` instance.</summary>
  /// <returns>The string representation of the `System.Index`.</returns>
  public string ToString();
}
