import 'dart:html';

/// A client-side XHR request for getting data from a URL, formally known as XMLHttpRequest.
///
/// Note: You should avoid directly using `HttpRequest` to make HTTP requests. You can use `HttpRequest` indirectly through the `BrowserClient` adapter in `package:http`.
class HttpRequest extends HttpRequestEventTarget {

  /// Declared by `dart:html`. Use `static const int DONE;` on `HttpRequest`.
  static const int DONE;

  /// Declared by `dart:html`. Use `static const int HEADERS_RECEIVED;` on `HttpRequest`.
  static const int HEADERS_RECEIVED;

  /// General constructor for any type of request (GET, POST, etc).
  ///
  /// This call is used in conjunction with open:
  HttpRequest();

  /// Declared by `dart:html`. Use `static const int LOADING;` on `HttpRequest`.
  static const int LOADING;

  /// Declared by `dart:html`. Use `static const int OPENED;` on `HttpRequest`.
  static const int OPENED;

  /// Declared by `dart:html`. Use `static const int UNSENT;` on `HttpRequest`.
  static const int UNSENT;

  /// Stop the current request.
  ///
  /// The request can only be stopped if readyState is `HEADERS_RECEIVED` or `LOADING`. If this method is not in the process of being sent, the method has no effect.
  void abort();

  /// Retrieve all the response headers from a request.
  ///
  /// `null` if no headers have been received. For multipart requests, `getAllResponseHeaders` will return the response headers for the current part of the request.
  String getAllResponseHeaders();

  /// Return the response header named `header`, or null if not found.
  ///
  /// See also HTTP response headers for a list of common response headers.
  String? getResponseHeader(String name);

  /// Creates a GET request for the specified `url`.
  ///
  /// This is similar to request but specialized for HTTP GET requests which return text content.
  static Future<String> getString(String url, { bool? withCredentials, void onProgress( ProgressEvent e )?, });

  /// Event listeners to be notified every time the HttpRequest object's `readyState` changes values.
  Stream<Event> onReadyStateChange;

  /// Specify the desired `url`, and `method` to use in making the request.
  ///
  /// By default the request is done asynchronously, with no user or password authentication information. If `async` is false, the request will be sent synchronously.
  void open(String method, String url, { bool? async, String? user, String? password, });

  /// Specify a particular MIME type (such as `text/xml`) desired for the response.
  ///
  /// This value must be set before the request has been sent. See also the list of IANA Official MIME types.
  void overrideMimeType(String mime);

  /// Makes a server POST request with the specified data encoded as form data.
  ///
  /// This is roughly the POST equivalent of getString. This method is similar to sending a FormData object with broader browser support but limited to String values.
  static Future<HttpRequest> postFormData(String url, Map<String, String> data, { bool? withCredentials, String? responseType, Map<String, String>? requestHeaders, void onProgress( ProgressEvent e )?, });

  /// Indicator of the current state of the request:
  int readyState;

  /// Static factory designed to expose `readystatechange` events to event handlers that are not necessarily instances of HttpRequest.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> readyStateChangeEvent;

  /// Creates and sends a URL request for the specified `url`.
  ///
  /// By default `request` will perform an HTTP GET request, but a different method (`POST`, `PUT`, `DELETE`, etc) can be used by specifying the `method` parameter. (See also HttpRequest.postFormData for `POST` requests only.
  static Future<HttpRequest> request(String url, { String? method, bool? withCredentials, String? responseType, String? mimeType, Map<String, String>? requestHeaders, dynamic sendData, void onProgress( ProgressEvent e )?, });

  /// Makes a cross-origin request to the specified URL.
  ///
  /// This API provides a subset of request which works on IE9. If IE9 cross-origin support is not required then request should be used instead.
  static Future<String> requestCrossOrigin(String url, { String? method, String? sendData, });

  /// The data received as a reponse from the request.
  ///
  /// The data could be in the form of a String, ByteBuffer, Document, Blob, or json (also a String). `null` indicates request failure.
  dynamic response;

  /// Returns all response headers as a key-value map.
  ///
  /// Multiple values for the same header key can be combined into one, separated by a comma and a space.
  Map<String, String> responseHeaders;

  /// The response in String form or empty String on failure.
  String? responseText;

  /// String telling the server the desired response format.
  ///
  /// Default is `String`. Other options are one of 'arraybuffer', 'blob', 'document', 'json', 'text'. Some newer browsers will throw NS_ERROR_DOM_INVALID_ACCESS_ERR if `responseType` is set while performing a synchronous request.
  String responseType;

  /// Declared by `dart:html`. Use `String? responseUrl;` on `HttpRequest`.
  String? responseUrl;

  /// The request response, or null on failure.
  ///
  /// The response is processed as `text/xml` stream, unless responseType = 'document' and the request is synchronous.
  Document? responseXml;

  /// Send the request with any given `data`.
  ///
  /// Note: Most simple HTTP requests can be accomplished using the getString, request, requestCrossOrigin, or postFormData methods. Use of this `send` method is intended only for more complex HTTP requests where finer-grained control is needed.
  void send([ dynamic body_OR_data ]);

  /// Sets the value of an HTTP request header.
  ///
  /// This method should be called after the request is opened, but before the request is sent.
  void setRequestHeader(String name, String value);

  /// The HTTP result code from the request (200, 404, etc). See also: HTTP Status Codes
  int? status;

  /// The request response string (such as "OK"). See also: HTTP Status Codes
  String? statusText;

  /// Checks to see if the current platform supports making cross origin requests.
  ///
  /// Note that even if cross origin requests are supported, they still may fail if the destination server does not support CORS requests.
  bool supportsCrossOrigin;

  /// Checks to see if the LoadEnd event is supported on the current platform.
  bool supportsLoadEndEvent;

  /// Checks to see if the overrideMimeType method is supported on the current platform.
  bool supportsOverrideMimeType;

  /// Checks to see if the Progress event is supported on the current platform.
  bool supportsProgressEvent;

  /// Length of time in milliseconds before a request is automatically terminated.
  ///
  /// When the time has passed, an HttpRequestEventTarget.timeoutEvent is dispatched.
  int? timeout;

  /// EventTarget that can hold listeners to track the progress of the request.
  HttpRequestUpload upload;

  /// True if cross-site requests should use credentials such as cookies or authorization headers; false otherwise.
  ///
  /// This value is ignored for same-site requests.
  bool? withCredentials;

}
