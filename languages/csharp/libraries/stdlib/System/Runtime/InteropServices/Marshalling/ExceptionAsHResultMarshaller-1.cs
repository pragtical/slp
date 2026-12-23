using System.Runtime.InteropServices.Marshalling;

/// <summary>Marshals an exception object to the value of its `System.Exception.HResult` converted to `T`.</summary>
public class ExceptionAsHResultMarshaller<T> {

  /// <summary>Marshals an exception object to the value of its `System.Exception.HResult` converted to `T`.</summary>
  /// <param name="e">The exception.</param>
  /// <returns>The HResult of the exception, converted to `T`.</returns>
  public static T ConvertToUnmanaged(Exception e);
}
