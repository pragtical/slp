using System.Runtime.InteropServices.Marshalling;

/// <summary>Provides information about a virtual method table for a managed interface to enable invoking methods in the virtual method table.</summary>
public interface IUnmanagedVirtualMethodTableProvider {

  /// <summary>Gets the information about the virtual method table for the unmanaged interface type represented by `type`.</summary>
  /// <param name="type">The managed type for the unmanaged interface.</param>
  /// <returns>The virtual method table information for the unmanaged interface.</returns>
  public VirtualMethodTableInfo GetVirtualMethodTableInfoForKey(Type type);
}
