using System.Net.Security;

/// <summary>Use `TlsBufferSession` from `System.Net.Security.TlsBufferSession`.</summary>
public class TlsBufferSession : TlsSession {

  /// <summary>Call `new TlsBufferSession()`.</summary>
  public TlsBufferSession();

  /// <summary>Call `Handshake(source, destination, bytesConsumed, bytesWritten)` to obtain a `TlsOperationStatus` value.</summary>
  public TlsOperationStatus Handshake(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesConsumed, out int bytesWritten);

  /// <summary>Call `Write(source, destination, bytesConsumed, bytesWritten)` to obtain a `TlsOperationStatus` value.</summary>
  public TlsOperationStatus Write(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesConsumed, out int bytesWritten);

  /// <summary>Call `Read(source, destination, bytesConsumed, bytesWritten)` to obtain a `TlsOperationStatus` value.</summary>
  public TlsOperationStatus Read(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesConsumed, out int bytesWritten);

  /// <summary>Call `Shutdown(destination, bytesWritten)` to obtain a `TlsOperationStatus` value.</summary>
  public TlsOperationStatus Shutdown(Span<byte> destination, out int bytesWritten);

  /// <summary>Call `DrainPendingOutput(destination, bytesWritten)` to obtain a `TlsOperationStatus` value.</summary>
  public TlsOperationStatus DrainPendingOutput(Span<byte> destination, out int bytesWritten);

  /// <summary>Call `RequestClientCertificate(destination, bytesWritten)` to obtain a `TlsOperationStatus` value.</summary>
  public TlsOperationStatus RequestClientCertificate(Span<byte> destination, out int bytesWritten);
}
