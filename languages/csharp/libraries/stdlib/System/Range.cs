using System;

/// <summary>Represents a range that has start and end indexes.</summary>
public struct Range {

  /// <summary>Gets a `System.Range` object that starts from the first element to the end.</summary>
  /// <returns>A range from the start to the end.</returns>
  public static Range All { get; }

  /// <summary>Gets an `System.Index` that represents the exclusive end index of the range.</summary>
  /// <returns>The end index of the range.</returns>
  public Index End { get; }

  /// <summary>Gets the inclusive start index of the `System.Range`.</summary>
  /// <returns>The inclusive start index of the range.</returns>
  public Index Start { get; }

  /// <summary>Instantiates a new `System.Range` instance with the specified starting and ending indexes.</summary>
  /// <param name="start">The inclusive start index of the range.</param>
  /// <param name="end">The exclusive end index of the range.</param>
  public Range(Index start, Index end);

  /// <summary>Creates a `System.Range` object starting from the first element in the collection to a specified end index.</summary>
  /// <param name="end">The position of the last element up to which the `System.Range` object will be created.</param>
  /// <returns>A range that starts from the first element to `end`.</returns>
  public static Range EndAt(Index end);

  /// <summary>Returns a value that indicates whether the current instance is equal to a specified object.</summary>
  /// <param name="value">An object to compare with this Range object.</param>
  /// <returns>`true` if `value` is of type `System.Range` and is equal to the current instance; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Returns a value that indicates whether the current instance is equal to another `System.Range` object.</summary>
  /// <param name="other">A Range object to compare with this Range object.</param>
  /// <returns>`true` if the current instance is equal to `other`; otherwise, `false`.</returns>
  public bool Equals(Range other);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code.</returns>
  public int GetHashCode();

  /// <summary>Calculates the start offset and length of the range object using a collection length.</summary>
  /// <param name="length">A positive integer that represents the length of the collection that the range will be used with.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is outside the bounds of the current range.</exception>
  /// <returns>The start offset and length of the range.</returns>
  public ValueTuple<int,int> GetOffsetAndLength(int length);

  /// <summary>Returns a new `System.Range` instance starting from a specified start index to the end of the collection.</summary>
  /// <param name="start">The position of the first element from which the Range will be created.</param>
  /// <returns>A range from `start` to the end of the collection.</returns>
  public static Range StartAt(Index start);

  /// <summary>Returns the string representation of the current `System.Range` object.</summary>
  /// <returns>The string representation of the range.</returns>
  public string ToString();
}
