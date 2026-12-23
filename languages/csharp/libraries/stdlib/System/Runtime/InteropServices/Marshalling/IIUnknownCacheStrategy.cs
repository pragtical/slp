using System.Runtime.InteropServices.Marshalling;

/// <summary>Defines an unmanaged virtual method table look up strategy.</summary>
public interface IIUnknownCacheStrategy {

  /// <summary>Clears the cache.</summary>
  /// <param name="unknownStrategy">The `System.Runtime.InteropServices.Marshalling.IIUnknownStrategy` to use for clearing.</param>
  public void Clear(IIUnknownStrategy unknownStrategy);

  /// <summary>Constructs a `System.Runtime.InteropServices.Marshalling.IIUnknownCacheStrategy.TableInfo` instance.</summary>
  /// <param name="handle">The runtime type handle.</param>
  /// <param name="interfaceDetails">The interface details.</param>
  /// <param name="ptr">The pointer to the instance to query.</param>
  /// <returns>The constructed `System.Runtime.InteropServices.Marshalling.IIUnknownCacheStrategy.TableInfo` instance for the provided information.</returns>
  public TableInfo ConstructTableInfo(RuntimeTypeHandle handle, IIUnknownDerivedDetails interfaceDetails, void* ptr);

  /// <summary>Tries to get the associated `System.Runtime.InteropServices.Marshalling.IIUnknownCacheStrategy.TableInfo`.</summary>
  /// <param name="handle">The runtime type handle.</param>
  /// <param name="info">When this method returns, contains the unmanaged virtual method table information.</param>
  /// <returns>`true` if found, otherwise `false`.</returns>
  public bool TryGetTableInfo(RuntimeTypeHandle handle, out TableInfo info);

  /// <summary>Tries to set the associated `System.Runtime.InteropServices.Marshalling.IIUnknownCacheStrategy.TableInfo`.</summary>
  /// <param name="handle">The runtime type handle.</param>
  /// <param name="info">The unmanaged virtual method table information.</param>
  /// <returns>`true` if set, otherwise `false`.</returns>
  public bool TrySetTableInfo(RuntimeTypeHandle handle, TableInfo info);

  /// <summary>Contains information about a COM interface and its virtual method table.</summary>
  public struct TableInfo {

    /// <summary>Gets the managed type that provides a managed projection of the unmanaged interface.</summary>
    public RuntimeTypeHandle ManagedType { get; set; }

    /// <summary>Gets a pointer to the virtual method table for this unmanaged interface.</summary>
    public void** Table { get; set; }

    /// <summary>Gets the `this` pointer of the unmanaged interface.</summary>
    public void* ThisPtr { get; set; }
  }
}
