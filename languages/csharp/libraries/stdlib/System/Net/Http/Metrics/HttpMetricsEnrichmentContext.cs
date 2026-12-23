using System.Net.Http.Metrics;

/// <summary>Provides functionality for enriching the `http.client.request.duration` metric.</summary>
public class HttpMetricsEnrichmentContext {

  /// <summary>Gets the exception that occurred, or `null` if there was no error.</summary>
  public Exception Exception { get; }

  /// <summary>Gets the `System.Net.Http.HttpRequestMessage` that has been sent.</summary>
  public HttpRequestMessage Request { get; }

  /// <summary>Gets the `System.Net.Http.HttpRequestMessage` received from the server, or `null` if the request failed.</summary>
  public HttpResponseMessage Response { get; }

  /// <summary>Adds a callback to register custom tags for the `http.client.request.duration` metric.</summary>
  /// <param name="request">The `System.Net.Http.HttpRequestMessage` to apply enrichment to.</param>
  /// <param name="callback">The callback responsible for adding custom tags via `System.Net.Http.Metrics.HttpMetricsEnrichmentContext.AddCustomTag(System.String,System.Object)`.</param>
  public static void AddCallback(HttpRequestMessage request, Action<HttpMetricsEnrichmentContext> callback);

  /// <summary>Appends a custom tag to the list of tags to be recorded with the `http.client.request.duration` metric.</summary>
  /// <param name="name">The name of the tag.</param>
  /// <param name="value">The value of the tag.</param>
  public void AddCustomTag(string name, object value);
}
