using System.Net.Http;

/// <summary>Provides the default message handler used by `System.Net.Http.HttpClient` in .NET Core 2.1 and later.</summary>
public class SocketsHttpHandler : HttpMessageHandler {

  /// <summary>Gets or sets the propagator to use when propagating the distributed trace and context. Use `null` to disable propagation.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The default is `System.Diagnostics.DistributedContextPropagator.Current`.</returns>
  public DistributedContextPropagator ActivityHeadersPropagator { get; set; }

  /// <summary>Gets or sets a value that indicates whether the handler should follow redirection responses.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>`true` if the handler should follow redirection responses; otherwise `false`. The default value is `true`.</returns>
  public bool AllowAutoRedirect { get; set; }

  /// <summary>Gets or sets the type of decompression method used by the handler for automatic decompression of the HTTP content response.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The type of decompression method used by the handler for automatic decompression of the HTTP content response.</returns>
  public DecompressionMethods AutomaticDecompression { get; set; }

  /// <summary>Gets or sets a custom callback used to open new connections.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>A callback method to create a stream.</returns>
  public Func<SocketsHttpConnectionContext,CancellationToken,ValueTask<Stream>> ConnectCallback { get; set; }

  /// <summary>Gets or sets the timespan to wait before the connection establishing times out.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The timeout specified is less than or equal to zero and is not `System.Threading.Timeout.InfiniteTimeSpan` -or- The timeout specified is greater than `System.Int32.MaxValue` milliseconds.</exception>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The timespan to wait before the connection establishing times out. The default value is `System.Threading.Timeout.InfiniteTimeSpan`.</returns>
  public TimeSpan ConnectTimeout { get; set; }

  /// <summary>Gets or sets the managed cookie container object.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The managed cookie container object.</returns>
  public CookieContainer CookieContainer { get; set; }

  /// <summary>Gets or sets authentication information used by this handler.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The authentication credentials associated with the handler. The default value is `null`.</returns>
  public ICredentials Credentials { get; set; }

  /// <summary>When the default (system) proxy is used, gets or sets the credentials used to submit to the default proxy server for authentication.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The credentials used to authenticate the user to an authenticating proxy.</returns>
  public ICredentials DefaultProxyCredentials { get; set; }

  /// <summary>Gets or sets a value that indicates whether additional HTTP/2 connections can be established to the same server.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>`true` if additional HTTP/2 connections are allowed to be created; otherwise, `false`.</returns>
  public bool EnableMultipleHttp2Connections { get; set; }

  /// <summary>Gets or sets a value that indicates whether additional HTTP/3 connections can be established to the same server.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  public bool EnableMultipleHttp3Connections { get; set; }

  /// <summary>Gets or sets the time-out value for server HTTP 100 Continue response.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The timeout specified is less than or equal to zero and is not `System.Threading.Timeout.InfiniteTimeSpan` -or- The timeout specified is greater than `System.Int32.MaxValue` milliseconds.</exception>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The timespan to wait for the HTTP 100 Continue. The default value is 1 second.</returns>
  public TimeSpan Expect100ContinueTimeout { get; set; }

  /// <summary>Access the `int` property `SocketsHttpHandler.InitialHttp2MaxConcurrentStreams`.</summary>
  public int InitialHttp2MaxConcurrentStreams { get; set; }

  /// <summary>Defines the initial HTTP2 stream receive window size for all connections opened by the this `System.Net.Http.SocketsHttpHandler`.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The provided window size is outside of the supported range.</exception>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  public int InitialHttp2StreamWindowSize { get; set; }

  /// <summary>Gets a value that indicates whether the handler is supported on the current platform.</summary>
  /// <returns>`true` if the handler is supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>Gets or sets the keep alive ping delay.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The provided value is smaller than 1 second and is not `System.Threading.Timeout.InfiniteTimeSpan` -or- The provided value is greater than `System.Int32.MaxValue` milliseconds.</exception>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The keep alive ping delay. Defaults to `System.Threading.Timeout.InfiniteTimeSpan`.</returns>
  public TimeSpan KeepAlivePingDelay { get; set; }

  /// <summary>Gets or sets the keep alive ping behaviour.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The keep alive ping behaviour.</returns>
  public HttpKeepAlivePingPolicy KeepAlivePingPolicy { get; set; }

  /// <summary>Gets or sets the keep alive ping timeout.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The provided value is smaller than 1 second and is not `System.Threading.Timeout.InfiniteTimeSpan` -or- The provided value is greater than `System.Int32.MaxValue` milliseconds.</exception>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The keep alive ping timeout. Defaults to 20 seconds.</returns>
  public TimeSpan KeepAlivePingTimeout { get; set; }

  /// <summary>Gets or sets the maximum number of allowed HTTP redirects.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified is less than or equal to zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The maximum number of allowed HTTP redirects.</returns>
  public int MaxAutomaticRedirections { get; set; }

