using System;

/// <summary>Represents a 1-tuple, or singleton.</summary>
public class Tuple<T1> {

  /// <summary>Gets the value of the `System.Tuple` object's single component.</summary>
  /// <returns>The value of the current `System.Tuple` object's single component.</returns>
  public T1 Item1 { get; }

  /// <summary>Initializes a new instance of the `System.Tuple` class.</summary>
  /// <param name="item1">The value of the tuple's only component.</param>
  public Tuple(T1 item1);

  /// <summary>Returns a value that indicates whether the current `System.Tuple` object is equal to a specified object.</summary>
  /// <param name="obj">The object to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the specified object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for the current `System.Tuple` object.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns a string that represents the value of this `System.Tuple` instance.</summary>
  /// <returns>The string representation of this `System.Tuple` object.</returns>
  public string ToString();
}
