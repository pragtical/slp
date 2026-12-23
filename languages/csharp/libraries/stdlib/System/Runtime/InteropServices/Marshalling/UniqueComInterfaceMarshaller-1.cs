using System.Runtime.InteropServices.Marshalling;

/// <summary>Marshals COM interfaces using a StrategyBasedComWrappers instance that only creates unique native object wrappers (RCWs).</summary>
public class UniqueComInterfaceMarshaller<T> {

  /// <summary>Converts a managed object to a COM interface pointer for the COM interface represented by `T`.</summary>
  /// <param name="managed">The managed object.</param>
  /// <returns>The COM interface pointer.</returns>
  public static void* ConvertToUnmanaged(T managed);

  /// <summary>Converts a COM interface pointer to a managed object.</summary>
  /// <param name="unmanaged">The COM interface pointer.</param>
  /// <returns>A managed object that represents the passed in COM interface pointer, or the managed object represented by the passed in pointer.</returns>
  public static T ConvertToManaged(void* unmanaged);

  /// <summary>Releases a reference to the COM interface pointer.</summary>
  /// <param name="unmanaged">A COM interface pointer.</param>
  public static void Free(void* unmanaged);
}