  /// <summary>Gets or sets the maximum number of simultaneous TCP connections allowed to a single server.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified is less than or equal to zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The maximum number of simultaneous TCP connections allowed to a single server.</returns>
  public int MaxConnectionsPerServer { get; set; }

  /// <summary>Gets or sets the maximum amount of data that can be drained from responses in bytes.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified is negative.</exception>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The maximum amount of data that can be drained from responses in bytes.</returns>
  public int MaxResponseDrainSize { get; set; }

  /// <summary>Gets or sets the maximum length, in kilobytes (1024 bytes), of the response headers.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified is less than or equal to zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The maximum size of the header portion from the server response, in kilobytes.</returns>
  public int MaxResponseHeadersLength { get; set; }

  /// <summary>Gets or sets the `System.Diagnostics.Metrics.IMeterFactory` to create a custom `System.Diagnostics.Metrics.Meter` for the `System.Net.Http.SocketsHttpHandler` instance.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  public IMeterFactory MeterFactory { get; set; }

  /// <summary>Gets or sets a custom callback that provides access to the plaintext HTTP protocol stream.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>A callback that provides access to the plaintext HTTP protocol stream.</returns>
  public Func<SocketsHttpPlaintextStreamFilterContext,CancellationToken,ValueTask<Stream>> PlaintextStreamFilter { get; set; }

  /// <summary>Gets or sets how long a connection can be idle in the pool to be considered reusable.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified is less than `System.TimeSpan.Zero` and is not `System.Threading.Timeout.InfiniteTimeSpan`.</exception>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The maximum idle time for a connection in the pool. The default value for this property is 1 minute in .NET 6 and later versions; the default value is 2 minutes in .NET Core and .NET 5</returns>
  public TimeSpan PooledConnectionIdleTimeout { get; set; }

  /// <summary>Gets or sets how long a connection can be in the pool to be considered reusable.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified is less than `System.TimeSpan.Zero` (except `System.Threading.Timeout.InfiniteTimeSpan`).</exception>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The maximum time for a connection to be in the pool. The default value for this property is `System.Threading.Timeout.InfiniteTimeSpan`.</returns>
  public TimeSpan PooledConnectionLifetime { get; set; }

  /// <summary>Gets or sets a value that indicates whether the handler sends an Authorization header with the request.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>`true` if the handler sends an Authorization header with the request; otherwise, `false`.</returns>
  public bool PreAuthenticate { get; set; }

  /// <summary>Gets a writable dictionary (that is, a map) of custom properties for the HttpClient requests. The dictionary is initialized empty; you can insert and query key-value pairs for your custom handlers and special processing.</summary>
  public IDictionary<string,object> Properties { get; }

  /// <summary>Gets or sets the custom proxy when the `System.Net.Http.SocketsHttpHandler.UseProxy` property is `true`.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The custom proxy.</returns>
  public IWebProxy Proxy { get; set; }

  /// <summary>Gets or sets a callback that selects the `stem.Text.Encoding` to encode request header values.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The header encoding selector callback that selects the `stem.Text.Encoding` to encode the value for the specified request header name, or `null` to indicate the default behavior.</returns>
  public HeaderEncodingSelector<HttpRequestMessage> RequestHeaderEncodingSelector { get; set; }

  /// <summary>Gets or sets the timespan to wait for data to be drained from responses.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The timeout specified is less than or equal to zero and is not `System.Threading.Timeout.InfiniteTimeSpan` -or- The timeout specified is greater than `System.Int32.MaxValue` milliseconds.</exception>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The timespan to wait for data to be drained from responses.</returns>
  public TimeSpan ResponseDrainTimeout { get; set; }

  /// <summary>Gets or sets a callback that selects the `stem.Text.Encoding` to decode response header values.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The header encoding selector callback that selects the `stem.Text.Encoding` to decode the value for the specified response header name, or `null` to indicate the default behavior.</returns>
  public HeaderEncodingSelector<HttpRequestMessage> ResponseHeaderEncodingSelector { get; set; }

  /// <summary>Access the `Func&lt;SocketsHttpConnectionEvictionContext,CancellationToken,Task&lt;bool&gt;&gt;` property `SocketsHttpHandler.ShouldEvictConnection`.</summary>
  public Func<SocketsHttpConnectionEvictionContext,CancellationToken,Task<bool>> ShouldEvictConnection { get; set; }

  /// <summary>Gets or sets the set of options used for client TLS authentication.</summary>
  /// <returns>The set of options used for client TLS authentication.</returns>
  public SslClientAuthenticationOptions SslOptions { get; set; }

  /// <summary>Gets or sets a value that indicates whether the handler should use cookies.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>A value that indicates whether the handler should use cookies.</returns>
  public bool UseCookies { get; set; }

  /// <summary>Gets or sets a value that indicates whether the handler should use a proxy.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>A value that indicates whether the handler should use a proxy.</returns>
  public bool UseProxy { get; set; }

  /// <summary>Creates an instance of a `System.Net.Http.SocketsHttpHandler` class.</summary>
  public SocketsHttpHandler();
}
