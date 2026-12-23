using System.Reflection;

/// <summary>Provides a wrapper class for pointers.</summary>
public class Pointer {

  /// <summary>Boxes the supplied unmanaged memory pointer and the type associated with that pointer into a managed `System.Reflection.Pointer` wrapper object. The value and the type are saved so they can be accessed from the native code during an invocation.</summary>
  /// <param name="ptr">The supplied unmanaged memory pointer.</param>
  /// <param name="type">The type associated with the `ptr` parameter.</param>
  /// <exception cref="T:System.ArgumentException">`type` is not a pointer.</exception>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <returns>A pointer object.</returns>
  public static object Box(void* ptr, Type type);

  /// <summary>Returns a value that indicates whether the current object is equal to a specified object.</summary>
  /// <param name="obj">The object to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the specified object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for the current object.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the stored pointer.</summary>
  /// <param name="ptr">The stored pointer.</param>
  /// <exception cref="T:System.ArgumentException">`ptr` is not a pointer.</exception>
  /// <returns>This method returns void.</returns>
  public static void* Unbox(object ptr);
}
