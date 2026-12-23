using System.Runtime.InteropServices.Marshalling;

/// <summary>Marshaller for ANSI strings.</summary>
public class AnsiStringMarshaller {

  /// <summary>Converts a string to an unmanaged version.</summary>
  /// <param name="managed">The managed string to convert.</param>
  /// <returns>An unmanaged string.</returns>
  public static byte* ConvertToUnmanaged(string managed);

  /// <summary>Converts an unmanaged string to a managed version.</summary>
  /// <param name="unmanaged">The unmanaged string to convert.</param>
  /// <returns>A managed string.</returns>
  public static string ConvertToManaged(byte* unmanaged);

  /// <summary>Frees the memory for the unmanaged string.</summary>
  /// <param name="unmanaged">The memory allocated for the unmanaged string.</param>
  public static void Free(byte* unmanaged);

  /// <summary>Custom marshaller to marshal a managed string as a ANSI unmanaged string.</summary>
  public struct ManagedToUnmanagedIn {

    /// <summary>Gets the requested buffer size for optimized marshalling.</summary>
    public static int BufferSize { get; }

    /// <summary>Initializes the marshaller with a managed string and requested buffer.</summary>
    /// <param name="managed">The managed string to initialize the marshaller with.</param>
    /// <param name="buffer">A request buffer of at least size `System.Runtime.InteropServices.Marshalling.AnsiStringMarshaller.ManagedToUnmanagedIn.BufferSize`.</param>
    public void FromManaged(string managed, Span<byte> buffer);

    /// <summary>Converts the current managed string to an unmanaged string.</summary>
    /// <returns>The converted unmanaged string.</returns>
    public byte* ToUnmanaged();

    /// <summary>Frees any allocated unmanaged string memory.</summary>
    public void Free();
  }
}
