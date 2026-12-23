using System.Net.Security;

/// <summary>Use `TlsSession` from `System.Net.Security.TlsSession`.</summary>
public class TlsSession {

  /// <summary>Access the `bool` property `TlsSession.IsHandshakeComplete`.</summary>
  public bool IsHandshakeComplete { get; }

  /// <summary>Access the `bool` property `TlsSession.HasPendingOutput`.</summary>
  public bool HasPendingOutput { get; }

  /// <summary>Access the `string` property `TlsSession.TargetHostName`.</summary>
  public string TargetHostName { get; set; }

  /// <summary>Access the `Nullable&lt;SslClientHelloInfo&gt;` property `TlsSession.ClientHelloInfo`.</summary>
  public Nullable<SslClientHelloInfo> ClientHelloInfo { get; }

  /// <summary>Access the `SslProtocols` property `TlsSession.NegotiatedProtocol`.</summary>
  public SslProtocols NegotiatedProtocol { get; }

  /// <summary>Access the `TlsCipherSuite` property `TlsSession.NegotiatedCipherSuite`.</summary>
  public TlsCipherSuite NegotiatedCipherSuite { get; }

  /// <summary>Access the `SslApplicationProtocol` property `TlsSession.NegotiatedApplicationProtocol`.</summary>
  public SslApplicationProtocol NegotiatedApplicationProtocol { get; }

  /// <summary>Access the `X509Certificate2` property `TlsSession.LocalCertificate`.</summary>
  public X509Certificate2 LocalCertificate { get; }

  /// <summary>Call `GetClientHelloLength()` to obtain a `int` value.</summary>
  public int GetClientHelloLength();

  /// <summary>Call `TryGetClientHelloBytes(destination, bytesWritten)` to obtain a `bool` value.</summary>
  public bool TryGetClientHelloBytes(Span<byte> destination, out int bytesWritten);

  /// <summary>Call `GetRemoteCertificate()` to obtain a `X509Certificate2` value.</summary>
  public X509Certificate2 GetRemoteCertificate();

  /// <summary>Call `GetRemoteCertificates()` to obtain a `X509Certificate2Collection` value.</summary>
  public X509Certificate2Collection GetRemoteCertificates();

  /// <summary>Call `AcceptWithDefaultValidation()` to obtain a `SslPolicyErrors` value.</summary>
  public SslPolicyErrors AcceptWithDefaultValidation();

  /// <summary>Call `SetRemoteCertificateValidationResult(errors)`.</summary>
  public void SetRemoteCertificateValidationResult(SslPolicyErrors errors);

  /// <summary>Call `SetContext(context)`.</summary>
  public void SetContext(TlsContext context);

  /// <summary>Call `SetClientCertificateContext(context)`.</summary>
  public void SetClientCertificateContext(SslStreamCertificateContext context);

  /// <summary>Call `GetAcceptableIssuers()` to obtain a `IReadOnlyList&lt;string&gt;` value.</summary>
  public IReadOnlyList<string> GetAcceptableIssuers();

  /// <summary>Call `GetChannelBinding(kind)` to obtain a `ChannelBinding` value.</summary>
  public ChannelBinding GetChannelBinding(ChannelBindingKind kind);

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();
}
