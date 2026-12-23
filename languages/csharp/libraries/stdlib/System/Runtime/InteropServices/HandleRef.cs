using System.Runtime.InteropServices;

/// <summary>Wraps a managed object holding a handle to a resource that is passed to unmanaged code using platform invoke.</summary>
public struct HandleRef {

  /// <summary>Gets the handle to a resource.</summary>
  /// <returns>The handle to a resource.</returns>
  public IntPtr Handle { get; }

  /// <summary>Gets the object holding the handle to a resource.</summary>
  /// <returns>The object holding the handle to a resource.</returns>
  public object Wrapper { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.HandleRef` class with the object to wrap and a handle to the resource used by unmanaged code.</summary>
  /// <param name="wrapper">A managed object that should not be finalized until the platform invoke call returns.</param>
  /// <param name="handle">An `System.IntPtr` that indicates a handle to a resource.</param>
  public HandleRef(object wrapper, IntPtr handle);

  /// <summary>Returns the internal integer representation of a `System.Runtime.InteropServices.HandleRef` object.</summary>
  /// <param name="value">A `System.Runtime.InteropServices.HandleRef` object to retrieve an internal integer representation from.</param>
  /// <returns>An `System.IntPtr` object that represents a `System.Runtime.InteropServices.HandleRef` object.</returns>
  public static IntPtr ToIntPtr(HandleRef value);
}
