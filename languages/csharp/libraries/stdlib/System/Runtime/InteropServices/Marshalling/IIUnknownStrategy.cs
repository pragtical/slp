using System.Runtime.InteropServices.Marshalling;

/// <summary>Defines the IUnknown interaction strategy.</summary>
public interface IIUnknownStrategy {

  /// <summary>Creates an instance pointer that represents the specified IUnknown instance.</summary>
  /// <param name="unknown">The IUnknown instance.</param>
  /// <returns>A pointer representing the unmanaged instance.</returns>
  public void* CreateInstancePointer(void* unknown);

  /// <summary>Call `QueryInterface(instancePtr, iid, ppObj)` to obtain a `int` value.</summary>
  public int QueryInterface(void* instancePtr, Guid iid, out void* ppObj);

  /// <summary>Calls `Release()` on the specified unmanaged instance.</summary>
  /// <param name="instancePtr">A pointer representing the unmanaged instance.</param>
  /// <returns>The current reference count.</returns>
  public int Release(void* instancePtr);
}
