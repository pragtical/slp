using System.Net.Security;

/// <summary>Use `TlsSocketSession` from `System.Net.Security.TlsSocketSession`.</summary>
public class TlsSocketSession : TlsSession {

  /// <summary>Access the `SafeSocketHandle` property `TlsSocketSession.Socket`.</summary>
  public SafeSocketHandle Socket { get; }

  /// <summary>Call `new TlsSocketSession(socket)`.</summary>
  public TlsSocketSession(SafeSocketHandle socket);

  /// <summary>Call `Handshake()` to obtain a `TlsOperationStatus` value.</summary>
  public TlsOperationStatus Handshake();

  /// <summary>Call `Read(buffer, bytesRead)` to obtain a `TlsOperationStatus` value.</summary>
  public TlsOperationStatus Read(Span<byte> buffer, out int bytesRead);

  /// <summary>Call `Write(buffer, bytesWritten)` to obtain a `TlsOperationStatus` value.</summary>
  public TlsOperationStatus Write(ReadOnlySpan<byte> buffer, out int bytesWritten);

  /// <summary>Call `Shutdown()` to obtain a `TlsOperationStatus` value.</summary>
  public TlsOperationStatus Shutdown();

  /// <summary>Call `RequestClientCertificate()` to obtain a `TlsOperationStatus` value.</summary>
  public TlsOperationStatus RequestClientCertificate();
}
