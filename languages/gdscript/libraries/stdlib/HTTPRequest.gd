## A node with the ability to send HTTP(S) requests.
class HTTPRequest extends Node:

  ## Cancels the current request.
  func cancel_request() -> void: pass

  ## Returns the response body length.
  func get_body_size() -> int: pass

  ## Returns the number of bytes this HTTPRequest downloaded.
  func get_downloaded_bytes() -> int: pass

  ## Returns the current status of the underlying `HTTPClient`.
  func get_http_client_status() -> int: pass

  ## Creates request on the underlying `HTTPClient`. If there is no configuration errors, it tries to connect using `HTTPClient.connect_to_host` and passes parameters onto `HTTPClient.request`.
  func request(url: String, custom_headers: PackedStringArray = PackedStringArray(), method: int = 0, request_data: String = "") -> int: pass

  ## Creates request on the underlying `HTTPClient` using a raw array of bytes for the request body. If there is no configuration errors, it tries to connect using `HTTPClient.connect_to_host` and passes parameters onto `HTTPClient.request`.
  func request_raw(url: String, custom_headers: PackedStringArray = PackedStringArray(), method: int = 0, request_data_raw: PackedByteArray = PackedByteArray()) -> int: pass

  ## Sets the proxy server for HTTP requests.
  func set_http_proxy(host: String, port: int) -> void: pass

  ## Sets the proxy server for HTTPS requests.
  func set_https_proxy(host: String, port: int) -> void: pass

  ## Sets the `TLSOptions` to be used when connecting to an HTTPS server. See `TLSOptions.client`.
  func set_tls_options(client_options: TLSOptions) -> void: pass

  ## Emitted when a request is completed.
  signal request_completed(result: int, response_code: int, headers: PackedStringArray, body: PackedByteArray)

  ## If `true`, this header will be added to each request: `Accept-Encoding: gzip, deflate` telling servers that it's okay to compress response bodies.
  var accept_gzip: bool

  ## If `true` and the server responds with HTTP status code `206 Partial Content`, the response body will be appended to the existing `download_file` instead of overwriting it. If the server responds with `200 OK` (e.g. if it does not support range requests), the file will be overwritten as usual.
  var append_to_download_file: bool

  ## Maximum allowed size for response bodies. If the response body is compressed, this will be used as the maximum allowed size for the decompressed body.
  var body_size_limit: int

  ## The size of the buffer used and maximum bytes to read per iteration. See `HTTPClient.read_chunk_size`.
  var download_chunk_size: int

  ## The file to download into. Will output any received file into it.
  var download_file: String

  ## If `true`, the partially downloaded file set via `download_file` will not be deleted when the request fails or is canceled. This allows resuming an interrupted download later by sending a new request with an HTTP [code skip-lint]Range[/code] header and `append_to_download_file` set to `true`.
  var keep_partial_download: bool

  ## Maximum number of allowed redirects.
  var max_redirects: int

  ## The duration to wait before a request times out, in seconds (independent of `Engine.time_scale`). If `timeout` is set to `0.0`, the request will never time out.
  var timeout: float

  ## If `true`, multithreading is used to improve performance.
  var use_threads: bool

  ## Request successful.
  const RESULT_SUCCESS = 0

  ## Request failed due to a mismatch between the expected and actual chunked body size during transfer. Possible causes include network errors, server misconfiguration, or issues with chunked encoding.
  const RESULT_CHUNKED_BODY_SIZE_MISMATCH = 1

  ## Request failed while connecting.
  const RESULT_CANT_CONNECT = 2

  ## Request failed while resolving.
  const RESULT_CANT_RESOLVE = 3

  ## Request failed due to connection (read/write) error.
  const RESULT_CONNECTION_ERROR = 4

  ## Request failed on TLS handshake.
  const RESULT_TLS_HANDSHAKE_ERROR = 5

  ## Request does not have a response (yet).
  const RESULT_NO_RESPONSE = 6

  ## Request exceeded its maximum size limit, see `body_size_limit`.
  const RESULT_BODY_SIZE_LIMIT_EXCEEDED = 7

  ## Request failed due to an error while decompressing the response body. Possible causes include unsupported or incorrect compression format, corrupted data, or incomplete transfer.
  const RESULT_BODY_DECOMPRESS_FAILED = 8

  ## Request failed (currently unused).
  const RESULT_REQUEST_FAILED = 9

  ## HTTPRequest couldn't open the download file.
  const RESULT_DOWNLOAD_FILE_CANT_OPEN = 10

  ## HTTPRequest couldn't write to the download file.
  const RESULT_DOWNLOAD_FILE_WRITE_ERROR = 11

  ## Request reached its maximum redirect limit, see `max_redirects`.
  const RESULT_REDIRECT_LIMIT_REACHED = 12

  ## Request failed due to a timeout. If you expect requests to take a long time, try increasing the value of `timeout` or setting it to `0.0` to remove the timeout completely.
  const RESULT_TIMEOUT = 13
