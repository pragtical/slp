using System.Runtime.InteropServices.Marshalling;

/// <summary>Marshals `System.Runtime.InteropServices.SafeHandle`-derived types following the lifetime rules for `System.Runtime.InteropServices.SafeHandle` objects.</summary>
public class SafeHandleMarshaller<T> {

  /// <summary>Marshals a `System.Runtime.InteropServices.SafeHandle` as its underlying handle value as an `in` parameter or a parameter passed by value in managed-to-unmanaged scenarios like P/Invokes.</summary>
  public struct ManagedToUnmanagedIn<T> {

    /// <summary>Releases any references that are keeping the managed handle alive.</summary>
    public void Free();

    /// <summary>Initializes the marshaller from a managed handle.</summary>
    /// <param name="handle">The managed handle.</param>
    public void FromManaged(T handle);

    /// <summary>Gets the unmanaged handle.</summary>
    /// <returns>The unmanaged handle.</returns>
    public IntPtr ToUnmanaged();
  }

  /// <summary>Marshals a `System.Runtime.InteropServices.SafeHandle` as its underlying handle value as an `out` parameter in managed-to-unmanaged scenarios like P/Invokes.</summary>
  public struct ManagedToUnmanagedOut<T> {

    /// <summary>Initializes a new instance of `System.Runtime.InteropServices.Marshalling.SafeHandleMarshaller.ManagedToUnmanagedOut` in a default state.</summary>
    public ManagedToUnmanagedOut();

    /// <summary>Frees any resources and reference counts owned by the marshaller.</summary>
    public void Free();

    /// <summary>Initializes the marshaller from an unmanaged handle.</summary>
    /// <param name="value">The unmanaged handle.</param>
    public void FromUnmanaged(IntPtr value);

    /// <summary>Retrieves the managed handle from the marshaller.</summary>
    /// <returns>The managed handle.</returns>
    public T ToManaged();
  }

  /// <summary>Marshals a `System.Runtime.InteropServices.SafeHandle` as its underlying handle value as a `ref` parameter in managed-to-unmanaged scenarios like P/Invokes.</summary>
  public struct ManagedToUnmanagedRef<T> {

    /// <summary>Initializes a new instance of `System.Runtime.InteropServices.Marshalling.SafeHandleMarshaller.ManagedToUnmanagedRef` in a default state.</summary>
    public ManagedToUnmanagedRef();

    /// <summary>Frees any resources and reference counts owned by the marshaller.</summary>
    public void Free();

    /// <summary>Initializes the marshaller from a managed handle.</summary>
    /// <param name="handle">The managed handle</param>
    public void FromManaged(T handle);

    /// <summary>Initializes the marshaller from an unmanaged handle.</summary>
    /// <param name="value">The unmanaged handle.</param>
    public void FromUnmanaged(IntPtr value);

    /// <summary>Notifies the marshaller that the native call has been invoked.</summary>
    public void OnInvoked();

    /// <summary>Retrieves the managed handle from the marshaller.</summary>
    /// <returns>The managed handle.</returns>
    public T ToManagedFinally();

    /// <summary>Retrieves the unmanaged handle.</summary>
    /// <returns>The unmanaged handle</returns>
    public IntPtr ToUnmanaged();
  }
}
