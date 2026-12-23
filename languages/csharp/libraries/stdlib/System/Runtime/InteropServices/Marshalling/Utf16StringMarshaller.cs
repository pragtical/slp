using System.Runtime.InteropServices.Marshalling;

/// <summary>A marshaller for UTF-16 strings.</summary>
public class Utf16StringMarshaller {

  /// <summary>Converts a string to an unmanaged version.</summary>
  /// <param name="managed">The managed string to convert.</param>
  /// <returns>An unmanaged string.</returns>
  public static ushort* ConvertToUnmanaged(string managed);

  /// <summary>Converts an unmanaged string to a managed version.</summary>
  /// <param name="unmanaged">The unmanaged string to convert.</param>
  /// <returns>A managed string.</returns>
  public static string ConvertToManaged(ushort* unmanaged);

  /// <summary>Frees the memory for the unmanaged string.</summary>
  /// <param name="unmanaged">The memory allocated for the unmanaged string.</param>
  public static void Free(ushort* unmanaged);

  /// <summary>Gets a pinnable reference for the specified string.</summary>
  /// <param name="str">The string to get a reference for.</param>
  /// <returns>A pinnable reference.</returns>
  public static char GetPinnableReference(string str);
}
