using System;

/// <summary>Represents a field using an internal metadata token.</summary>
public struct RuntimeFieldHandle {

  /// <summary>Gets a handle to the field represented by the current instance.</summary>
  /// <returns>An `System.IntPtr` that contains the handle to the field represented by the current instance.</returns>
  public IntPtr Value { get; }

  /// <summary>Indicates whether the current instance is equal to the specified object.</summary>
  /// <param name="obj">The object to compare to the current instance.</param>
  /// <returns>`true` if `obj` is a `System.RuntimeFieldHandle` and equal to the value of the current instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current instance is equal to the specified `System.RuntimeFieldHandle`.</summary>
  /// <param name="handle">The `System.RuntimeFieldHandle` to compare to the current instance.</param>
  /// <returns>`true` if the value of `handle` is equal to the value of the current instance; otherwise, `false`.</returns>
  public bool Equals(RuntimeFieldHandle handle);

  /// <summary>Returns a new `System.RuntimeFieldHandle` object created from a handle to a RuntimeFieldInfo.</summary>
  /// <param name="value">An IntPtr handle to a RuntimeFieldInfo to create a `System.RuntimeFieldHandle` object from.</param>
  /// <returns>A new `System.RuntimeFieldHandle` object that corresponds to the value parameter.</returns>
  public static RuntimeFieldHandle FromIntPtr(IntPtr value);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer that is the hash code for this instance.</returns>
  public int GetHashCode();

  /// <summary>Populates a `System.Runtime.Serialization.SerializationInfo` with the data necessary to deserialize the field represented by the current instance.</summary>
  /// <param name="info">The `System.Runtime.Serialization.SerializationInfo` object to populate with serialization information.</param>
  /// <param name="context">(Reserved) The place to store and retrieve serialized data.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">The `System.RuntimeFieldHandle.Value` property of the current instance is not a valid handle.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Returns the internal pointer representation of a `System.RuntimeFieldHandle` object.</summary>
  /// <param name="value">A `System.RuntimeFieldHandle` object to retrieve an internal pointer representation from.</param>
  /// <returns>An `System.IntPtr` object that represents a `System.RuntimeFieldHandle` object.</returns>
  public static IntPtr ToIntPtr(RuntimeFieldHandle value);
}
