using System;

/// <summary>Represents a position in a non-contiguous set of memory. Properties of this type should not be interpreted by anything but the type that created it.</summary>
public struct SequencePosition {

  /// <summary>Initializes a new instance of the `System.SequencePosition` struct.</summary>
  /// <param name="object">A non-contiguous set of memory.</param>
  /// <param name="integer">The position in `object`.</param>
  public SequencePosition(object object, int integer);

  /// <summary>Returns a value that indicates whether the current instance is equal to another object.</summary>
  /// <param name="obj">The object to compare with the current instance.</param>
  /// <returns>`true` if `obj` is of type `System.SequencePosition` and is equal to the current instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current instance is equal to another `System.SequencePosition`.</summary>
  /// <param name="other">The sequence position to compare with the current instance.</param>
  /// <returns>`true` if the two instances are equal; `false` otherwise.</returns>
  public bool Equals(SequencePosition other);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code for this instance.</returns>
  public int GetHashCode();

  /// <summary>Returns the integer part of this `System.SequencePosition`.</summary>
  /// <returns>The integer part of this sequence position.</returns>
  public int GetInteger();

  /// <summary>Returns the object part of this `System.SequencePosition`.</summary>
  /// <returns>The object part of this sequence position.</returns>
  public object GetObject();
}
