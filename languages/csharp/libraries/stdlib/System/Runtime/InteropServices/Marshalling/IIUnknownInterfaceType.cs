using System.Runtime.InteropServices.Marshalling;

/// <summary>Defines type-level information for an IUnknown-derived interface.</summary>
public interface IIUnknownInterfaceType {

  /// <summary>Gets the interface ID (IID) for the interface.</summary>
  public static Guid Iid { get; }

  /// <summary>Gets a pointer to the virtual method table to enable unmanaged callers to call a managed implementation of the interface.</summary>
  public static void** ManagedVirtualMethodTable { get; }
}
