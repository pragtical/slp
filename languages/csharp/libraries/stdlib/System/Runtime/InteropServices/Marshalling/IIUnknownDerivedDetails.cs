using System.Runtime.InteropServices.Marshalling;

/// <summary>Provides details for the IUnknown-derived interface.</summary>
public interface IIUnknownDerivedDetails {

  /// <summary>Gets the interface ID.</summary>
  public Guid Iid { get; }

  /// <summary>Gets the managed type used to project the IUnknown-derived interface.</summary>
  public Type Implementation { get; }

  /// <summary>Gets a pointer to the virtual method table to enable unmanaged callers to call a managed implementation of the interface.</summary>
  public void** ManagedVirtualMethodTable { get; }
}
