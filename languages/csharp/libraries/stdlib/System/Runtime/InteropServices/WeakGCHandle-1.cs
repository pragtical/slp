using System.Runtime.InteropServices;

/// <summary>Represents a strongly typed GC handle to a managed object.</summary>
public struct WeakGCHandle<T> {

  /// <summary>Gets a value that indicates whether this handle has been allocated or not.</summary>
  public bool IsAllocated { get; }

  /// <summary>Performs application-defined tasks associated with freeing, releasing, or resetting unmanaged resources.</summary>
  public void Dispose();

  /// <summary>Indicates whether this instance and a specified object are equal.</summary>
  /// <param name="obj">The object to compare with the current instance.</param>
  /// <returns>`true` if `obj` and this instance are the same type and represent the same value; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to the `other` parameter; otherwise, `false`.</returns>
  public bool Equals(WeakGCHandle<T> other);

  /// <summary>Returns a new `System.Runtime.InteropServices.WeakGCHandle` object created from a handle to a managed object.</summary>
  /// <param name="value">An `System.IntPtr` handle to a managed object to create a `System.Runtime.InteropServices.WeakGCHandle` object from.</param>
  /// <returns>A new `System.Runtime.InteropServices.WeakGCHandle` object that corresponds to the value parameter.</returns>
  public static WeakGCHandle<T> FromIntPtr(IntPtr value);

  /// <summary>Returns the hash code for the current instance.</summary>
  /// <returns>A hash code for the current instance.</returns>
  public int GetHashCode();

  /// <summary>Sets the object this handle represents.</summary>
  /// <exception cref="T:System.NullReferenceException">The handle is not initialized or is already disposed.</exception>
  public void SetTarget(T target);

  /// <summary>Returns the internal integer representation of a `System.Runtime.InteropServices.WeakGCHandle` object.</summary>
  /// <param name="value">A `System.Runtime.InteropServices.WeakGCHandle` object to retrieve an internal integer representation from.</param>
  /// <returns>An `System.IntPtr` object that represents a `System.Runtime.InteropServices.WeakGCHandle` object.</returns>
  public static IntPtr ToIntPtr(WeakGCHandle<T> value);

  /// <summary>Tries to retrieve the target object that is referenced by the current `System.Runtime.InteropServices.WeakGCHandle` object.</summary>
  /// <param name="target">When this method returns, contains the target object, if it is available.</param>
  /// <exception cref="T:System.NullReferenceException">The handle is not initialized or is already disposed.</exception>
  /// <returns>`true` if the target was retrieved; otherwise, `false`.</returns>
  public bool TryGetTarget(out T target);

  /// <summary>Initializes a new instance of `System.Runtime.InteropServices.WeakGCHandle`.</summary>
  /// <param name="target">The object that uses the `System.Runtime.InteropServices.WeakGCHandle`.</param>
  /// <param name="trackResurrection">`true` to track the object when it's resurrected in the finalizer; otherwise, `false`.</param>
  public WeakGCHandle(T target, bool trackResurrection = false);
}
