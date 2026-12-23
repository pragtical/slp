import 'dart:io';

/// An HTTP client for communicating with an HTTP server.
///
/// Note: You should avoid directly using `HttpClient` to make HTTP requests. You can use `HttpClient` indirectly through the `IOClient` adapter in `package:http`.
class HttpClient {

  /// Declared by `dart:io`. Use `HttpClient({ SecurityContext? context, });` on `HttpClient`.
  HttpClient({ SecurityContext? context, });

  /// Add credentials to be used for authorizing HTTP requests.
  void addCredentials(Uri url, String realm, HttpClientCredentials credentials);

  /// Add credentials to be used for authorizing HTTP proxies.
  void addProxyCredentials(String host, int port, String realm, HttpClientCredentials credentials,);

  /// Sets the function to be called when a site is requesting authentication.
  ///
  /// The URL requested, the authentication scheme and the security realm from the server are passed in the arguments `f.url`, `f.scheme` and `f.realm`.
  set authenticate;

  /// Sets the function to be called when a proxy is requesting authentication.
  ///
  /// Information on the proxy in use, the authentication scheme and the security realm for the authentication are passed in the arguments `f.host`, `f.port`, `f.scheme` and `f.realm`.
  set authenticateProxy;

  /// Gets and sets whether the body of a response will be automatically uncompressed.
  ///
  /// The body of an HTTP response can be compressed. In most situations providing the un-compressed body is most convenient. Therefore the default behavior is to un-compress the body. However in some situations (e.g. implementing a transparent proxy) keeping the uncompressed stream is required.
  bool autoUncompress;

  /// Sets a callback that will decide whether to accept a secure connection with a server certificate that cannot be authenticated by any of our trusted root certificates.
  ///
  /// When a secure HTTP request is made, using this HttpClient, and the server returns a server certificate that cannot be authenticated, the callback is called asynchronously with the X509Certificate object and the server's hostname and port. If the value of badCertificateCallback is `null`, the bad certificate is rejected, as if the callback returned `false`
  set badCertificateCallback;

  /// Shuts down the HTTP client.
  ///
  /// If `force` is `false` (the default) the HttpClient will be kept alive until all active connections are done. If `force` is `true` any active connections will be closed to immediately release all resources. These closed connections will receive an error event to indicate that the client was shut down. In both cases trying to establish a new connection after calling close will throw an exception.
  void close({ bool force = false, });

  /// Sets the function used to create socket connections.
  ///
  /// The URL requested (e.g. through getUrl) and proxy configuration (`f.proxyHost` and `f.proxyPort`) are passed as arguments. `f.proxyHost` and `f.proxyPort` will be `null` if the connection is not made through a proxy.
  set connectionFactory;

  /// Gets and sets the connection timeout.
  ///
  /// When connecting to a new host exceeds this timeout, a SocketException is thrown. The timeout applies only to connections initiated after the timeout is set.
  Duration? connectionTimeout;

  /// Declared by `dart:io`. Use `static const int defaultHttpPort;` on `HttpClient`.
  static const int defaultHttpPort;

  /// Declared by `dart:io`. Use `static const int defaultHttpsPort;` on `HttpClient`.
  static const int defaultHttpsPort;

  /// Opens an HTTP connection using the DELETE method.
  ///
  /// The server is specified using `host` and `port`, and the path (including a possible query) is specified using `path`.
  Future<HttpClientRequest> delete(String host, int port, String path);

  /// Opens an HTTP connection using the DELETE method.
  ///
  /// The URL to use is specified in `url`.
  Future<HttpClientRequest> deleteUrl(Uri url);

  /// Current state of HTTP request and WebSocket timeline logging from all HttpClients to the developer timeline.
  ///
  /// Default is `false`.
  bool enableTimelineLogging;

  /// Sets the function used to resolve the proxy server to be used for opening an HTTP connection to the specified `url`. If this function is not set, direct connections will always be used.
  ///
  /// The string returned by `f` must be in the format used by browser PAC (proxy auto-config) scripts. That is either
  set findProxy;

  /// Function for resolving the proxy server to be used for an HTTP connection from the proxy configuration specified through environment variables.
  ///
  /// The following environment variables are taken into account:
  static String findProxyFromEnvironment(Uri url, { Map<String, String>? environment, });

  /// Opens an HTTP connection using the GET method.
  ///
  /// The server is specified using `host` and `port`, and the path (including a possible query) is specified using `path`.
  Future<HttpClientRequest> get(String host, int port, String path);

  /// Opens an HTTP connection using the GET method.
  ///
  /// The URL to use is specified in `url`.
  Future<HttpClientRequest> getUrl(Uri url);

  /// Opens an HTTP connection using the HEAD method.
  ///
  /// The server is specified using `host` and `port`, and the path (including a possible query) is specified using `path`.
  Future<HttpClientRequest> head(String host, int port, String path);

  /// Opens an HTTP connection using the HEAD method.
  ///
  /// The URL to use is specified in `url`.
  Future<HttpClientRequest> headUrl(Uri url);

  /// Gets and sets the idle timeout of non-active persistent (keep-alive) connections.
  ///
  /// The default value is 15 seconds.
  Duration idleTimeout;

  /// Sets a callback that will be called when new TLS keys are exchanged with the server. It will receive one line of text in NSS Key Log Format for each call. Writing these lines to a file will allow tools (such as Wireshark) to decrypt communication between the this client and the server. This is meant to allow network-level debugging of secure sockets and should not be used in production code. For example:
  set keyLog;

  /// Gets and sets the maximum number of live connections, to a single host.
  ///
  /// Increasing this number may lower performance and take up unwanted system resources.
  int? maxConnectionsPerHost;

  /// Opens an HTTP connection.
  ///
  /// The HTTP method to use is specified in `method`, the server is specified using `host` and `port`, and the path (including a possible query) is specified using `path`. The path may also contain a URI fragment, which will be ignored.
  Future<HttpClientRequest> open(String method, String host, int port, String path,);

  /// Opens an HTTP connection.
  ///
  /// The HTTP method is specified in `method` and the URL to use in `url`.
  Future<HttpClientRequest> openUrl(String method, Uri url);

  /// Opens an HTTP connection using the PATCH method.
  ///
  /// The server is specified using `host` and `port`, and the path (including a possible query) is specified using `path`.
  Future<HttpClientRequest> patch(String host, int port, String path);

  /// Opens an HTTP connection using the PATCH method.
  ///
  /// The URL to use is specified in `url`.
  Future<HttpClientRequest> patchUrl(Uri url);

  /// Opens an HTTP connection using the POST method.
  ///
  /// The server is specified using `host` and `port`, and the path (including a possible query) is specified using `path`.
  Future<HttpClientRequest> post(String host, int port, String path);

  /// Opens an HTTP connection using the POST method.
  ///
  /// The URL to use is specified in `url`.
  Future<HttpClientRequest> postUrl(Uri url);

  /// Opens an HTTP connection using the PUT method.
  ///
  /// The server is specified using `host` and `port`, and the path (including a possible query) is specified using `path`.
  Future<HttpClientRequest> put(String host, int port, String path);

  /// Opens an HTTP connection using the PUT method.
  ///
  /// The URL to use is specified in `url`.
  Future<HttpClientRequest> putUrl(Uri url);

  /// Gets and sets the default value of the `User-Agent` header for all requests generated by this HttpClient.
  ///
  /// The default value is `Dart/<version> (dart:io)`.
  String? userAgent;

}
