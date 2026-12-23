using System.Runtime.InteropServices.Marshalling;

/// <summary>Provides information about a virtual method table and the unmanaged instance pointer.</summary>
public struct VirtualMethodTableInfo {

  /// <summary>Gets the unmanaged instance pointer.</summary>
  public void* ThisPointer { get; }

  /// <summary>Gets the virtual method table.</summary>
  public void** VirtualMethodTable { get; }

  /// <summary>Initializes a `System.Runtime.InteropServices.Marshalling.VirtualMethodTableInfo` from a specified instance pointer and table memory.</summary>
  /// <param name="thisPointer">The pointer to the instance.</param>
  /// <param name="virtualMethodTable">The block of memory that represents the virtual method table.</param>
  public VirtualMethodTableInfo(void* thisPointer, void** virtualMethodTable);

  /// <summary>Deconstructs this structure into its two fields.</summary>
  /// <param name="thisPointer">When this method returns, contains the `System.Runtime.InteropServices.Marshalling.VirtualMethodTableInfo.ThisPointer` result.</param>
  /// <param name="virtualMethodTable">When this method returns, contains the `System.Runtime.InteropServices.Marshalling.VirtualMethodTableInfo.VirtualMethodTable` result.</param>
  public void Deconstruct(out void* thisPointer, out void** virtualMethodTable);
}
