import 'dart:io';

/// HTTP request for a client connection.
///
/// To set up a request, set the headers using the headers property provided in this class and write the data to the body of the request. `HttpClientRequest` is an IOSink. Use the methods from IOSink, such as `writeCharCode()`, to write the body of the HTTP request. When one of the IOSink methods is used for the first time, the request header is sent. Calling any methods that change the header after it is sent throws an exception.
class HttpClientRequest implements IOSink {

  /// Aborts the client connection.
  ///
  /// If the connection has not yet completed, the request is aborted and the done future (also returned by close) is completed with the provided `exception` and `stackTrace`. If `exception` is omitted, it defaults to an HttpException, and if `stackTrace` is omitted, it defaults to StackTrace.empty.
  void abort([ Object? exception, StackTrace? stackTrace ]);

  /// Gets or sets if the HttpClientRequest should buffer output.
  ///
  /// Default value is `true`.
  bool bufferOutput;

  /// Close the request for input. Returns the value of done.
  Future<HttpClientResponse> close();

  /// Gets information about the client connection.
  ///
  /// Returns `null` if the socket is not available.
  HttpConnectionInfo? connectionInfo;

  /// Gets and sets the content length of the request.
  ///
  /// If the size of the request is not known in advance set content length to -1, which is also the default.
  int contentLength;

  /// Cookies to present to the server (in the 'cookie' header).
  List<Cookie> cookies;

  /// An HttpClientResponse future that will complete once the response is available.
  ///
  /// If an error occurs before the response is available, this future will complete with an error.
  Future<HttpClientResponse> done;

  /// Whether to follow redirects automatically.
  ///
  /// Set this property to `false` if this request should not automatically follow redirects. The default is `true`.
  bool followRedirects;

  /// Returns the client request headers.
  ///
  /// The client request headers can be modified until the client request body is written to or closed. After that they become immutable.
  HttpHeaders headers;

  /// Set this property to the maximum number of redirects to follow when followRedirects is `true`. If this number is exceeded an error event will be added with a RedirectException.
  ///
  /// The default value is 5.
  int maxRedirects;

  /// The method of the request.
  String method;

  /// The requested persistent connection state.
  ///
  /// The default value is `true`.
  bool persistentConnection;

  /// The uri of the request.
  Uri uri;

}
