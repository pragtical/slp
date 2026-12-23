using System.Net.Quic;

/// <summary>Options for client (outbound) `System.Net.Quic.QuicConnection`.</summary>
public class QuicClientConnectionOptions : QuicConnectionOptions {

  /// <summary>Gets or sets the client authentication options to use when establishing a new connection.</summary>
  public SslClientAuthenticationOptions ClientAuthenticationOptions { get; set; }

  /// <summary>Gets or sets the optional local endpoint that will be bound to.</summary>
  public IPEndPoint LocalEndPoint { get; set; }

  /// <summary>Gets or sets the remote endpoint to connect to. May be a `System.Net.DnsEndPoint`, which will get resolved to an IP before connecting, or an `System.Net.IPEndPoint`.</summary>
  public EndPoint RemoteEndPoint { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Quic.QuicClientConnectionOptions` class.</summary>
  public QuicClientConnectionOptions();
}
