using System.Runtime.InteropServices.Marshalling;

/// <summary>Converts the exception to the default value of the specified unmanaged type.</summary>
public class ExceptionAsDefaultMarshaller<T> {

  /// <summary>Converts the specified exception to the default value of the unmanaged type.</summary>
  /// <param name="e">The exception</param>
  /// <returns>The default value of `T`.</returns>
  public static T ConvertToUnmanaged(Exception e);
}
