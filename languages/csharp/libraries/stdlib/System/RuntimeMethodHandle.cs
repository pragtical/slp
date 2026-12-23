using System;

/// <summary>`System.RuntimeMethodHandle` is a handle to the internal metadata representation of a method.</summary>
public struct RuntimeMethodHandle {

  /// <summary>Gets the value of this instance.</summary>
  /// <returns>A `System.RuntimeMethodHandle` that is the internal metadata representation of a method.</returns>
  public IntPtr Value { get; }

  /// <summary>Indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">A `System.Object` to compare to this instance.</param>
  /// <returns>`true` if `obj` is a `System.RuntimeMethodHandle` and equal to the value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Indicates whether this instance is equal to a specified `System.RuntimeMethodHandle`.</summary>
  /// <param name="handle">A `System.RuntimeMethodHandle` to compare to this instance.</param>
  /// <returns>`true` if `handle` is equal to the value of this instance; otherwise, `false`.</returns>
  public bool Equals(RuntimeMethodHandle handle);

  /// <summary>Returns a new `System.RuntimeMethodHandle` object created from a handle to a RuntimeMethodInfo.</summary>
  /// <param name="value">An IntPtr handle to a RuntimeMethodInfo to create a `System.RuntimeMethodHandle` object from.</param>
  /// <returns>A new `System.RuntimeMethodHandle` object that corresponds to the value parameter.</returns>
  public static RuntimeMethodHandle FromIntPtr(IntPtr value);

  /// <summary>Obtains a pointer to the method represented by this instance.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the necessary permission to perform this operation.</exception>
  /// <returns>A pointer to the method represented by this instance.</returns>
  public IntPtr GetFunctionPointer();

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Populates a `System.Runtime.Serialization.SerializationInfo` with the data necessary to deserialize the field represented by this instance.</summary>
  /// <param name="info">The object to populate with serialization information.</param>
  /// <param name="context">(Reserved) The place to store and retrieve serialized data.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">`System.RuntimeMethodHandle.Value` is invalid.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Returns the internal pointer representation of a `System.RuntimeMethodHandle` object.</summary>
  /// <param name="value">A `System.RuntimeMethodHandle` object to retrieve an internal pointer representation from.</param>
  /// <returns>An `System.IntPtr` object that represents a `System.RuntimeMethodHandle` object.</returns>
  public static IntPtr ToIntPtr(RuntimeMethodHandle value);
}
