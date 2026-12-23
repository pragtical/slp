using System.Runtime.InteropServices.Marshalling;

/// <summary>Indicates that an interface is a managed representation of an IUnknown-derived interface.</summary>
public class IUnknownDerivedAttribute<T,TImpl> : Attribute {

  /// <summary>Gets the interface ID.</summary>
  public Guid Iid { get; }

  /// <summary>Gets the managed type used to project the IUnknown-derived interface.</summary>
  public Type Implementation { get; }

  /// <summary>Gets a pointer to the virtual method table to enable unmanaged callers to call a managed implementation of the interface.</summary>
  public void** ManagedVirtualMethodTable { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.Marshalling.IUnknownDerivedAttribute` class.</summary>
  public IUnknownDerivedAttribute();
}
