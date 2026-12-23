using System;

/// <summary>Provides the base class for value types.</summary>
public class ValueType {

  /// <summary>Indicates whether this instance and a specified object are equal.</summary>
  /// <param name="obj">The object to compare with the current instance.</param>
  /// <returns>`true` if `obj` and this instance are the same type and represent the same value; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer that is the hash code for this instance.</returns>
  public int GetHashCode();

  /// <summary>Returns the fully qualified type name of this instance.</summary>
  /// <returns>The fully qualified type name.</returns>
  public string ToString();
}
