import 'dart:io';

/// An HTTP response, which returns the headers and data from the server to the client in response to an HTTP request.
///
/// Every HttpRequest object provides access to the associated HttpResponse object through the `response` property. The server sends its response to the client by writing to the HttpResponse object.
class HttpResponse implements IOSink {

  /// Gets or sets if the HttpResponse should buffer output.
  ///
  /// Default value is `true`.
  bool bufferOutput;

  /// Gets information about the client connection. Returns `null` if the socket is not available.
  HttpConnectionInfo? connectionInfo;

  /// Gets and sets the content length of the response. If the size of the response is not known in advance set the content length to -1, which is also the default if not set.
  int contentLength;

  /// Cookies to set in the client (in the 'set-cookie' header).
  List<Cookie> cookies;

  /// Set and get the deadline for the response. The deadline is timed from the time it's set. Setting a new deadline will override any previous deadline. When a deadline is exceeded, the response will be closed and any further data ignored.
  ///
  /// To disable a deadline, set the deadline to `null`.
  Duration? deadline;

  /// Detaches the underlying socket from the HTTP server. When the socket is detached the HTTP server will no longer perform any operations on it.
  ///
  /// This is normally used when an HTTP upgrade request is received and the communication should continue with a different protocol.
  Future<Socket> detachSocket({ bool writeHeaders = true, });

  /// Returns the response headers.
  ///
  /// The response headers can be modified until the response body is written to or closed. After that they become immutable.
  HttpHeaders headers;

  /// Gets and sets the persistent connection state. The initial value of this property is the persistent connection state from the request.
  bool persistentConnection;

  /// The reason phrase for the response.
  ///
  /// If no reason phrase is explicitly set, a default reason phrase is provided.
  String reasonPhrase;

  /// Respond with a redirect to `location`.
  ///
  /// The URI in `location` should be absolute, but there are no checks to enforce that.
  Future redirect(Uri location, { int status = HttpStatus.movedTemporarily, });

  /// The status code of the response.
  ///
  /// Any integer value is accepted. For the official HTTP status codes use the fields from HttpStatus. If no status code is explicitly set the default value HttpStatus.ok is used.
  int statusCode;

}
