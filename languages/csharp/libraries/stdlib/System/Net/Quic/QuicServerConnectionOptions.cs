using System.Net.Quic;

/// <summary>Options for server (inbound) `System.Net.Quic.QuicConnection`. These options are provided by `System.Net.Quic.QuicListenerOptions.ConnectionOptionsCallback`.</summary>
public class QuicServerConnectionOptions : QuicConnectionOptions {

  /// <summary>Gets or sets the server authentication options to use when accepting a new connection.</summary>
  public SslServerAuthenticationOptions ServerAuthenticationOptions { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Quic.QuicServerConnectionOptions` class.</summary>
  public QuicServerConnectionOptions();
}
