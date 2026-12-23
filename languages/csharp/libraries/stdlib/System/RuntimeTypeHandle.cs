using System;

/// <summary>Represents a type using an internal metadata token.</summary>
public struct RuntimeTypeHandle {

  /// <summary>Gets a handle to the type represented by this instance.</summary>
  /// <returns>A handle to the type represented by this instance.</returns>
  public IntPtr Value { get; }

  /// <summary>Indicates whether the specified object is equal to the current `System.RuntimeTypeHandle` structure.</summary>
  /// <param name="obj">An object to compare to the current instance.</param>
  /// <returns>`true` if `obj` is a `System.RuntimeTypeHandle` structure and is equal to the value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Indicates whether the specified `System.RuntimeTypeHandle` structure is equal to the current `System.RuntimeTypeHandle` structure.</summary>
  /// <param name="handle">The `System.RuntimeTypeHandle` structure to compare to the current instance.</param>
  /// <returns>`true` if the value of `handle` is equal to the value of this instance; otherwise, `false`.</returns>
  public bool Equals(RuntimeTypeHandle handle);

  /// <summary>Returns a new `System.RuntimeTypeHandle` object created from a handle to a RuntimeType.</summary>
  /// <param name="value">An IntPtr handle to a RuntimeType to create a `System.RuntimeTypeHandle` object from.</param>
  /// <returns>A new `System.RuntimeTypeHandle` object that corresponds to the value parameter.</returns>
  public static RuntimeTypeHandle FromIntPtr(IntPtr value);

  /// <summary>Returns the hash code for the current instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Gets a handle to the module that contains the type represented by the current instance.</summary>
  /// <returns>A `System.ModuleHandle` structure representing a handle to the module that contains the type represented by the current instance.</returns>
  public ModuleHandle GetModuleHandle();

  /// <summary>Populates a `System.Runtime.Serialization.SerializationInfo` with the data necessary to deserialize the type represented by the current instance.</summary>
  /// <param name="info">The object to be populated with serialization information.</param>
  /// <param name="context">(Reserved) The location where serialized data will be stored and retrieved.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">`System.RuntimeTypeHandle.Value` is invalid.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Returns the internal pointer representation of a `System.RuntimeTypeHandle` object.</summary>
  /// <param name="value">A `System.RuntimeTypeHandle` object to retrieve an internal pointer representation from.</param>
  /// <returns>An `System.IntPtr` object that represents a `System.RuntimeTypeHandle` object.</returns>
  public static IntPtr ToIntPtr(RuntimeTypeHandle value);
}
