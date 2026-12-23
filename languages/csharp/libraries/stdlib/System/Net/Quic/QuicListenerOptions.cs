using System.Net.Quic;

/// <summary>Options to configure a new `System.Net.Quic.QuicListener`.</summary>
public class QuicListenerOptions {

  /// <summary>Gets or sets the list of application protocols that the listener will accept. At least one must be specified.</summary>
  public List<SslApplicationProtocol> ApplicationProtocols { get; set; }

  /// <summary>Gets or sets the selection callback to choose inbound connection options.</summary>
  public Func<QuicConnection,SslClientHelloInfo,CancellationToken,ValueTask<QuicServerConnectionOptions>> ConnectionOptionsCallback { get; set; }

  /// <summary>Gets or sets the number of connections to be held without accepting any of them. That is, the maximum size of the pending connection queue.</summary>
  public int ListenBacklog { get; set; }

  /// <summary>Gets or sets the endpoint to listen on.</summary>
  public IPEndPoint ListenEndPoint { get; set; }

  /// <summary>Creates a new instance of the `System.Net.Quic.QuicListenerOptions` class.</summary>
  public QuicListenerOptions();
}
