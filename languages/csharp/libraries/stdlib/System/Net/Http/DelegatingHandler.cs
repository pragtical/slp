using System.Net.Http;

/// <summary>A type for HTTP handlers that delegate the processing of HTTP response messages to another handler, called the inner handler.</summary>
public class DelegatingHandler : HttpMessageHandler {

  /// <summary>Gets or sets the inner handler which processes the HTTP response messages.</summary>
  /// <returns>The inner handler for HTTP response messages.</returns>
  public HttpMessageHandler InnerHandler { get; set; }
}
