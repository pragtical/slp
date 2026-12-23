using System.Net.Http;

/// <summary>Represents the context passed to the `System.Net.Http.SocketsHttpHandler.ConnectCallback` for a `System.Net.Http.SocketsHttpHandler` instance. .</summary>
public class SocketsHttpConnectionContext {

  /// <summary>Access the `long` property `SocketsHttpConnectionContext.ConnectionId`.</summary>
  public long ConnectionId { get; }

  /// <summary>Gets the DNS endpoint to be used by the `System.Net.Http.SocketsHttpHandler.ConnectCallback` to establish the connection.</summary>
  public DnsEndPoint DnsEndPoint { get; }

  /// <summary>Gets the initial HttpRequestMessage that is causing the connection to be created.</summary>
  /// <returns>The request message that's causing the connection to be created.</returns>
  public HttpRequestMessage InitialRequestMessage { get; }
}
