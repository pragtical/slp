using System.Runtime.InteropServices;

/// <summary>Provides extension methods to operate with GC handles.</summary>
public class GCHandleExtensions {

  /// <summary>Retrieves the address of the array data in `handle`.</summary>
  /// <param name="handle">The handle to retrieve the pointer from.</param>
  /// <exception cref="T:System.NullReferenceException">The handle is not initialized or is already disposed.</exception>
  /// <returns>The address of the 0th array element of the pinned array, or `null` if the handle doesn't point to any object.</returns>
  public static T* GetAddressOfArrayData<T>(PinnedGCHandle<T[]> handle);

  /// <summary>Retrieves the address of the string data in `handle`.</summary>
  /// <param name="handle">The handle to retrieve the pointer from.</param>
  /// <exception cref="T:System.NullReferenceException">The handle is not initialized or is already disposed.</exception>
  /// <returns>The address of the 0th character of the pinned `System.String`, or `null` if the handle doesn't point to any object.</returns>
  public static char* GetAddressOfStringData(PinnedGCHandle<string> handle);
}
