using System.Runtime.InteropServices.Marshalling;

/// <summary>Converts all exceptions to `System.Numerics.IFloatingPointIeee754.NaN`.</summary>
public class ExceptionAsNaNMarshaller<T> {

  /// <summary>Converts the specified exception to `System.Numerics.IFloatingPointIeee754.NaN`.</summary>
  /// <param name="e">The exception.</param>
  /// <returns>`System.Numerics.IFloatingPointIeee754.NaN`.</returns>
  public static T ConvertToUnmanaged(Exception e);
}
