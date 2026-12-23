using System.Runtime.InteropServices;

/// <summary>Represents a strongly typed GC handle to a managed object.</summary>
public struct GCHandle<T> {

  /// <summary>Gets a value that indicates whether this handle has been allocated or not.</summary>
  public bool IsAllocated { get; }

  /// <summary>Gets or sets the object this handle represents.</summary>
  /// <exception cref="T:System.NullReferenceException">The handle is not initialized or already disposed.</exception>
  public T Target { get; set; }

  /// <summary>Performs application-defined tasks associated with freeing, releasing, or resetting unmanaged resources.</summary>
  public void Dispose();

  /// <summary>Indicates whether this instance and a specified object are equal.</summary>
  /// <param name="obj">The object to compare with the current instance.</param>
  /// <returns>`true` if `obj` and this instance are the same type and represent the same value; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to the `other` parameter; otherwise, `false`.</returns>
  public bool Equals(GCHandle<T> other);

  /// <summary>Returns a new `System.Runtime.InteropServices.GCHandle` object created from a handle to a managed object.</summary>
  /// <param name="value">An `System.IntPtr` handle to a managed object to create a `System.Runtime.InteropServices.GCHandle` object from.</param>
  /// <returns>A new `System.Runtime.InteropServices.GCHandle` object that corresponds to the value parameter.</returns>
  public static GCHandle<T> FromIntPtr(IntPtr value);

  /// <summary>Returns the hash code for the current instance.</summary>
  /// <returns>A hash code for the current instance.</returns>
  public int GetHashCode();

  /// <summary>Allocates a handle for the specified object.</summary>
  /// <param name="target">The object that uses the `System.Runtime.InteropServices.GCHandle`.</param>
  public GCHandle(T target);

  /// <summary>Returns the internal integer representation of a `System.Runtime.InteropServices.GCHandle` object.</summary>
  /// <param name="value">A `System.Runtime.InteropServices.GCHandle` object to retrieve an internal integer representation from.</param>
  /// <returns>An `System.IntPtr` object that represents a `System.Runtime.InteropServices.GCHandle` object.</returns>
  public static IntPtr ToIntPtr(GCHandle<T> value);
}
