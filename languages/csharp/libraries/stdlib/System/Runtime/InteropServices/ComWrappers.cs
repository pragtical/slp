using System.Runtime.InteropServices;

/// <summary>Class for managing wrappers of COM IUnknown types.</summary>
public class ComWrappers {

  /// <summary>Determines if the specified managed object is a `System.Runtime.InteropServices.ComWrappers`-created managed wrapper and if so, returns the wrapped unmanaged pointer.</summary>
  /// <param name="obj">The managed wrapper.</param>
  /// <param name="unknown">The unmanaged COM object.</param>
  /// <returns>`true` if the wrapper was resolved to an external COM object, otherwise `false`.</returns>
  public static bool TryGetComInstance(object obj, out IntPtr unknown);

  /// <summary>Determines if the specified COM object is a `System.Runtime.InteropServices.ComWrappers`-created unmanaged wrapper and if so, returns the wrapped managed object.</summary>
  /// <param name="unknown">The unmanaged wrapper.</param>
  /// <param name="obj">The managed object.</param>
  /// <returns>`true` if the wrapper was resolved to a managed object, otherwise `false`.</returns>
  public static bool TryGetObject(IntPtr unknown, out object obj);

  /// <summary>Creates a COM representation of the supplied object that can be passed to a non-managed environment.</summary>
  /// <param name="instance">The managed object to expose outside the .NET runtime.</param>
  /// <param name="flags">Flags used to configure the generated interface.</param>
  /// <returns>The generated COM interface, as a pointer to the `IUnknown` interface implementation, that can be passed outside the .NET runtime.</returns>
  public IntPtr GetOrCreateComInterfaceForObject(object instance, CreateComInterfaceFlags flags);

  /// <summary>Gets the currently registered managed object or creates a new managed object and registers it.</summary>
  /// <param name="externalComObject">Object to import for usage into the .NET runtime.</param>
  /// <param name="flags">Flags used to describe the external object.</param>
  /// <returns>A managed object associated with the supplied external COM object.</returns>
  public object GetOrCreateObjectForComInstance(IntPtr externalComObject, CreateObjectFlags flags);

  /// <summary>Gets the currently registered managed object or creates a new managed object and registers it.</summary>
  /// <param name="externalComObject">The object to import for usage into the .NET runtime.</param>
  /// <param name="flags">A bitwise combination of the enumeration values that describes the external object.</param>
  /// <param name="userState">A state object to use to help create the wrapping .NET object.</param>
  /// <returns>Returns a managed object associated with the supplied external COM object.</returns>
  public object GetOrCreateObjectForComInstance(IntPtr externalComObject, CreateObjectFlags flags, object userState);

  /// <summary>Gets the currently registered managed object or uses the supplied managed object and registers it.</summary>
  /// <param name="externalComObject">Object to import for usage into the .NET runtime.</param>
  /// <param name="flags">Flags used to describe the external object.</param>
  /// <param name="wrapper">The object to use as the wrapper for the external object.</param>
  /// <exception cref="T:System.NotSupportedException">The wrapper instance is already associated with an external object.</exception>
  /// <returns>A managed object associated with the supplied external COM object.</returns>
  public object GetOrRegisterObjectForComInstance(IntPtr externalComObject, CreateObjectFlags flags, object wrapper);

  /// <summary>Get the currently registered managed object or uses the supplied managed object and registers it.</summary>
  /// <param name="externalComObject">Object to import for usage into the .NET runtime.</param>
  /// <param name="flags">Flags used to describe the external object.</param>
  /// <param name="wrapper">The `System.Object` to be used as the wrapper for the external object</param>
  /// <param name="inner">Inner for COM aggregation scenarios</param>
  /// <returns>Returns a managed object associated with the supplied external COM object.</returns>
  public object GetOrRegisterObjectForComInstance(IntPtr externalComObject, CreateObjectFlags flags, object wrapper, IntPtr inner);

  /// <summary>Registers a `System.Runtime.InteropServices.ComWrappers` instance to be used as the global instance for reference tracker support.</summary>
  /// <param name="instance">The instance to register.</param>
  /// <exception cref="T:System.InvalidOperationException">The method was called more than once.</exception>
  public static void RegisterForTrackerSupport(ComWrappers instance);

  /// <summary>Registers a `System.Runtime.InteropServices.ComWrappers` instance to be used as the global instance for marshalling in the runtime.</summary>
  /// <param name="instance">The instance to register.</param>
  /// <exception cref="T:System.InvalidOperationException">The method was called more than once.</exception>
  public static void RegisterForMarshalling(ComWrappers instance);

  /// <summary>Gets the runtime-provided IUnknown implementation.</summary>
  /// <param name="fpQueryInterface">Function pointer to QueryInterface.</param>
  /// <param name="fpAddRef">Function pointer to AddRef.</param>
  /// <param name="fpRelease">Function pointer to Release.</param>
  public static void GetIUnknownImpl(out IntPtr fpQueryInterface, out IntPtr fpAddRef, out IntPtr fpRelease);

  /// <summary>Interface type and pointer to targeted VTable.</summary>
  public struct ComInterfaceEntry {

    /// <summary>Interface identifier.</summary>
    public Guid IID;

    /// <summary>A pointer to the virtual lookup table of functions.</summary>
    public IntPtr Vtable;
  }

  /// <summary>An application binary interface for function dispatch of a COM interface.</summary>
  public struct ComInterfaceDispatch {

    /// <summary>Field that represents the virtual function table (vtable) in the IUnknown instance layout.</summary>
    public IntPtr Vtable;

    /// <summary>Given an `System.IntPtr` from a generated Vtable, converts it to the target type.</summary>
    /// <param name="dispatchPtr">Pointer to Vtable function entry.</param>
    /// <returns>An instance of the type associated with the dispatched function call.</returns>
    public static T GetInstance<T>(ComInterfaceDispatch* dispatchPtr);
  }
}
