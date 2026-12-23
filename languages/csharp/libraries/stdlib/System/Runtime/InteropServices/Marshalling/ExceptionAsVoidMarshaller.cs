using System.Runtime.InteropServices.Marshalling;

/// <summary>Represents a marshaller that swallows exceptions.</summary>
public class ExceptionAsVoidMarshaller {

  /// <summary>Swallows the specified exception and returns nothing.</summary>
  /// <param name="e">The exception.</param>
  public static void ConvertToUnmanaged(Exception e);
}
