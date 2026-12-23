using System.Runtime.InteropServices.Marshalling;

/// <summary>Marshaller for BSTR strings.</summary>
public class BStrStringMarshaller {

  /// <summary>Converts a string to an unmanaged version.</summary>
  /// <param name="managed">A managed string to convert.</param>
  /// <returns>The converted unmanaged string.</returns>
  public static ushort* ConvertToUnmanaged(string managed);

  /// <summary>Converts an unmanaged string to a managed version.</summary>
  /// <param name="unmanaged">An unmanaged string to convert.</param>
  /// <returns>The converted managed string.</returns>
  public static string ConvertToManaged(ushort* unmanaged);

  /// <summary>Frees the memory for the unmanaged string.</summary>
  /// <param name="unmanaged">The memory allocated for the unmanaged string.</param>
  public static void Free(ushort* unmanaged);

  /// <summary>Custom marshaller to marshal a managed string as a ANSI unmanaged string.</summary>
  public struct ManagedToUnmanagedIn {

    /// <summary>Gets the requested buffer size for optimized marshalling.</summary>
    public static int BufferSize { get; }

    /// <summary>Initializes the marshaller with a managed string and requested buffer.</summary>
    /// <param name="managed">The managed string to initialize the marshaller with.</param>
    /// <param name="buffer">A request buffer of at least size `System.Runtime.InteropServices.Marshalling.BStrStringMarshaller.ManagedToUnmanagedIn.BufferSize`.</param>
    public void FromManaged(string managed, Span<byte> buffer);

    /// <summary>Converts the current managed string to an unmanaged string.</summary>
    /// <returns>The converted unmanaged string.</returns>
    public ushort* ToUnmanaged();

    /// <summary>Frees any allocated unmanaged string memory.</summary>
    public void Free();
  }
}
