using System.Net.Http;

/// <summary>Represents the context passed to the PlaintextStreamFilter for a SocketsHttpHandler instance.</summary>
public class SocketsHttpPlaintextStreamFilterContext {

  /// <summary>Access the `long` property `SocketsHttpPlaintextStreamFilterContext.ConnectionId`.</summary>
  public long ConnectionId { get; }

  /// <summary>Gets the initial HttpRequestMessage that is causing the stream to be used.</summary>
  /// <returns>The HTTP request message that is causing the stream to be used.</returns>
  public HttpRequestMessage InitialRequestMessage { get; }

  /// <summary>Gets the version of HTTP in use for this stream.</summary>
  /// <returns>The version of HTTP in use for this stream.</returns>
  public Version NegotiatedHttpVersion { get; }

  /// <summary>Gets the plaintext Stream that will be used for HTTP protocol requests and responses.</summary>
  /// <returns>The plaintext stream that will be used for HTTP protocol requests and responses.</returns>
  public Stream PlaintextStream { get; }
}
