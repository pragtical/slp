## Low-level hyper-text transfer protocol client.
class HTTPClient extends RefCounted:

  ## Closes the current connection, allowing reuse of this `HTTPClient`.
  func close() -> void: pass

  ## Connects to a host. This needs to be done before any requests are sent.
  func connect_to_host(host: String, port: int = -1, tls_options: TLSOptions = null) -> int: pass

  ## Returns the response's body length.
  func get_response_body_length() -> int: pass

  ## Returns the response's HTTP status code.
  func get_response_code() -> int: pass

  ## Returns the response headers.
  func get_response_headers() -> PackedStringArray: pass

  ## Returns all response headers as a `Dictionary`. Each entry is composed by the header name, and a `String` containing the values separated by `"; "`. The casing is kept the same as the headers were received.
  func get_response_headers_as_dictionary() -> Dictionary: pass

  ## Returns a `Status` constant. Need to call `poll` in order to get status updates.
  func get_status() -> int: pass

  ## If `true`, this `HTTPClient` has a response available.
  func has_response() -> bool: pass

  ## If `true`, this `HTTPClient` has a response that is chunked.
  func is_response_chunked() -> bool: pass

  ## This needs to be called in order to have any request processed. Check results with `get_status`.
  func poll() -> int: pass

  ## Generates a GET/POST application/x-www-form-urlencoded style query string from a provided dictionary, e.g.:
  func query_string_from_dict(fields: Dictionary) -> String: pass

  ## Reads one chunk from the response.
  func read_response_body_chunk() -> PackedByteArray: pass

  ## Sends an HTTP request to the connected host with the given `method`.
  func request(method: int, url: String, headers: PackedStringArray, body: String = "") -> int: pass

  ## Sends a raw HTTP request to the connected host with the given `method`.
  func request_raw(method: int, url: String, headers: PackedStringArray, body: PackedByteArray) -> int: pass

  ## Sets the proxy server for HTTP requests.
  func set_http_proxy(host: String, port: int) -> void: pass

  ## Sets the proxy server for HTTPS requests.
  func set_https_proxy(host: String, port: int) -> void: pass

  ## If `true`, execution will block until all data is read from the response.
  var blocking_mode_enabled: bool

  ## The connection to use for this client.
  var connection: StreamPeer

  ## The size of the buffer used and maximum bytes to read per iteration. See `read_response_body_chunk`.
  var read_chunk_size: int

  ## HTTP GET method. The GET method requests a representation of the specified resource. Requests using GET should only retrieve data.
  const METHOD_GET = 0

  ## HTTP HEAD method. The HEAD method asks for a response identical to that of a GET request, but without the response body. This is useful to request metadata like HTTP headers or to check if a resource exists.
  const METHOD_HEAD = 1

  ## HTTP POST method. The POST method is used to submit an entity to the specified resource, often causing a change in state or side effects on the server. This is often used for forms and submitting data or uploading files.
  const METHOD_POST = 2

  ## HTTP PUT method. The PUT method asks to replace all current representations of the target resource with the request payload. (You can think of POST as "create or update" and PUT as "update", although many services tend to not make a clear distinction or change their meaning).
  const METHOD_PUT = 3

  ## HTTP DELETE method. The DELETE method requests to delete the specified resource.
  const METHOD_DELETE = 4

  ## HTTP OPTIONS method. The OPTIONS method asks for a description of the communication options for the target resource. Rarely used.
  const METHOD_OPTIONS = 5

  ## HTTP TRACE method. The TRACE method performs a message loop-back test along the path to the target resource. Returns the entire HTTP request received in the response body. Rarely used.
  const METHOD_TRACE = 6

  ## HTTP CONNECT method. The CONNECT method establishes a tunnel to the server identified by the target resource. Rarely used.
  const METHOD_CONNECT = 7

  ## HTTP PATCH method. The PATCH method is used to apply partial modifications to a resource.
  const METHOD_PATCH = 8

  ## Represents the size of the `Method` enum.
  const METHOD_MAX = 9

  ## Status: Disconnected from the server.
  const STATUS_DISCONNECTED = 0

  ## Status: Currently resolving the hostname for the given URL into an IP.
  const STATUS_RESOLVING = 1

  ## Status: DNS failure: Can't resolve the hostname for the given URL.
  const STATUS_CANT_RESOLVE = 2

  ## Status: Currently connecting to server.
  const STATUS_CONNECTING = 3

  ## Status: Can't connect to the server.
  const STATUS_CANT_CONNECT = 4

  ## Status: Connection established.
  const STATUS_CONNECTED = 5

  ## Status: Currently sending request.
  const STATUS_REQUESTING = 6

  ## Status: HTTP body received.
  const STATUS_BODY = 7

  ## Status: Error in HTTP connection.
  const STATUS_CONNECTION_ERROR = 8

  ## Status: Error in TLS handshake.
  const STATUS_TLS_HANDSHAKE_ERROR = 9

  ## HTTP status code `100 Continue`. Interim response that indicates everything so far is OK and that the client should continue with the request (or ignore this status if already finished).
  const RESPONSE_CONTINUE = 100

  ## HTTP status code `101 Switching Protocol`. Sent in response to an `Upgrade` request header by the client. Indicates the protocol the server is switching to.
  const RESPONSE_SWITCHING_PROTOCOLS = 101

  ## HTTP status code `102 Processing` (WebDAV). Indicates that the server has received and is processing the request, but no response is available yet.
  const RESPONSE_PROCESSING = 102

  ## HTTP status code `200 OK`. The request has succeeded. Default response for successful requests. Meaning varies depending on the request:
  const RESPONSE_OK = 200

  ## HTTP status code `201 Created`. The request has succeeded and a new resource has been created as a result of it. This is typically the response sent after a PUT request.
  const RESPONSE_CREATED = 201

  ## HTTP status code `202 Accepted`. The request has been received but not yet acted upon. It is non-committal, meaning that there is no way in HTTP to later send an asynchronous response indicating the outcome of processing the request. It is intended for cases where another process or server handles the request, or for batch processing.
  const RESPONSE_ACCEPTED = 202

  ## HTTP status code `203 Non-Authoritative Information`. This response code means returned meta-information set is not exact set as available from the origin server, but collected from a local or a third party copy. Except this condition, 200 OK response should be preferred instead of this response.
  const RESPONSE_NON_AUTHORITATIVE_INFORMATION = 203

  ## HTTP status code `204 No Content`. There is no content to send for this request, but the headers may be useful. The user-agent may update its cached headers for this resource with the new ones.
  const RESPONSE_NO_CONTENT = 204

  ## HTTP status code `205 Reset Content`. The server has fulfilled the request and desires that the client resets the "document view" that caused the request to be sent to its original state as received from the origin server.
  const RESPONSE_RESET_CONTENT = 205

  ## HTTP status code `206 Partial Content`. This response code is used because of a range header sent by the client to separate download into multiple streams.
  const RESPONSE_PARTIAL_CONTENT = 206

  ## HTTP status code `207 Multi-Status` (WebDAV). A Multi-Status response conveys information about multiple resources in situations where multiple status codes might be appropriate.
  const RESPONSE_MULTI_STATUS = 207

  ## HTTP status code `208 Already Reported` (WebDAV). Used inside a DAV: propstat response element to avoid enumerating the internal members of multiple bindings to the same collection repeatedly.
  const RESPONSE_ALREADY_REPORTED = 208

  ## HTTP status code `226 IM Used` (WebDAV). The server has fulfilled a GET request for the resource, and the response is a representation of the result of one or more instance-manipulations applied to the current instance.
  const RESPONSE_IM_USED = 226

  ## HTTP status code `300 Multiple Choice`. The request has more than one possible responses and there is no standardized way to choose one of the responses. User-agent or user should choose one of them.
  const RESPONSE_MULTIPLE_CHOICES = 300

  ## HTTP status code `301 Moved Permanently`. Redirection. This response code means the URI of requested resource has been changed. The new URI is usually included in the response.
  const RESPONSE_MOVED_PERMANENTLY = 301

  ## HTTP status code `302 Found`. Temporary redirection. This response code means the URI of requested resource has been changed temporarily. New changes in the URI might be made in the future. Therefore, this same URI should be used by the client in future requests.
  const RESPONSE_FOUND = 302

  ## HTTP status code `303 See Other`. The server is redirecting the user agent to a different resource, as indicated by a URI in the Location header field, which is intended to provide an indirect response to the original request.
  const RESPONSE_SEE_OTHER = 303

  ## HTTP status code `304 Not Modified`. A conditional GET or HEAD request has been received and would have resulted in a 200 OK response if it were not for the fact that the condition evaluated to `false`.
  const RESPONSE_NOT_MODIFIED = 304

  ## HTTP status code `305 Use Proxy`.
  const RESPONSE_USE_PROXY = 305

  ## HTTP status code `306 Switch Proxy`.
  const RESPONSE_SWITCH_PROXY = 306

  ## HTTP status code `307 Temporary Redirect`. The target resource resides temporarily under a different URI and the user agent MUST NOT change the request method if it performs an automatic redirection to that URI.
  const RESPONSE_TEMPORARY_REDIRECT = 307

  ## HTTP status code `308 Permanent Redirect`. The target resource has been assigned a new permanent URI and any future references to this resource ought to use one of the enclosed URIs.
  const RESPONSE_PERMANENT_REDIRECT = 308

  ## HTTP status code `400 Bad Request`. The request was invalid. The server cannot or will not process the request due to something that is perceived to be a client error (e.g., malformed request syntax, invalid request message framing, invalid request contents, or deceptive request routing).
  const RESPONSE_BAD_REQUEST = 400

  ## HTTP status code `401 Unauthorized`. Credentials required. The request has not been applied because it lacks valid authentication credentials for the target resource.
  const RESPONSE_UNAUTHORIZED = 401

  ## HTTP status code `402 Payment Required`. This response code is reserved for future use. Initial aim for creating this code was using it for digital payment systems, however this is not currently used.
  const RESPONSE_PAYMENT_REQUIRED = 402

  ## HTTP status code `403 Forbidden`. The client does not have access rights to the content, i.e. they are unauthorized, so server is rejecting to give proper response. Unlike `401`, the client's identity is known to the server.
  const RESPONSE_FORBIDDEN = 403

  ## HTTP status code `404 Not Found`. The server can not find requested resource. Either the URL is not recognized or the endpoint is valid but the resource itself does not exist. May also be sent instead of 403 to hide existence of a resource if the client is not authorized.
  const RESPONSE_NOT_FOUND = 404

  ## HTTP status code `405 Method Not Allowed`. The request's HTTP method is known by the server but has been disabled and cannot be used. For example, an API may forbid DELETE-ing a resource. The two mandatory methods, GET and HEAD, must never be disabled and should not return this error code.
  const RESPONSE_METHOD_NOT_ALLOWED = 405

  ## HTTP status code `406 Not Acceptable`. The target resource does not have a current representation that would be acceptable to the user agent, according to the proactive negotiation header fields received in the request. Used when negotiation content.
  const RESPONSE_NOT_ACCEPTABLE = 406

  ## HTTP status code `407 Proxy Authentication Required`. Similar to 401 Unauthorized, but it indicates that the client needs to authenticate itself in order to use a proxy.
  const RESPONSE_PROXY_AUTHENTICATION_REQUIRED = 407

  ## HTTP status code `408 Request Timeout`. The server did not receive a complete request message within the time that it was prepared to wait.
  const RESPONSE_REQUEST_TIMEOUT = 408

  ## HTTP status code `409 Conflict`. The request could not be completed due to a conflict with the current state of the target resource. This code is used in situations where the user might be able to resolve the conflict and resubmit the request.
  const RESPONSE_CONFLICT = 409

  ## HTTP status code `410 Gone`. The target resource is no longer available at the origin server and this condition is likely permanent.
  const RESPONSE_GONE = 410

  ## HTTP status code `411 Length Required`. The server refuses to accept the request without a defined Content-Length header.
  const RESPONSE_LENGTH_REQUIRED = 411

  ## HTTP status code `412 Precondition Failed`. One or more conditions given in the request header fields evaluated to `false` when tested on the server.
  const RESPONSE_PRECONDITION_FAILED = 412

  ## HTTP status code `413 Entity Too Large`. The server is refusing to process a request because the request payload is larger than the server is willing or able to process.
  const RESPONSE_REQUEST_ENTITY_TOO_LARGE = 413

  ## HTTP status code `414 Request-URI Too Long`. The server is refusing to service the request because the request-target is longer than the server is willing to interpret.
  const RESPONSE_REQUEST_URI_TOO_LONG = 414

  ## HTTP status code `415 Unsupported Media Type`. The origin server is refusing to service the request because the payload is in a format not supported by this method on the target resource.
  const RESPONSE_UNSUPPORTED_MEDIA_TYPE = 415

  ## HTTP status code `416 Requested Range Not Satisfiable`. None of the ranges in the request's Range header field overlap the current extent of the selected resource or the set of ranges requested has been rejected due to invalid ranges or an excessive request of small or overlapping ranges.
  const RESPONSE_REQUESTED_RANGE_NOT_SATISFIABLE = 416

  ## HTTP status code `417 Expectation Failed`. The expectation given in the request's Expect header field could not be met by at least one of the inbound servers.
  const RESPONSE_EXPECTATION_FAILED = 417

  ## HTTP status code `418 I'm A Teapot`. Any attempt to brew coffee with a teapot should result in the error code "418 I'm a teapot". The resulting entity body MAY be short and stout.
  const RESPONSE_IM_A_TEAPOT = 418

  ## HTTP status code `421 Misdirected Request`. The request was directed at a server that is not able to produce a response. This can be sent by a server that is not configured to produce responses for the combination of scheme and authority that are included in the request URI.
  const RESPONSE_MISDIRECTED_REQUEST = 421

  ## HTTP status code `422 Unprocessable Entity` (WebDAV). The server understands the content type of the request entity (hence a 415 Unsupported Media Type status code is inappropriate), and the syntax of the request entity is correct (thus a 400 Bad Request status code is inappropriate) but was unable to process the contained instructions.
  const RESPONSE_UNPROCESSABLE_ENTITY = 422

  ## HTTP status code `423 Locked` (WebDAV). The source or destination resource of a method is locked.
  const RESPONSE_LOCKED = 423

  ## HTTP status code `424 Failed Dependency` (WebDAV). The method could not be performed on the resource because the requested action depended on another action and that action failed.
  const RESPONSE_FAILED_DEPENDENCY = 424

  ## HTTP status code `426 Upgrade Required`. The server refuses to perform the request using the current protocol but might be willing to do so after the client upgrades to a different protocol.
  const RESPONSE_UPGRADE_REQUIRED = 426

  ## HTTP status code `428 Precondition Required`. The origin server requires the request to be conditional.
  const RESPONSE_PRECONDITION_REQUIRED = 428

  ## HTTP status code `429 Too Many Requests`. The user has sent too many requests in a given amount of time (see "rate limiting"). Back off and increase time between requests or try again later.
  const RESPONSE_TOO_MANY_REQUESTS = 429

  ## HTTP status code `431 Request Header Fields Too Large`. The server is unwilling to process the request because its header fields are too large. The request MAY be resubmitted after reducing the size of the request header fields.
  const RESPONSE_REQUEST_HEADER_FIELDS_TOO_LARGE = 431

  ## HTTP status code `451 Response Unavailable For Legal Reasons`. The server is denying access to the resource as a consequence of a legal demand.
  const RESPONSE_UNAVAILABLE_FOR_LEGAL_REASONS = 451

  ## HTTP status code `500 Internal Server Error`. The server encountered an unexpected condition that prevented it from fulfilling the request.
  const RESPONSE_INTERNAL_SERVER_ERROR = 500

  ## HTTP status code `501 Not Implemented`. The server does not support the functionality required to fulfill the request.
  const RESPONSE_NOT_IMPLEMENTED = 501

  ## HTTP status code `502 Bad Gateway`. The server, while acting as a gateway or proxy, received an invalid response from an inbound server it accessed while attempting to fulfill the request. Usually returned by load balancers or proxies.
  const RESPONSE_BAD_GATEWAY = 502

  ## HTTP status code `503 Service Unavailable`. The server is currently unable to handle the request due to a temporary overload or scheduled maintenance, which will likely be alleviated after some delay. Try again later.
  const RESPONSE_SERVICE_UNAVAILABLE = 503

  ## HTTP status code `504 Gateway Timeout`. The server, while acting as a gateway or proxy, did not receive a timely response from an upstream server it needed to access in order to complete the request. Usually returned by load balancers or proxies.
  const RESPONSE_GATEWAY_TIMEOUT = 504

  ## HTTP status code `505 HTTP Version Not Supported`. The server does not support, or refuses to support, the major version of HTTP that was used in the request message.
  const RESPONSE_HTTP_VERSION_NOT_SUPPORTED = 505

  ## HTTP status code `506 Variant Also Negotiates`. The server has an internal configuration error: the chosen variant resource is configured to engage in transparent content negotiation itself, and is therefore not a proper end point in the negotiation process.
  const RESPONSE_VARIANT_ALSO_NEGOTIATES = 506

  ## HTTP status code `507 Insufficient Storage`. The method could not be performed on the resource because the server is unable to store the representation needed to successfully complete the request.
  const RESPONSE_INSUFFICIENT_STORAGE = 507

  ## HTTP status code `508 Loop Detected`. The server terminated an operation because it encountered an infinite loop while processing a request with "Depth: infinity". This status indicates that the entire operation failed.
  const RESPONSE_LOOP_DETECTED = 508

  ## HTTP status code `510 Not Extended`. The policy for accessing the resource has not been met in the request. The server should send back all the information necessary for the client to issue an extended request.
  const RESPONSE_NOT_EXTENDED = 510

  ## HTTP status code `511 Network Authentication Required`. The client needs to authenticate to gain network access.
  const RESPONSE_NETWORK_AUTH_REQUIRED = 511
