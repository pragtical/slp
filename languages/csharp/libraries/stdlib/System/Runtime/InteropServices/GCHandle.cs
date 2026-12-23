using System.Runtime.InteropServices;

/// <summary>Provides a way to access a managed object from unmanaged memory.</summary>
public struct GCHandle {

  /// <summary>Gets a value indicating whether the handle is allocated.</summary>
  /// <returns>`true` if the handle is allocated; otherwise, `false`.</returns>
  public bool IsAllocated { get; }

  /// <summary>Gets or sets the object this handle represents.</summary>
  /// <exception cref="T:System.InvalidOperationException">The handle was freed, or never initialized.</exception>
  /// <returns>The object this handle represents.</returns>
  public object Target { get; set; }

  /// <summary>Retrieves the address of object data in a `System.Runtime.InteropServices.GCHandleType.Pinned` handle.</summary>
  /// <exception cref="T:System.InvalidOperationException">The handle is any type other than `System.Runtime.InteropServices.GCHandleType.Pinned`.</exception>
  /// <returns>The address of the pinned data object.</returns>
  public IntPtr AddrOfPinnedObject();

  /// <summary>Allocates a `System.Runtime.InteropServices.GCHandleType.Normal` handle for the specified object.</summary>
  /// <param name="value">The object that uses the `System.Runtime.InteropServices.GCHandle`.</param>
  /// <returns>A new `System.Runtime.InteropServices.GCHandle` that protects the object from garbage collection. This `System.Runtime.InteropServices.GCHandle` must be released with `System.Runtime.InteropServices.GCHandle.Free` when it is no longer needed.</returns>
  public static GCHandle Alloc(object value);

  /// <summary>Allocates a handle of the specified type for the specified object.</summary>
  /// <param name="value">The object that uses the `System.Runtime.InteropServices.GCHandle`.</param>
  /// <param name="type">One of the `System.Runtime.InteropServices.GCHandleType` values, indicating the type of `System.Runtime.InteropServices.GCHandle` to create.</param>
  /// <exception cref="T:System.ArgumentException">An instance with nonprimitive (non-blittable) members cannot be pinned.</exception>
  /// <returns>A new `System.Runtime.InteropServices.GCHandle` of the specified type. This `System.Runtime.InteropServices.GCHandle` must be released with `System.Runtime.InteropServices.GCHandle.Free` when it is no longer needed.</returns>
  public static GCHandle Alloc(object value, GCHandleType type);

  /// <summary>Determines whether the specified `System.Runtime.InteropServices.GCHandle` object is equal to the current `System.Runtime.InteropServices.GCHandle` object.</summary>
  /// <param name="o">The `System.Runtime.InteropServices.GCHandle` object to compare with the current `System.Runtime.InteropServices.GCHandle` object.</param>
  /// <returns>`true` if the specified `System.Runtime.InteropServices.GCHandle` object is equal to the current `System.Runtime.InteropServices.GCHandle` object; otherwise, `false`.</returns>
  public bool Equals(object o);

  /// <summary>Indicates whether the current instance is equal to another instance of the same type.</summary>
  /// <param name="other">An instance to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
  public bool Equals(GCHandle other);

  /// <summary>Releases a `System.Runtime.InteropServices.GCHandle`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The handle was freed or never initialized.</exception>
  public void Free();

  /// <summary>Returns a new `System.Runtime.InteropServices.GCHandle` object created from a handle to a managed object.</summary>
  /// <param name="value">An `System.IntPtr` handle to a managed object to create a `System.Runtime.InteropServices.GCHandle` object from.</param>
  /// <exception cref="T:System.InvalidOperationException">The value of the `value` parameter is `System.IntPtr.Zero`.</exception>
  /// <returns>A new `System.Runtime.InteropServices.GCHandle` object that corresponds to the value parameter.</returns>
  public static GCHandle FromIntPtr(IntPtr value);

  /// <summary>Returns an identifier for the current `System.Runtime.InteropServices.GCHandle` object.</summary>
  /// <returns>An identifier for the current `System.Runtime.InteropServices.GCHandle` object.</returns>
  public int GetHashCode();

  /// <summary>Returns the internal integer representation of a `System.Runtime.InteropServices.GCHandle` object.</summary>
  /// <param name="value">A `System.Runtime.InteropServices.GCHandle` object to retrieve an internal integer representation from.</param>
  /// <returns>An `System.IntPtr` object that represents a `System.Runtime.InteropServices.GCHandle` object.</returns>
  public static IntPtr ToIntPtr(GCHandle value);
}
