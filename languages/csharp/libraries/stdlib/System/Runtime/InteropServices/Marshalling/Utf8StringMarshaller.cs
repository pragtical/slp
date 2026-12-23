using System.Runtime.InteropServices.Marshalling;

/// <summary>A marshaller for UTF-8 strings.</summary>
public class Utf8StringMarshaller {

  /// <summary>Converts a string to an unmanaged version.</summary>
  /// <param name="managed">The managed string to convert.</param>
  /// <returns>An unmanaged string.</returns>
  public static byte* ConvertToUnmanaged(string managed);

  /// <summary>Converts an unmanaged string to a managed version.</summary>
  /// <param name="unmanaged">The unmanaged string to convert.</param>
  /// <returns>A managed string.</returns>
  public static string ConvertToManaged(byte* unmanaged);

  /// <summary>Free the memory for a specified unmanaged string.</summary>
  /// <param name="unmanaged">The memory allocated for the unmanaged string.</param>
  public static void Free(byte* unmanaged);

  /// <summary>Custom marshaller to marshal a managed string as a UTF-8 unmanaged string.</summary>
  public struct ManagedToUnmanagedIn {

    /// <summary>Gets the requested buffer size for optimized marshalling.</summary>
    public static int BufferSize { get; }

    /// <summary>Initializes the marshaller with a managed string and requested buffer.</summary>
    /// <param name="managed">The managed string with which to initialize the marshaller.</param>
    /// <param name="buffer">The request buffer whose size is at least `System.Runtime.InteropServices.Marshalling.Utf8StringMarshaller.ManagedToUnmanagedIn.BufferSize`.</param>
    public void FromManaged(string managed, Span<byte> buffer);

    /// <summary>Converts the current managed string to an unmanaged string.</summary>
    /// <returns>An unmanaged string.</returns>
    public byte* ToUnmanaged();

    /// <summary>Frees any allocated unmanaged memory.</summary>
    public void Free();
  }
}
