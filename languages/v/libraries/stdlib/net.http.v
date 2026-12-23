// `net.http` is V's HTTP client and server. The client speaks HTTP/1.1 and HTTP/2, with HTTP/3 available behind `-d http3`; the server speaks HTTP/1.1 and, opt-in, HTTP/2 — over plain TCP or with TLS termination.
module http

  // default_http1_request_head_timeout is the total time allowed to read an HTTP/1 request head.
  pub const default_http1_request_head_timeout

  // Default port for the HTTPS listener. Specify a port explicitly when deploying behind a proxy.
  // Use `http.default_https_server_port` for the declared value `9043`.
  pub const default_https_server_port

  // default_max_http1_request_body_size is the default HTTP/1.1 request body limit.
  pub const default_max_http1_request_body_size

  // default_max_http1_request_head_size is the maximum size of an HTTP/1 request line and headers.
  pub const default_max_http1_request_head_size
  // Default max total decompressed bytes in `net.http`, defined as `i64(16 * 1024 * 1024)`.
  pub const default_max_total_decompressed_bytes

  // HTTP listener port used when the server configuration omits an explicit port.
  // Use `http.default_server_port` for the declared value `9009`.
  pub const default_server_port

  // h2_client_preface is the fixed sequence a client sends to start an HTTP/2
  // connection, immediately followed by a SETTINGS frame (RFC 7540 Section 3.5).
  pub const h2_client_preface

  // h2_default_initial_window is the initial flow-control window for both the
  // connection and new streams (RFC 7540 Section 6.9.2).
  pub const h2_default_initial_window

  // h2_default_max_frame_size is the initial SETTINGS_MAX_FRAME_SIZE
  // (RFC 7540 Section 6.5.2), and the smallest value a peer may set it to.
  pub const h2_default_max_frame_size

  // h2_err_retryable_code tags stream errors where the request provably never
  // reached server processing (GOAWAY-unprocessed, connection closed before the
  // request was sent, admission refused), so it is safe to retry on a fresh
  // connection even for non-idempotent methods.
  pub const h2_err_retryable_code
  // H2 flag ack in `net.http`, defined as `u8(0x1)`.
  pub const h2_flag_ack
  // H2 flag end headers in `net.http`, defined as `u8(0x4)`.
  pub const h2_flag_end_headers

  // HTTP/2 frame flags (RFC 7540 Section 6). The same bit is reused across
  // frame types with different meanings.
  pub const h2_flag_end_stream
  // H2 flag padded in `net.http`, defined as `u8(0x8)`.
  pub const h2_flag_padded
  // H2 flag priority in `net.http`, defined as `u8(0x20)`.
  pub const h2_flag_priority
  // H2 frame continuation in `net.http`, defined as `u8(0x9)`.
  pub const h2_frame_continuation

  // HTTP/2 frame types (RFC 7540 Section 6).
  pub const h2_frame_data
  // H2 frame goaway in `net.http`, defined as `u8(0x7)`.
  pub const h2_frame_goaway

  // h2_frame_header_len is the fixed size of a frame header in bytes.
  pub const h2_frame_header_len
  // H2 frame headers in `net.http`, defined as `u8(0x1)`.
  pub const h2_frame_headers
  // H2 frame ping in `net.http`, defined as `u8(0x6)`.
  pub const h2_frame_ping
  // H2 frame priority in `net.http`, defined as `u8(0x2)`.
  pub const h2_frame_priority
  // H2 frame push promise in `net.http`, defined as `u8(0x5)`.
  pub const h2_frame_push_promise
  // H2 frame rst stream in `net.http`, defined as `u8(0x3)`.
  pub const h2_frame_rst_stream
  // H2 frame settings in `net.http`, defined as `u8(0x4)`.
  pub const h2_frame_settings
  // H2 frame window update in `net.http`, defined as `u8(0x8)`.
  pub const h2_frame_window_update

  // h2_hpack_default_table_size is the default maximum size of the HPACK
  // dynamic table, in bytes (RFC 7541 Section 4.2, and the default value of
  // SETTINGS_HEADER_TABLE_SIZE).
  pub const h2_hpack_default_table_size

  // h2_max_max_frame_size is the largest permitted SETTINGS_MAX_FRAME_SIZE
  // (RFC 7540 Section 6.5.2): 2^24-1 bytes.
  pub const h2_max_max_frame_size
  // H2 settings enable push in `net.http`, defined as `u16(0x2)`.
  pub const h2_settings_enable_push

  // HTTP/2 setting identifiers (RFC 7540 Section 6.5.2).
  pub const h2_settings_header_table_size
  // H2 settings initial window size in `net.http`, defined as `u16(0x4)`.
  pub const h2_settings_initial_window_size
  // H2 settings max concurrent streams in `net.http`, defined as `u16(0x3)`.
  pub const h2_settings_max_concurrent_streams
  // H2 settings max frame size in `net.http`, defined as `u16(0x5)`.
  pub const h2_settings_max_frame_size
  // H2 settings max header list size in `net.http`, defined as `u16(0x6)`.
  pub const h2_settings_max_header_list_size

  // h3_err_retryable_code tags a failure where the request provably never
  // reached the server (the connection died, or the local stream/send setup
  // failed, before any bytes could have left this endpoint) -- safe to retry
  // on a fresh connection. Mirrors h2_err_retryable_code (h2_mux_conn.v)
  // exactly, kept as its own distinct constant rather than reused: the two
  // protocols' retry loops (h2_round_trip / the future h3_round_trip, 12d)
  // are independent call sites and must never be confused by sharing a code.
  pub const h3_err_retryable_code

  // max_headers is the number of fields that a `Header` can hold.
  pub const max_headers

  // CommonHeader is an enum of the most common HTTP headers
  pub enum CommonHeader

  // H2ErrorCode is an HTTP/2 error code, as used in RST_STREAM and GOAWAY
  // frames (RFC 7540 Section 7).
  pub enum H2ErrorCode

  // The methods listed here are all of those on the list available at:
  // https://www.iana.org/assignments/http-methods/http-methods.xhtml
  // as of 2023-06-20
  pub enum Method

  // SameSite allows a server to define a cookie attribute making it impossible for
  // the browser to send this cookie along with cross-site requests. The main
  // goal is to mitigate the risk of cross-origin information leakage, and provide
  // some protection against cross-site request forgery attacks.
  //
  // See https://tools.ietf.org/html/draft-ietf-httpbis-cookie-same-site-00 for details.
  pub enum SameSite
  // Select one of the server status alternatives in `net.http`. Returned by `http.Server.status()`.
  pub enum ServerStatus

  // The status codes listed here are based on the comprehensive list,
  // available at:
  // https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
  pub enum Status

  // The versions listed here are the most common ones.
  pub enum Version
  // Return a printable representation of the value, as used by string interpolation.
  pub fn (s CommonHeader) str() string

  // str returns the serialization of the cookie for use in a Cookie header
  // (if only Name and Value are set) or a Set-Cookie response
  // header (if other fields are set).
  //
  // If c.name is not an RFC 9110 token (letters, digits and any of !#$%&'*+-.^_`|~),
  // the empty string is returned.
  pub fn (s Cookie) str() string

  // cookies returns the cookies that should be sent with a request to `raw_url`.
  // Invalid, hostless and non-HTTP(S) URLs return no cookies.
  pub fn (s CookieJar) cookies(raw_url string) []Cookie

  // cookies_header returns a "Cookie" header value for `raw_url`.
  pub fn (s CookieJar) cookies_header(raw_url string) string

  // set_cookies stores the cookies returned for `raw_url`. Existing cookies
  // with the same name, domain and path are replaced.
  // Invalid, hostless and non-HTTP(S) URLs are ignored, as are invalid or unrelated domains.
  pub fn (s CookieJar) set_cookies(raw_url string, cookies []Cookie)

  // do sends `req` and returns the response, after the request's stream closes.
  pub fn (s H2Conn) do(req H2ClientRequest) !H2ClientResponse

  // str returns the RFC name of the error code.
  pub fn (s H2ErrorCode) str() string

  // encode serialises a frame to its on-the-wire bytes. The encoder never emits
  // padding.
  pub fn (s H2Frame) encode() []u8

  // decode parses one HPACK header block and returns its header fields,
  // updating the dynamic table as instructed by the block.
  pub fn (s H2HpackDecoder) decode(block []u8) ![]H2HeaderField

  // set_max_dynamic_size updates the maximum dynamic-table size the decoder will
  // accept (i.e. the SETTINGS_HEADER_TABLE_SIZE value advertised to the peer),
  // shrinking the table immediately if needed.
  pub fn (s H2HpackDecoder) set_max_dynamic_size(n int)

  // encode returns the HPACK header block for `fields`.
  pub fn (s H2HpackEncoder) encode(fields []H2HeaderField) []u8

  // can_take_new_request reports whether a new request may be admitted on this
  // connection right now (it may still be refused later under smu).
  pub fn (s H2MuxConn) can_take_new_request() bool

  // do sends one request over the connection, concurrently with other streams,
  // and returns its response. Errors carrying h2_err_retryable_code are safe to
  // retry on a fresh connection.
  pub fn (s H2MuxConn) do(req H2ClientRequest) !H2ClientResponse

  // is_idle_expired reports whether this connection has had zero in-flight
  // streams for longer than `idle_timeout` -- the h2 pool's counterpart to
  // Transport.checkout's h1_idle expiry check (transport.v). Without this,
  // h2_round_trip's fast path only checked can_take_new_request() (stream
  // capacity), so a pooled h2 connection could sit idle indefinitely past the
  // documented idle_timeout and still be reused, unlike h1 (Codex P2,
  // vlang/v#27643 pullrequestreview-4631763931, discussion 3525390896).
  pub fn (s H2MuxConn) is_idle_expired(idle_timeout time.Duration) bool

  // release drops the owner's reference. The connection tears its transport
  // down once the reader has exited and all references are gone.
  pub fn (s H2MuxConn) release()

  // shutdown_when_idle asks the connection to retire: no new requests are
  // admitted, and once no requests are in flight and the owner's reference is
  // released, the transport is closed.
  pub fn (s H2MuxConn) shutdown_when_idle()

  // can_take_new_request reports whether a new request may be admitted on
  // this connection right now (it may still be refused later, e.g. if the
  // driver's own open_request_stream hits QUIC's peer-imposed stream limit --
  // that failure is per-request retryable, not connection-fatal). Mirrors
  // H2MuxConn.can_take_new_request's contract exactly, for Transport's shared
  // eviction/pool logic (transport.v) to treat both uniformly.
  pub fn (s H3MuxConn) can_take_new_request() bool

  // do sends one request over the connection, concurrently with other
  // requests, and returns its response. Errors carrying h3_err_retryable_code
  // are safe to retry on a fresh connection.
  pub fn (s H3MuxConn) do(req H3ClientRequest) !H3ClientResponse

  // is_idle_expired reports whether this connection has had zero in-flight
  // requests for longer than `idle_timeout`. Mirrors H2MuxConn.is_idle_expired
  // exactly.
  pub fn (s H3MuxConn) is_idle_expired(idle_timeout time.Duration) bool

  // release drops the owner's reference. See `refs`'s own doc comment: unlike
  // H2MuxConn.release, this alone never triggers teardown.
  pub fn (s H3MuxConn) release()

  // shutdown_when_idle asks the connection to retire: no new requests are
  // admitted, and once no requests are in flight the driver thread tears the
  // connection down on its own (see this struct's own doc comment on `refs`).
  pub fn (s H3MuxConn) shutdown_when_idle()

  // add appends a value to the header key.
  // The value is dropped if the header already holds `max_headers` fields.
  // CR, LF and NUL can not be part of a field value (RFC 9110 section 5.5):
  // each of them is stored as a space.
  pub fn (s Header) add(key CommonHeader, value string)

  // add_custom appends a value to a custom header key. This function will
  // return an error if the key contains invalid header characters, and a
  // `HeaderLimitError` if the header already holds `max_headers` fields.
  // The key is rejected here because it is not checked again when the header is
  // sent: a name with a CR, LF, colon or space in it would otherwise be written
  // to the connection as it is, and could add or split header fields there.
  // To get the canonical form of a name that may be invalid, use
  // `canonical_header_key`, which never fails.
  // A value that contains CR, LF or NUL is rejected with a `HeaderValueError`.
  pub fn (s Header) add_custom(key string, value string) !

  // add_custom_map appends the value for each custom header key.
  // It returns a `HeaderValueError` for a value that contains CR, LF or NUL.
  pub fn (s Header) add_custom_map(kvs map[string]string) !

  // add_map appends the value for each header key.
  // CR, LF and NUL in a value are replaced by a space, see `add`.
  pub fn (s Header) add_map(kvs map[CommonHeader]string)

  // contains returns whether the header key exists in the map.
  pub fn (s Header) contains(key CommonHeader) bool

  // contains_custom returns whether the custom header key exists in the map.
  pub fn (s Header) contains_custom(key string, flags HeaderQueryConfig) bool

  // custom_values gets all values for the custom header.
  pub fn (s Header) custom_values(key string, flags HeaderQueryConfig) []string

  // delete deletes all values for a key.
  pub fn (s Header) delete(key CommonHeader)

  // delete_custom deletes all values for a custom header key.
  pub fn (s Header) delete_custom(key string)
  // Release the storage owned by this instance. Discard outstanding views into its data before freeing it.
  pub fn (s Header) free()

  // get gets the first value for the CommonHeader, or none if the key
  // does not exist.
  pub fn (s Header) get(key CommonHeader) ?string

  // get_custom gets the first value for the custom header, or none if
  // the key does not exist.
  pub fn (s Header) get_custom(key string, flags HeaderQueryConfig) ?string

  // join combines two Header structs into a new Header struct.
  // The fields of `other` that do not fit in `max_headers` are dropped.
  // CR, LF and NUL in a value of `other` are replaced by a space, see `add`.
  pub fn (s Header) join(other Header) Header

  // keys gets all header keys as strings
  pub fn (s Header) keys() []string

  // render renders the Header into a string for use in sending HTTP
  // requests. All header lines will end in `\r\n`
  // The SP and HTAB bytes at the start and end of a value are not written, as
  // in Go's `Header.Write`: they are not part of a field value (RFC 9110 section
  // 5.5). `get` and `values` still return the value as it was stored.
  pub fn (s Header) render(flags HeaderRenderConfig) string

  // render_into_sb works like render, but uses a preallocated string builder instead.
  // This method should be used only for performance critical applications.
  pub fn (s Header) render_into_sb(mut sb strings.Builder, flags HeaderRenderConfig)

  // set sets the key-value pair. This function will clear any other values
  // that exist for the CommonHeader.
  // A key that is not present yet is dropped if the header already holds
  // `max_headers` fields.
  // CR, LF and NUL in the value are replaced by a space, see `add`.
  pub fn (s Header) set(key CommonHeader, value string)

  // set_custom sets the key-value pair for a custom header key. This
  // function will clear any other values that exist for the header. This
  // function will return an error if the key contains invalid header
  // characters, and a `HeaderLimitError` if the key is not present yet and
  // the header already holds `max_headers` fields.
  // As in `add_custom`, the key is rejected here because it is not checked
  // again when the header is sent.
  // A value that contains CR, LF or NUL is rejected with a `HeaderValueError`.
  pub fn (s Header) set_custom(key string, value string) !

  // starting_with gets the first header starting with key, or none if
  // the key does not exist.
  pub fn (s Header) starting_with(key string) !string

  // str returns the headers string as seen in HTTP/1.1 requests.
  // Key order is not guaranteed.
  pub fn (s Header) str() string

  // unique_keys gets header names deduplicated case-insensitively, retaining the
  // first spelling. Use this when serializing HTTP fields.
  pub fn (s Header) unique_keys() []string

  // values gets all values for the CommonHeader.
  pub fn (s Header) values(key CommonHeader) []string
  // Return the numeric code associated with this error.
  pub fn (s HeaderKeyError) code() int
  // Return the error message for display or logging. Use the error type for programmatic handling.
  pub fn (s HeaderKeyError) msg() string

  // msg returns the description of the error.
  pub fn (s HeaderLimitError) msg() string

  // msg returns the description of the error. It names the field and the byte,
  // and leaves the value out, which can be a credential.
  pub fn (s HeaderValueError) msg() string

  // str returns the configured proxy URL for logging and debugging.
  pub fn (s HttpProxy) str() string

  // str returns the string representation of the HTTP Method `m`.
  pub fn (s Method) str() string
  // Return the error message for display or logging. Use the error type for programmatic handling.
  pub fn (s MultiplePathAttributesError) msg() string

  // add_cookie adds a cookie to the request. The name and value are stored as given,
  // and `Request.cookie` returns them unchanged. They are sanitized when the request
  // is sent: see `cookie_header_value` for what is written to the Cookie header.
  pub fn (s Request) add_cookie(c Cookie)

  // add_custom_header adds the key and value of an HTTP request header
  // This method may fail if the key contains characters that are not permitted
  // or the value contains CR, LF or NUL
  pub fn (s Request) add_custom_header(key string, val string) !

  // add_header adds the key and value of an HTTP request header
  // To add a custom header, use add_custom_header
  // CR, LF and NUL in the value are replaced by a space, see `Header.add`
  pub fn (s Request) add_header(key CommonHeader, val string)

  // cookie returns the named cookie provided in the request or `none` if not found.
  // If multiple cookies match the given name, only one cookie will be returned.
  pub fn (s Request) cookie(name string) ?Cookie

  // cookie_header_value returns the value net.http sends in the Cookie header,
  // combining request cookies and explicit Cookie field values.
  //
  // A request cookie (from `add_cookie`, or from `cookies` of `http.fetch`) is written
  // as one `name=value` pair. Its value goes through `sanitize_cookie_value`, which
  // removes control characters, quotes, semicolons, backslashes and non-ASCII bytes.
  // A cookie whose name is empty, or contains `;`, `=`, a space, a control character
  // or a non-ASCII byte, is left out: rewriting the name would send another cookie.
  // Explicit Cookie field values of the header are appended unchanged.
  pub fn (s Request) cookie_header_value() string

  // do will send the HTTP request and returns `http.Response` as soon as the response is received
  // It returns a `HeaderValueError` if `user_agent` contains CR, LF or NUL
  pub fn (s Request) do() !Response

  // referer returns 'Referer' header value of the given request
  pub fn (s Request) referer() string

  // remote_ip returns just the IP part of `req.remote_addr`, without the port,
  // for example `127.0.0.1` or `::1`. A scoped IPv6 address keeps its zone
  // (`fe80::1%3`), which is part of the address rather than of the port.
  // It returns an empty string for a request that was not received by
  // `http.Server`. See `Request.remote_addr`.
  pub fn (s Request) remote_ip() string

  // reset frees request-owned data and resets the request to default values.
  pub fn (s Request) reset()

  // msg returns why a declared request body exceeds the configured limit.
  pub fn (s RequestBodyLimitError) msg() string
  // Return the error message for display or logging. Use the error type for programmatic handling.
  pub fn (s RequestHeaderLimitError) msg() string

  // Formats resp to bytes suitable for HTTP response transmission
  pub fn (s Response) bytes() []u8

  // Formats resp to a string suitable for HTTP response transmission
  pub fn (s Response) bytestr() string

  // cookies parses the Set-Cookie headers into Cookie objects
  pub fn (s Response) cookies() []Cookie

  // set_status sets the status_code and status_msg of the response
  pub fn (s Response) set_status(s Status)

  // set_version sets the http_version string of the response
  pub fn (s Response) set_version(v Version)

  // status parses the status_code and returns a corresponding enum field of Status
  pub fn (s Response) status() Status

  // version parses the version
  pub fn (s Response) version() Version

  // write_to appends the raw HTTP response bytes (status line, headers and body)
  // to `sb`, letting a caller serialize directly into an existing buffer instead of
  // allocating a fresh one via bytes()/bytestr(). Since strings.Builder is a []u8,
  // a server can reuse its per-connection write buffer as the target and avoid a
  // per-response allocation and copy.
  pub fn (s Response) write_to(mut sb strings.Builder)

  // code marks a deterministic encoding-layer limit error as non-retryable.
  pub fn (s ResponseContentEncodingLayerLimitError) code() int

  // msg returns the maximum number of accepted Content-Encoding layers.
  pub fn (s ResponseContentEncodingLayerLimitError) msg() string

  // code marks a deterministic decompression limit error as non-retryable.
  pub fn (s ResponseDecompressionLimitError) code() int

  // msg returns which decoded-output limit was exceeded.
  pub fn (s ResponseDecompressionLimitError) msg() string

  // handle satisfies the http.Handler interface so ReverseProxy can be used
  // directly as an http.Server handler.
  pub fn (s ReverseProxy) handle(req Request) Response

  // proxy forwards `req` to the upstream server and returns the response.
  pub fn (s ReverseProxy) proxy(mut req Request) !Response

  // encode serializes the event to the SSE wire format.
  // Multi-line `data` is split into one `data:` line per line, as required by
  // the specification: a bare newline inside `data` would otherwise terminate
  // the field early and corrupt the event framing. CRLF and lone CR line endings
  // are normalized to LF before splitting. `id` and `event` must be single-line,
  // so line breaks are stripped from them to avoid injecting extra fields.
  pub fn (s SSEEvent) encode() string

  // encode_into appends the wire format of the event to `sb`, reusing its buffer.
  // Prefer it over `encode` when serializing several events into one payload,
  // so only a single allocation backs the whole stream.
  pub fn (s SSEEvent) encode_into(mut sb strings.Builder)

  // close immediately closes the port and signals the server that it has been closed.
  // A successfully closed listener is cleared so listen_and_serve can reopen it.
  pub fn (s Server) close()

  // listen_and_serve listens on `s.addr`, or uses an explicitly supplied TCP listener, and
  // uses `s.parse_and_respond` to handle requests on incoming connections with `s.handler`.
  pub fn (s Server) listen_and_serve()

  // status indicates whether the server is running, stopped, or closed.
  pub fn (s Server) status() ServerStatus

  // stop signals the server that it should not respond anymore.
  pub fn (s Server) stop()

  // wait_till_running allows you to synchronise your calling (main) thread, with the state of the server
  // (when the server is running in another thread).
  // It returns an error, after params.max_retries * params.retry_period_ms
  // milliseconds have passed, without that expected server transition.
  pub fn (s Server) wait_till_running(params WaitTillRunningParams) !int

  // on_chunk is called multiple times, once per chunk of received content.
  pub fn (s SilentStreamingDownloader) on_chunk(request &Request, chunk []u8, already_received u64, expected u64) !

  // on_finish is called once at the end of the download.
  pub fn (s SilentStreamingDownloader) on_finish(request &Request, response &Response) !

  // on_start is called once at the start of the download.
  pub fn (s SilentStreamingDownloader) on_start(mut request Request, path string) !

  // int converts an assigned and known Status to its integral equivalent.
  // if a Status is unknown or unassigned, this method will return zero
  pub fn (s Status) int() int

  // is_error will return true if the status code represents either a client or
  // a server error; otherwise will return false
  pub fn (s Status) is_error() bool

  // is_success will return true if the status code represents either an
  // informational, success, or redirection response; otherwise will return false
  pub fn (s Status) is_success() bool

  // is_valid returns true if the status code is assigned and known
  pub fn (s Status) is_valid() bool

  // str returns the standard HTTP reason phrase for Status `code`.
  // Unknown, unassigned, and legacy nonstandard statuses have no standard phrase.
  pub fn (s Status) str() string

  // handle removes the prefix from matching URL paths, preserving query strings
  // and escaped path suffixes. Unmatched or malformed URLs receive a 404 response.
  pub fn (s StripPrefixHandler) handle(req Request) Response

  // on_chunk is called multiple times, once per chunk of received content.
  pub fn (s TerminalStreamingDownloader) on_chunk(request &Request, chunk []u8, already_received u64, expected u64) !

  // on_finish is called once at the end of the download.
  pub fn (s TerminalStreamingDownloader) on_finish(request &Request, response &Response) !

  // on_start is called once at the start of the download.
  pub fn (s TerminalStreamingDownloader) on_start(mut request Request, path string) !

  // close_idle closes every idle pooled connection held by this Transport,
  // unconditionally — including a pooled h2 connection that is currently
  // serving requests, mirroring how it already treats h1: this is the pool-wide
  // flush used before fork()-style process handoffs and, in tests, to unblock a
  // server thread reading a kept-alive connection at teardown (neither can wait
  // out idle_timeout). In-flight requests are unaffected: shutdown_when_idle()+
  // release() only stop new admissions and drop the pool's own reference;
  // drop_ref defers the actual teardown until any remaining in-flight streams
  // finish (the same refcount mechanism H2MuxConn already relies on
  // internally).
  pub fn (s Transport) close_idle()
  // Return the error message for display or logging. Use the error type for programmatic handling.
  pub fn (s UnexpectedExtraAttributeError) msg() string

  // protos returns the version major and minor numbers
  pub fn (s Version) protos() (int, int)
  // Return a printable representation of the value, as used by string interpolation.
  pub fn (s Version) str() string

  // canonical_header_key returns the canonical form of the header name `key`,
  // in the spelling that `Header.render(canonicalize: true)` writes. The name
  // can be in any case. It never fails: like Go's `http.CanonicalHeaderKey`, it
  // returns a `key` that is not a valid header name unchanged. That is an empty
  // name, or one with a byte that is not an RFC 9110 token character, such as a
  // space, `=`, a control character or a non-ASCII byte.
  // Such a name is still rejected by `Header.add_custom` and `Header.set_custom`.
  // Example: assert http.canonical_header_key('accept-ENCODING') == 'Accept-Encoding'
  // Example: assert http.canonical_header_key('x custom') == 'x custom'
  pub fn canonical_header_key(key string) string

  // close_idle_connections closes every idle pooled connection held by the
  // default Transport. Useful before fork()-style process handoffs, or in tests.
  pub fn close_idle_connections()

  // default_reverse_proxy_error_handler returns a 502 Bad Gateway response when upstream fails.
  pub fn default_reverse_proxy_error_handler(mut req Request, err IError) Response

  // default_transport returns the process-global Transport that fetch() and
  // Request.do() route through.
  pub fn default_transport() &Transport

  // delete sends an HTTP DELETE request to the given `url`.
  pub fn delete(url string) !Response

  // detect_content_type sniffs the MIME type of the first bytes of a body, so
  // callers can serve files whose extension is unknown instead of failing.
  // The algorithm follows Go's net/http sniffing: exact binary magic first,
  // then text signatures for text-looking input, `text/plain; charset=utf-8`
  // for other text, and `application/octet-stream` as the last resort. (The
  // motivation comes from v-mime style content detection.)
  // Detection examines at most 512 bytes, plus up to three available continuation
  // bytes when a UTF-8 sequence crosses that boundary.
  //
  // Only use the result when no better type is known: a sniffed `text/html`
  // served from your own origin executes scripts, so never relabel an
  // explicitly configured type with this.
  pub fn detect_content_type(data []u8) string

  // dial_tcp_via_proxy connects to `host` through the proxy specified by `proxy_url`.
  // `host` should be in `host:port` form.
  pub fn dial_tcp_via_proxy(proxy_url string, host string) !&net.TcpConn

  // download_file retrieves a document from the URL `url`,
  // and saves it in the output file path `out_file_path`.
  pub fn download_file(url string, out_file_path string) !
  // Download file with cookies using the `net.http` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn download_file_with_cookies(url string, out_file_path string, cookies map[string]string) !

  // download_file_with_progress will save the URL `url` to the filepath `path` .
  // Unlike download_file/2, it *does not* load the whole content in memory, but
  // instead streams it chunk by chunk to the target `path`, as the chunks are received
  // from the network. This makes it suitable for downloading big files, *without* increasing
  // the memory consumption of your application.
  //
  // By default, it will also show a progress line, while the download happens.
  // If you do not want a status line, you can call it like this:
  // `http.download_file_with_progress(url, path, downloader: http.SilentStreamingDownloader{})`,
  // or you can implement your own http.Downloader and pass that instead.
  //
  // Note: the returned response by this function, will have a truncated .body, after the first
  // few KBs, because it does not accumulate all its data in memory, instead relying on the
  // downloaders to save the received data chunk by chunk. You can parametrise this by
  // using `stop_copying_limit:`, which limits body bytes while preserving all response headers.
  // The default is 65536 bytes; nonpositive limits keep the whole body.
  pub fn download_file_with_progress(url string, path string, params DownloaderParams) !Response

  // dump_request returns an HTTP/1-style diagnostic representation of `req`.
  // It uses the stored method, URL (or '/' when empty), version and headers;
  // it does not apply transport defaults or rewrite the URL. When `body` is true,
  // the stored body is included without changing its bytes. `req` is not modified.
  pub fn dump_request(req Request, body bool) string

  // dump_response returns the same diagnostic representation as `resp.bytestr()`.
  // When `body` is false, only the body is omitted; the status line and headers,
  // including Content-Length, are unchanged. `resp` is not modified.
  pub fn dump_response(resp Response, body bool) string

  // error_response returns an HTTP/1.1 plain-text response with the given status
  // code and message. The message is preserved verbatim, including any newlines.
  pub fn error_response(msg string, code int) Response
  // fetch sends an HTTP request to the `url` with the given method and configuration.
  // When `config.url` uses a scheme registered via `register_scheme` (e.g.
  // `s3://`), the call is delegated to that handler instead of the native
  // HTTP path.
  pub fn fetch(config FetchConfig) !Response

  // get sends a GET HTTP request to the given `url`.
  pub fn get(url string) !Response

  // get_text sends an HTTP GET request to the given `url` and returns the text content of the response.
  pub fn get_text(url string) string

  // h2_parse_frame decodes a frame from an already-parsed header and its payload.
  pub fn h2_parse_frame(header H2FrameHeader, payload []u8) !H2Frame

  // h2_parse_frame_header parses the 9-byte frame header at the start of `buf`.
  pub fn h2_parse_frame_header(buf []u8) !H2FrameHeader

  // h2_read_frame parses one frame (header + payload) from the start of `buf`,
  // returning the frame and the number of bytes consumed. The caller is
  // responsible for enforcing the negotiated SETTINGS_MAX_FRAME_SIZE.
  pub fn h2_read_frame(buf []u8) !(H2Frame, int)

  // head sends an HTTP HEAD request to the given `url`.
  pub fn head(url string) !Response
  // Test whether the receiver is cookie domain name for `http`.
  pub fn is_cookie_domain_name(_s string) bool

  // method_from_str returns the corresponding Method enum field
  // given a string `m`, e.g. `'GET'` would return Method.get.
  //
  // Currently, the default value is Method.get for unsupported string value.
  pub fn method_from_str(m string) Method

  // new_cookie_jar returns an empty cookie jar.
  pub fn new_cookie_jar() CookieJar

  // new_custom_header_from_map creates a Header from string key value pairs
  // It returns a `HeaderValueError` for a value that contains CR, LF or NUL.
  pub fn new_custom_header_from_map(kvs map[string]string) !Header

  // new_h2_conn creates a client connection over `transport`. The HTTP/2
  // connection preface is sent lazily on the first request.
  pub fn new_h2_conn(transport H2Transport) &H2Conn

  // new_h2_mux_conn creates a multiplexed connection over `transport` and starts
  // its background reader. The connection preface is sent lazily with the first
  // request. `close_transport` is REQUIRED (non-nil): it is called once at final
  // teardown and MUST close/interrupt the transport so the blocked reader exits.
  // A nil closer is a programming error and panics here, because the reader can
  // only be unblocked by closing the transport (see the field comment).
  //
  // CONCURRENCY REQUIREMENT: the background reader calls `transport.read()` while
  // request threads call `transport.write()`, so `transport` MUST be safe for a
  // read and a write to run simultaneously on separate threads. A raw TCP socket
  // is (it is full-duplex); a TLS connection is NOT — one OpenSSL/mbedTLS `SSL`
  // object must not be read and written at the same time. Wiring this to a TLS
  // backend therefore requires a concurrent-safe transport adapter (a serialized
  // or non-blocking I/O loop); a single blocking I/O mutex is insufficient because
  // it would deadlock the blocked reader. That adapter is provided when the pooled
  // transport is wired up (see the HTTP connection-pooling Phase 3 work); until
  // then this type is exercised only over a full-duplex in-memory pipe in tests.
  pub fn new_h2_mux_conn(transport H2Transport, close_transport fn ()) &H2MuxConn

  // new_h3_mux_conn wraps an already-dialed `transport`/`h3` pair
  // (h3_udp_dial.v) and starts the background driver thread that owns them
  // from this point on. The caller must not use `transport`/`h3` directly
  // afterwards. `on_retired` is called once by fail_conn if this connection
  // ever tears itself down on its own initiative -- see the field's own doc
  // comment; pass `unsafe { nil }` to opt out (safe for e.g. tests that only
  // exercise driver_loop directly, never through Transport's pool).
  pub fn new_h3_mux_conn(transport H3UdpTransport, h3 &quic.H3Conn, on_retired fn ()) &H3MuxConn

  // new_header creates a new Header object.
  // Only the first `max_headers` entries of `kvs` are stored.
  // CR, LF and NUL in a value are replaced by a space, see `add`.
  pub fn new_header(kvs ...HeaderConfig) Header

  // new_header_from_map creates a Header from key value pairs
  // CR, LF and NUL in a value are replaced by a space, see `add`.
  pub fn new_header_from_map(kvs map[CommonHeader]string) Header

  // new_http_proxy creates a new HttpProxy instance, from the given http proxy url in `raw_url`
  pub fn new_http_proxy(raw_url string) !&HttpProxy

  // new_request creates a new Request given the request `method`, `url_`, and
  // `data`.
  pub fn new_request(method Method, url_ string, data string) Request

  // new_response creates a Response object from the configuration. This
  // function will add a Content-Length header if body is not empty.
  pub fn new_response(conf ResponseConfig) Response

  // new_reverse_proxy returns a new ReverseProxy configured with `config`.
  pub fn new_reverse_proxy(config ReverseProxyConfig) !&ReverseProxy

  // new_single_host_reverse_proxy returns a new ReverseProxy that routes
  // requests to the specified upstream `target_url`.
  pub fn new_single_host_reverse_proxy(target_url string) !&ReverseProxy

  // new_transport creates an empty Transport with default limits.
  pub fn new_transport() &Transport

  // not_found returns an HTTP/1.1 404 response with a plain-text error body.
  pub fn not_found() Response

  // parse_form decodes URL-encoded key=value&key=value forms without detecting JSON bodies.
  //
  // FIXME: Some servers can require the
  // parameter in a specific order.
  //
  // a possible solution is to use the a list of QueryValue
  pub fn parse_form(body string) map[string]string

  // parse_multipart_form parses an http request body, given a boundary string.
  // For more details about multipart forms, see:
  // - https://datatracker.ietf.org/doc/html/rfc2183
  // - https://datatracker.ietf.org/doc/html/rfc2388
  // - https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Content-Disposition
  pub fn parse_multipart_form(body string, boundary string) (map[string]string, map[string][]FileData)

  // parse_request parses a raw HTTP request into a Request object.
  // See also: `parse_request_head`, which parses only the headers.
  pub fn parse_request(mut reader io.BufferedReader) !Request

  // parse_request_head parses *only* the header of a raw HTTP request into a Request object
  pub fn parse_request_head(mut reader io.BufferedReader) !Request

  // parse_request_head parses *only* the header of a raw HTTP request into a Request object
  pub fn parse_request_head_str(s string) !Request

  // parse_request_head_with_timeout parses an HTTP/1 request head with a total
  // deadline. A nonpositive timeout disables the deadline.
  pub fn parse_request_head_with_timeout(mut reader io.BufferedReader, mut conn RequestReadDeadlineSetter, read_header_timeout time.Duration) !Request

  // parse_request_str parses a raw HTTP request string into a Request object.
  pub fn parse_request_str(s string) !Request

  // parse_request_with_body_limit parses a request with an explicit Content-Length body limit.
  // A limit of 0 allows any body size; a negative limit returns an error.
  pub fn parse_request_with_body_limit(mut reader io.BufferedReader, max_body_size int) !Request

  // parse_response parses an HTTP response and decodes its transfer and content encodings.
  pub fn parse_response(resp string) !Response

  // patch sends string `data` as an HTTP PATCH request to the given `url`.
  pub fn patch(url string, data string) !Response

  // post sends the string `data` as an HTTP POST request to the given `url`.
  pub fn post(url string, data string) !Response

  // post_form sends the map `data` as X-WWW-FORM-URLENCODED data to an HTTP POST request
  // to the given `url`.
  pub fn post_form(url string, data map[string]string) !Response
  // Post form with cookies using the `net.http` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn post_form_with_cookies(url string, data map[string]string, cookies map[string]string) !Response

  // post_json sends the JSON `data` as an HTTP POST request to the given `url`.
  pub fn post_json(url string, data string) !Response

  // post_multipart_form sends multipart form data `conf` as an HTTP POST
  // request to the given `url`.
  pub fn post_multipart_form(url string, conf PostMultipartFormConfig) !Response

  // prepare prepares a new request for fetching, but does not call its .do() method.
  // It is useful, if you want to reuse request objects, for several requests in a row,
  // modifying the request each time, then calling .do() to get the new response.
  pub fn prepare(config FetchConfig) !Request

  // put sends string `data` as an HTTP PUT request to the given `url`.
  pub fn put(url string, data string) !Response

  // Parses all "Cookie" values from the header `h` and
  // returns the successfully parsed Cookies.
  //
  // if `filter` isn't empty, only cookies of that name are returned
  pub fn read_cookies(h Header, filter string) []&Cookie

  // redirect returns an empty HTTP/1.1 response with a Location header and the
  // given status code (typically 301, 302, 303, 307 or 308).
  pub fn redirect(url string, code int) Response

  // register_scheme attaches `handler` as the dispatcher for URLs with the
  // given `scheme` (e.g. `'s3'`). Handlers are looked up by `fetch()` before
  // the native HTTP path runs. Modules typically call this from `init()`.
  pub fn register_scheme(scheme string, handler SchemeHandlerFn)

  // safe_filename extracts a safe bare file name from a multipart `filename`
  // value: only the final path component (after the last `/` or `\`) is kept,
  // and empty, `.`, `..`, or NUL-containing results are rejected. Use it before
  // trusting an uploaded file name for storage, and still validate the result
  // against the directory you write to. Rule ported from Tuntii/viltrum.
  pub fn safe_filename(name string) !string

  // sanitize_cookie_value removes invalid cookie bytes and quotes the sanitized value
  // when it contains a space or comma.
  // https://tools.ietf.org/html/rfc6265#section-4.1.1
  // ```
  // cookie-value      = *cookie-octet / ( DQUOTE *cookie-octet DQUOTE )
  // cookie-octet      = %x21 / %x23-2B / %x2D-3A / %x3C-5B / %x5D-7E
  //           ; US-ASCII characters excluding CTLs,
  //           ; whitespace DQUOTE, comma, semicolon,
  //           ; and backslash
  // ```
  // We loosen this as spaces and commas are common in cookie values
  // but we produce a quoted cookie-value when value contains
  // a comma or space.
  pub fn sanitize_cookie_value(v string) string

  // status_from_int returns the corresponding enum field of Status
  // given the `code` in integer value.
  pub fn status_from_int(code int) Status

  // strip_prefix wraps handler, removing prefix from matching request URL paths.
  // An empty prefix passes requests through unchanged. An empty resulting path
  // becomes "/". The prefix is literal, so use a trailing slash for a directory.
  pub fn strip_prefix(prefix string, handler Handler) StripPrefixHandler

  // unregister_scheme removes a previously-registered scheme handler. Mostly
  // useful in tests that install a temporary handler.
  pub fn unregister_scheme(scheme string)

  // url_encode_form_data converts mapped data to a URL encoded string.
  pub fn url_encode_form_data(data map[string]string) string
  // Version from string using the `net.http` API. Import `net.http` and call `http.version_from_str`.
  pub fn version_from_str(v string) Version

  // Downloader is the interface that you have to implement, if you need to customise
  // how download_file_with_progress works, and what output it produces while a file
  // is downloaded.
  pub interface Downloader

  // H2Transport is the byte transport an H2Conn runs over: typically an
  // ALPN-negotiated `h2` TLS connection, but any reader/writer works (which makes
  // the connection testable without a socket). Its method signatures match
  // net.ssl.SSLConn, so an SSLConn satisfies it directly.
  pub interface H2Transport

  // H3UdpTransport is the minimal shape driver_loop needs from a UDP socket.
  // H3MuxConn depends on this interface, not the concrete net.UdpConn, for
  // the same reason h2_conn.v defines H2Transport: it is the seam a test
  // substitutes an in-memory fake through, so the real threading/dispatch
  // code in this file runs unmodified against deterministic fixture bytes
  // instead of a real socket (h3_mux_conn_test.v). h3_udp_dial.v's
  // H3UdpConnTransport is the one production adapter, wrapping a real,
  // already-connected net.UdpConn.
  pub interface H3UdpTransport
  // Implement this contract for handler operations. Pass to `http.strip_prefix()`.
  pub interface Handler

  // RequestReadDeadlineSetter is implemented by stream connections that can
  // enforce an absolute read deadline.
  pub interface RequestReadDeadlineSetter
  // Represents c in `net.http`. Refer to the type as `C` in declarations that use this module.
  pub struct C {
  }
  // Represents cookie in `net.http`. Pass to `http.CookieJar.set_cookies()` and `http.Request.add_cookie()`.
  pub struct Cookie {
  pub:

    // optional
    domain string

    // optional
    expires time.Time

    // whether cookie is host-only (no Domain attribute)
    host_only bool
    // Flag indicating HTTP only for `Cookie`. Example initializer: `http_only: true`. Used by `str()`.
    http_only bool

    // max_age=0 means no 'Max-Age' attribute specified.
    // max_age<0 means delete cookie now, equivalently 'Max-Age: 0'
    // max_age>0 means Max-Age attribute present and given in seconds
    max_age int
    // Name identifying the `Cookie` entry in `net.http`. Example initializer: `name: 'empty-value'`. Used by `str()` and `add_cookie()`.
    name string

    // optional
    path string
    // Raw of `Cookie`. Pass to `http.CookieJar.set_cookies()` and `http.Request.add_cookie()`.
    raw string

    // for reading cookies only. optional.
    raw_expires string
    // Same site of `Cookie`. Example initializer: `same_site: .same_site_default_mode`. Used by `str()`.
    same_site SameSite
    // Flag indicating secure for `Cookie`. Example initializer: `secure: true`. Used by `str()`.
    secure bool

    // Raw text of unparsed attribute-value pairs
    unparsed []string
    // Value stored in this `Cookie` entry, represented by `string`. Example initializer: `value: 'two'`. Used by `str()` and `add_cookie()`.
    value string
  }

  // CookieJar stores HTTP cookies with domain/path matching, expiry and Secure handling.
  // It does not check a public suffix list.
  pub struct CookieJar {
  }

  // DownloaderParams is similar to FetchConfig, but it also allows you to pass
  // a `downloader: your_downloader_instance` parameter.
  // See also http.SilentStreamingDownloader, and http.TerminalStreamingDownloader .
  pub struct DownloaderParams {
  pub:
    // Set downloader when constructing `DownloaderParams`. Defaults to `&TerminalStreamingDownloader{}`. Used by `download_file_with_progress()`.
    downloader &Downloader
  }

  // FetchConfig holds configuration data for the fetch function.
  pub struct FetchConfig {
  pub:

    // whether to allow redirect
    allow_redirect bool

    // the path to a cert.pem file, containing client certificate(s) for the request
    cert string

    // the path to a key.pem file, containing private keys for the client certificate(s)
    cert_key string
    // Set cookies when constructing `FetchConfig`. Used by `prepare()`.
    cookies map[string]string
    // Set data when constructing `FetchConfig`. Used by `prepare()`.
    data string

    // opt out of the shared connection pool: open a fresh connection for this request, send `Connection: close`, and close the connection after the response (the pre-pooling behavior)
    disable_connection_reuse bool

    // opt in to HTTP/2 for HTTPS: advertise ALPN `h2, http/1.1` and use HTTP/2 if selected. HTTP/1.1 is the default. Ignored for plain http://. Progress callbacks and receive limits work on HTTP/2; on_progress fires per DATA frame payload.
    enable_http2 bool

    // when true and the URL is https, use HTTP/3 (QUIC over UDP) for this request instead of the TCP-based HTTP/1.1/2 path. Requires building with `-d http3`; without it, the request fails fast rather than including the QUIC/TLS/QPACK stack in ordinary net.http builds. Opt-in only (default false) and, unlike enable_http2, never automatically probed: UDP has no fast-fail signal the way a closed TCP port does, so there is no automatic fallback to HTTP/1.1/2 if the h3 attempt fails or times out -- that decision is the caller's. Ignored for plain http://. req.cert/req.cert_key (mutual TLS) are not supported by this v1 HTTP/3 client; setting either alongside enable_http3 fails the request immediately rather than silently ignoring them. req.validate is also not honorable yet: net.quic's TLS 1.3 stack has no skip-verification mode at all (v1 limitation), so certificate validation is always enforced regardless of this flag. **req.verify is effectively REQUIRED for HTTP/3 today**: net.quic's TLS 1.3 stack has no OS/default trust-store fallback (unlike the h1/h2 ssl.SSLConn path), so leaving req.verify unset means every h3 request fails certificate verification against every real server.
    enable_http3 bool
    // Set header when constructing `FetchConfig`. Used by `prepare()`.
    header Header

    // if true, verify, cert, and cert_key are read from memory, not from a file
    in_memory_verification bool

    // maximum number of retries required when an underlying socket error occurs
    max_retries int

    // Cumulative decoded-byte limit across Content-Encoding layers.
    // Nonpositive values disable cumulative accounting; per-stage array ceilings still apply.
    max_total_decompressed_bytes i64
    // HTTP method identifying the requested operation for `FetchConfig`. Defaults to `.get`. Used by `prepare()`.
    method Method
    // Set on finish when constructing `FetchConfig`. Defaults to `unsafe { nil }`. Used by `prepare()`.
    on_finish RequestFinishFn
    // Set on progress when constructing `FetchConfig`. Defaults to `unsafe { nil }`. Used by `prepare()`.
    on_progress RequestProgressFn
    // Set on progress body when constructing `FetchConfig`. Defaults to `unsafe { nil }`. Used by `prepare()`.
    on_progress_body RequestProgressBodyFn

    // callbacks to allow custom reporting code to run, while the request is running, and to implement streaming
    on_redirect RequestRedirectFn
    // Set params when constructing `FetchConfig`. Look up individual entries by key or iterate over key-value pairs.
    params map[string]string
    // Set proxy when constructing `FetchConfig`. Defaults to `unsafe { nil }`. Used by `prepare()`.
    proxy &HttpProxy

    // timeout for reading the response; applies to plain http and to direct https requests
    read_timeout i64

    // positive limits cap body bytes copied to the response. Progress callbacks continue until the full response is read
    stop_copying_limit i64

    // after this many bytes are received, break out of the loop that reads the response, effectively stopping the request early. No more on_progress callbacks will be fired. The on_finish callback will fire.
    stop_receiving_limit i64
    // Set URL when constructing `FetchConfig`. Used by `prepare()` and `fetch()`.
    url string
    // Identifies the HTTP client in the `User-Agent` header. Set it when the remote service expects an application identifier. Defaults to `'v.http'`. Used by `prepare()`.
    user_agent string
    // Set user pointer when constructing `FetchConfig`. Defaults to `unsafe { nil }`. Used by `prepare()`.
    user_ptr voidptr

    // abort on an invalid certificate; false skips it, except HTTP/3 which always verifies
    validate bool
    // Controls verbose for `FetchConfig`. Used by `prepare()`.
    verbose bool

    // the path to a rootca.pem file, containing trusted CA certificate(s)
    verify string

    // timeout for writing the request; applies to plain http (write timeouts are not enforced on the SSL write path yet)
    write_timeout i64
  }
  // Represents file data in `net.http`. Returned by `http.parse_multipart_form()`.
  pub struct FileData {
  pub:
    // Media type describing the data and optional encoding parameters, for example `text/plain`. Returned by `http.parse_multipart_form()`.
    content_type string
    // Data of `FileData`. Example initializer: `data: 'baz'`.
    data string
    // Filename supplied for this entry. When writing a received file, choose a trusted destination directory independently. Returned by `http.parse_multipart_form()`.
    filename string
  }

  // H2ClientRequest describes a single HTTP/2 request. Header names in `headers`
  // must be lowercase (RFC 7540 Section 8.1.2); the pseudo-headers are filled in
  // from the other fields.
  pub struct H2ClientRequest {
  pub:
    // Host and optional port identifying the target authority for `H2ClientRequest`. Example initializer: `authority: 't'`. Used by `do()`.
    authority string
    // Message content carried separately from the headers for `H2ClientRequest`. Used by `do()`.
    body []u8
    // Protocol metadata accompanying the message for `H2ClientRequest`. Used by `do()`.
    headers []H2HeaderField
    // HTTP method identifying the requested operation for `H2ClientRequest`. Defaults to `'GET'`. Used by `do()`.
    method string

    // Optional response chunk callback, called after each DATA frame's payload
    // is received. The arguments are the chunk bytes (not yet copied into the
    // response body), the cumulative body bytes received so far (including this
    // chunk), the body length from Content-Length (0 when not present), and the
    // response status code.
    on_data H2DataFn
    // Path component of the target resource for `H2ClientRequest`. Used by `do()`.
    path string

    // read_timeout, when > 0, bounds how long H2MuxConn.do() may wait for this
    // request's response before failing it. Ignored by the one-shot H2Conn:
    // its blocking transport read is already bounded by the underlying
    // connection's own read_timeout, and any timeout there fails the whole
    // (single-stream) connection directly. H2MuxConn's background reader, by
    // contrast, treats every transport read timeout as a benign wake-up (it
    // must survive one to keep servicing other streams), so nothing bounds an
    // individual request's wait unless this field does.
    read_timeout time.Duration
    // URI scheme used to interpret the address for `H2ClientRequest`. Defaults to `'https'`. Used by `do()`.
    scheme string

    // stop_copying_limit, when >= 0, caps the cumulative body bytes copied into
    // the response body; further DATA chunks are dropped but the callback keeps
    // firing and the stream is drained to completion.
    stop_copying_limit i64

    // stop_receiving_limit, when >= 0, causes the response read loop to break
    // once that many body bytes have been received. The callback fires for the
    // final chunk; no further callbacks fire after that.
    stop_receiving_limit i64
  }

  // H2ClientResponse is the result of an HTTP/2 request.
  pub struct H2ClientResponse {
  pub:
    // Message content carried separately from the headers for `H2ClientResponse`. Iterate over `obj.body` or inspect `obj.body.len` before indexing.
    body []u8

    // True when a request limit ended the response before its encoded body was complete.
    body_truncated bool
    // Protocol metadata accompanying the message for `H2ClientResponse`. Iterate over `obj.headers` or inspect `obj.headers.len` before indexing.
    headers []H2HeaderField
    // Result status reported by the peer for `H2ClientResponse`. Returned by `http.H2Conn.do()` and `http.H2MuxConn.do()`.
    status int
  }

  // H2Conn is a client-side HTTP/2 connection.
  pub struct H2Conn {
  }
  // Represents h2 continuation frame in `net.http`. Inspect `end_headers`, `fragment` and `stream_id` on an instance.
  pub struct H2ContinuationFrame {
  pub:
    // Flag indicating end headers for `H2ContinuationFrame`.
    end_headers bool
    // Fragment carried in the HTTP `H2ContinuationFrame` wire format. Iterate over `obj.fragment` or inspect `obj.fragment.len` before indexing.
    fragment []u8
    // Identifier used to associate a frame with its stream for `H2ContinuationFrame`.
    stream_id u32
  }
  // Represents h2 data frame in `net.http`. Inspect `data`, `end_stream` and `flow_size` on an instance.
  pub struct H2DataFrame {
  pub:

    // payload with any padding stripped
    data []u8
    // Flag indicating end stream for `H2DataFrame`.
    end_stream bool

    // flow_size is the full received payload length (pad-length byte + data +
    // padding) that counts toward flow control (RFC 7540 6.9.1). For outgoing
    // frames it is left 0 and unused; the parser sets it for received frames.
    flow_size int
    // Identifier used to associate a frame with its stream for `H2DataFrame`.
    stream_id u32
  }

  // H2FrameHeader is the 9-byte header that precedes every HTTP/2 frame.
  pub struct H2FrameHeader {
  pub:
    // Flags carried in the HTTP `H2FrameHeader` wire format. Used by `h2_parse_frame()`.
    flags u8

    // 24-bit payload length
    length u32

    // 31-bit; the reserved bit is ignored on read
    stream_id u32
    // Typ carried in the HTTP `H2FrameHeader` wire format. Used by `h2_parse_frame()`.
    typ u8
  }
  // Represents h2 goaway frame in `net.http`. Inspect `debug_data`, `error_code` and `last_stream_id` on an instance.
  pub struct H2GoawayFrame {
  pub:
    // Debug data carried in the HTTP `H2GoawayFrame` wire format. Iterate over `obj.debug_data` or inspect `obj.debug_data.len` before indexing.
    debug_data []u8
    // Protocol-specific failure identifier for `H2GoawayFrame`.
    error_code u32
    // Last stream ID carried in the HTTP `H2GoawayFrame` wire format.
    last_stream_id u32
  }

  // H2HeaderField is a single HTTP/2 header field (a name/value pair).
  // Field names are expected to be lowercase, as required by RFC 7540.
  pub struct H2HeaderField {
  pub:
    // Name identifying the `H2HeaderField` entry in `net.http`. Pass to `http.H2HpackEncoder.encode()`.
    name string
    // Value carried in the HTTP `H2HeaderField` wire format. Pass to `http.H2HpackEncoder.encode()`.
    value string
  }
  // Represents h2 headers frame in `net.http`. Inspect `end_headers`, `end_stream` and `exclusive` on an instance.
  pub struct H2HeadersFrame {
  pub:
    // Flag indicating end headers for `H2HeadersFrame`. Example initializer: `end_headers: true`.
    end_headers bool
    // Flag indicating end stream for `H2HeadersFrame`. Example initializer: `end_stream: false`.
    end_stream bool
    // Flag indicating exclusive for `H2HeadersFrame`.
    exclusive bool

    // HPACK header block fragment
    fragment []u8

    // Priority information, present only when the PRIORITY flag is set.
    has_priority bool
    // Stream dep carried in the HTTP `H2HeadersFrame` wire format.
    stream_dep u32
    // Identifier used to associate a frame with its stream for `H2HeadersFrame`. Example initializer: `stream_id: 1`.
    stream_id u32
    // Weight carried in the HTTP `H2HeadersFrame` wire format.
    weight u8
  }

  // H2HpackDecoder decodes HPACK header blocks into header field lists,
  // maintaining the dynamic table across calls on the same connection.
  pub struct H2HpackDecoder {
  pub:
    // Dyn table of `H2HpackDecoder`. Used by `decode()` and `set_max_dynamic_size()`.
    dyn_table H2DynTable

    // upper bound we advertised to the peer
    max_dynamic_size int
  }

  // H2HpackEncoder encodes header field lists into HPACK header blocks.
  // This encoder never adds entries to the dynamic table: it uses indexed
  // representations for static-table hits and literal-without-indexing (or
  // never-indexed, for sensitive headers) otherwise. That keeps encoder and
  // decoder state trivially in sync while remaining fully interoperable.
  pub struct H2HpackEncoder {
  pub:
    // Dyn table of `H2HpackEncoder`. H2HpackEncoder encodes header field lists into HPACK header blocks.
    dyn_table H2DynTable

    // -1 = no pending update; ≥0 = emit size update on next encode
    pending_max_table_size int
  }

  // H2MuxConn is a multiplexed client-side HTTP/2 connection, safe for
  // concurrent requests from multiple threads.
  pub struct H2MuxConn {
  }
  // Represents h2 ping frame in `net.http`. Inspect `ack` and `data` on an instance.
  pub struct H2PingFrame {
  pub:
    // Flag indicating ack for `H2PingFrame`.
    ack bool

    // 8 opaque bytes
    data []u8
  }
  // Represents h2 priority frame in `net.http`. Inspect `exclusive`, `stream_dep` and `stream_id` on an instance.
  pub struct H2PriorityFrame {
  pub:
    // Flag indicating exclusive for `H2PriorityFrame`.
    exclusive bool
    // Stream dep carried in the HTTP `H2PriorityFrame` wire format.
    stream_dep u32
    // Identifier used to associate a frame with its stream for `H2PriorityFrame`.
    stream_id u32
    // Weight carried in the HTTP `H2PriorityFrame` wire format.
    weight u8
  }
  // Represents h2 push promise frame in `net.http`. Inspect `end_headers`, `fragment` and `promised_stream_id` on an instance.
  pub struct H2PushPromiseFrame {
  pub:
    // Flag indicating end headers for `H2PushPromiseFrame`.
    end_headers bool
    // Fragment carried in the HTTP `H2PushPromiseFrame` wire format. Iterate over `obj.fragment` or inspect `obj.fragment.len` before indexing.
    fragment []u8
    // Promised stream ID carried in the HTTP `H2PushPromiseFrame` wire format.
    promised_stream_id u32
    // Identifier used to associate a frame with its stream for `H2PushPromiseFrame`.
    stream_id u32
  }
  // Represents h2 rst stream frame in `net.http`. Inspect `error_code` and `stream_id` on an instance.
  pub struct H2RstStreamFrame {
  pub:
    // Protocol-specific failure identifier for `H2RstStreamFrame`.
    error_code u32
    // Identifier used to associate a frame with its stream for `H2RstStreamFrame`.
    stream_id u32
  }
  // Represents h2 setting in `net.http`. Inspect `id` and `value` on an instance.
  pub struct H2Setting {
  pub:
    // ID stored as `u16` on `H2Setting`.
    id u16
    // Value stored in this `H2Setting` entry, represented by `u32`. Example initializer: `value: 2`.
    value u32
  }
  // Represents h2 settings frame in `net.http`. Inspect `ack` and `settings` on an instance.
  pub struct H2SettingsFrame {
  pub:
    // Flag indicating ack for `H2SettingsFrame`. Example initializer: `ack: true`.
    ack bool
    // Settings carried in the HTTP `H2SettingsFrame` wire format. Iterate over `obj.settings` or inspect `obj.settings.len` before indexing.
    settings []H2Setting
  }

  // H2UnknownFrame preserves a frame of an unrecognised type, which receivers
  // must ignore (RFC 7540 Section 4.1) but may want to inspect or forward.
  pub struct H2UnknownFrame {
  pub:
    // Header carried in the HTTP `H2UnknownFrame` wire format. H2UnknownFrame preserves a frame of an unrecognised type, which receivers must ignore (RFC 7540 Section 4.1) but may want to inspect or forward.
    header H2FrameHeader
    // Data carried after the protocol header for `H2UnknownFrame`. Iterate over `obj.payload` or inspect `obj.payload.len` before indexing.
    payload []u8
  }
  // Represents h2 window update frame in `net.http`. Inspect `stream_id` and `window_size_increment` on an instance.
  pub struct H2WindowUpdateFrame {
  pub:
    // Identifier used to associate a frame with its stream for `H2WindowUpdateFrame`.
    stream_id u32
    // Window size increment carried in the HTTP `H2WindowUpdateFrame` wire format.
    window_size_increment u32
  }

  // H3ClientRequest is one HTTP/3 request at the wire level: pseudo-headers
  // are not modeled separately from ordinary fields (matching QPACK's own
  // QpackFieldLine, which has no pseudo-header concept) -- start_request
  // synthesizes :method/:scheme/:authority/:path itself and prepends them.
  // net.http's own Request/Response conversion (h3_client.v, Phase 12d)
  // builds one of these; this type is defined here, in the file that first
  // needs a concrete shape to compile against, the same way H2ClientRequest
  // is defined in h2_conn.v rather than in h2_client.v (which only converts
  // to/from it).
  pub struct H3ClientRequest {
  pub:
    // Host and optional port identifying the target authority for `H3ClientRequest`. Pass to `http.H3MuxConn.do()`.
    authority string
    // Message content carried separately from the headers for `H3ClientRequest`. Iterate over `obj.body` or inspect `obj.body.len` before indexing.
    body []u8
    // Protocol metadata accompanying the message for `H3ClientRequest`. Iterate over `obj.headers` or inspect `obj.headers.len` before indexing.
    headers []quic.QpackFieldLine
    // HTTP method identifying the requested operation for `H3ClientRequest`. Defaults to `'GET'`.
    method string
    // Path component of the target resource for `H3ClientRequest`. Pass to `http.H3MuxConn.do()`.
    path string
    // URI scheme used to interpret the address for `H3ClientRequest`. Defaults to `'https'`.
    scheme string
  }

  // H3ClientResponse is one HTTP/3 response at the wire level. `headers`
  // excludes the `:status` pseudo-header, which is parsed out into `status`
  // (mirrors H2ClientResponse's identical split).
  pub struct H3ClientResponse {
  pub:
    // Message content carried separately from the headers for `H3ClientResponse`. Iterate over `obj.body` or inspect `obj.body.len` before indexing.
    body []u8
    // Protocol metadata accompanying the message for `H3ClientResponse`. Iterate over `obj.headers` or inspect `obj.headers.len` before indexing.
    headers []quic.QpackFieldLine
    // Result status reported by the peer for `H3ClientResponse`. Returned by `http.H3MuxConn.do()`.
    status int
  }

  // H3MuxConn mirrors the real H3MuxConn's shape only as far as transport.v
  // touches it: Transport.h3_conns holds &H3MuxConn, and close_idle/checkin/
  // evict_oldest_idle_locked read these fields and call these methods. The map
  // stays empty without `-d http3` (h3_round_trip errors before anything is
  // pooled), so none of this runs -- it exists purely so transport.v type-checks.
  pub struct H3MuxConn {
  }

  // Header represents the key-value pairs in an HTTP header.
  // It holds at most `max_headers` fields. A field that does not fit is never
  // stored: the writers that return a Result (`add_custom`, `set_custom`,
  // `add_custom_map`, `new_custom_header_from_map`) fail with a
  // `HeaderLimitError`, the others (`add`, `set`, `add_map`, `new_header`,
  // `new_header_from_map`, `join`) drop it.
  // A field value can not hold CR, LF or NUL (RFC 9110 section 5.5): the writers
  // that return a Result fail with a `HeaderValueError`, the others store a
  // space in place of each such byte.
  pub struct Header {
  pub:

    // data map[string][]string
    data [max_headers]HeaderKV
  }
  // Options for header in `net.http`. Pass to `http.new_header()`.
  pub struct HeaderConfig {
  pub:
    // Set key when constructing `HeaderConfig`. Pass to `http.new_header()`.
    key CommonHeader
    // Set value when constructing `HeaderConfig`. Pass to `http.new_header()`.
    value string
  }

  // HeaderLimitError is the error for a field that does not fit in a `Header`,
  // which holds at most `max_headers` fields. The request and response parsers
  // return it for a message that has more header fields than that.
  pub struct HeaderLimitError {
  }
  // Options for header query in `net.http`. Pass to `http.Header.contains_custom()` and `http.Header.custom_values()`.
  pub struct HeaderQueryConfig {
  pub:
    // Controls exact for `HeaderQueryConfig`. Used by `contains_custom()` and `get_custom()`.
    exact bool
  }
  // Options for header render in `net.http`. Pass to `http.Header.render()` and `http.Header.render_into_sb()`.
  pub struct HeaderRenderConfig {
  pub:

    // canonicalize writes each field name in its canonical spelling instead of
    // the stored one. A name that has a `CommonHeader` is spelled like its
    // `CommonHeader.str()`: `etag` -> `ETag`, `www-authenticate` -> `WWW-Authenticate`.
    // Any other name gets its first letter and each letter after a `-` in upper
    // case and the rest in lower case: `x-request-id` -> `X-Request-Id`.
    // It has no effect with `version: .v2_0`, which writes lower case names.
    canonicalize bool
    // Controls coerce for `HeaderRenderConfig`. Used by `render_into_sb()`.
    coerce bool
    // Protocol version governing the wire representation for `HeaderRenderConfig`. Used by `render_into_sb()`.
    version Version
  }

  // HeaderValueError is the error for a field value that contains CR, LF or NUL.
  // RFC 9110 section 5.5 forbids these bytes in a field value: written as they
  // are, they would end the field line. The request and response parsers return
  // it for a received field whose value has a bare CR or a NUL.
  pub struct HeaderValueError {
  pub:

    // the name of the field
    header string

    // the first forbidden byte of its value
    invalid_char u8
  }
  // Represents multiple path attributes error in `net.http`. Available operations include `msg`.
  pub struct MultiplePathAttributesError {
  }
  // Options for post multipart form in `net.http`. Pass to `http.post_multipart_form()`.
  pub struct PostMultipartFormConfig {
  pub:
    // Set files when constructing `PostMultipartFormConfig`. Used by `post_multipart_form()`.
    files map[string][]FileData
    // Set form when constructing `PostMultipartFormConfig`. Used by `post_multipart_form()`.
    form map[string]string
    // Set header when constructing `PostMultipartFormConfig`. Used by `post_multipart_form()`.
    header Header
  }

  // Request holds information about an HTTP request (either received by
  // a server or to be sent by a client)
  pub struct Request {
  pub:

    // whether to allow redirect
    allow_redirect bool
    // Cert of `Request`. Example initializer: `cert: 'a'`.
    cert string
    // Cert key of `Request`. Example initializer: `cert_key: 'c'`.
    cert_key string
    // Request payload before transfer encoding. Set the content type to match its representation.
    data string

    // opt out of the shared connection pool: open a fresh connection for this request, send `Connection: close`, and close the connection after the response (the pre-pooling behavior)
    disable_connection_reuse bool

    // opt in to HTTP/2 for HTTPS: advertise ALPN `h2, http/1.1` and use HTTP/2 if selected. HTTP/1.1 is the default. Ignored for plain http://. Progress callbacks and receive limits work on HTTP/2; on_progress fires per DATA frame payload.
    enable_http2 bool

    // when true and the URL is https, use HTTP/3 (QUIC over UDP) for this request instead of the TCP-based HTTP/1.1/2 path. **Requires building with `-d http3`**: the QUIC/TLS/QPACK stack is compiled only on demand so ordinary net.http and veb builds do not pay its compile-time cost -- without the flag, an enable_http3 request fails fast with a "not compiled in" error. Opt-in only (default false) and, unlike enable_http2, never automatically probed: UDP has no fast-fail signal the way a closed TCP port does, so there is no automatic fallback to HTTP/1.1/2 if the h3 attempt fails or times out -- that decision is the caller's. Ignored for plain http://. req.cert/req.cert_key (mutual TLS) are not supported by this v1 HTTP/3 client; setting either alongside enable_http3 fails the request immediately rather than silently ignoring them. req.validate is also not honorable yet: net.quic's client TLS stack has no skip-verification mode at all (v1 limitation, unlike the h1/h2 ssl.SSLConn path), so certificate validation is always enforced regardless of this flag. **req.verify is effectively REQUIRED for HTTP/3 today**: net.quic's TLS 1.3 stack has no OS/default trust-store fallback of any kind (unlike the h1/h2 ssl.SSLConn path, which uses the platform's own trust store when req.verify is empty) -- leaving req.verify unset means every h3 request fails certificate verification against every real server, since there are no trust anchors to validate against at all. on_progress / on_progress_body / stop_copying_limit / stop_receiving_limit are not honored on the HTTP/3 path (see H3ClientRequest's own scope note).
    enable_http3 bool
    // Headers sent with the request. Set the content type here when submitting encoded data.
    header Header
    // Host name or network address for `Request`. Used by `proxy()`.
    host string

    // if true, verify, cert, and cert_key are read from memory, not from a file
    in_memory_verification bool

    // maximum number of retries required when an underlying socket error occurs
    max_retries int

    // cumulative decoded-byte limit; per-stage array ceilings still apply
    max_total_decompressed_bytes i64
    // HTTP verb to send to the server. Use `.post` when submitting a request body to a form endpoint.
    method Method
    // On finish of `Request`. Defaults to `unsafe { nil }`.
    on_finish RequestFinishFn
    // On progress of `Request`. Defaults to `unsafe { nil }`.
    on_progress RequestProgressFn
    // On progress body of `Request`. Defaults to `unsafe { nil }`.
    on_progress_body RequestProgressBodyFn

    // callbacks to allow custom reporting code to run, while the request is running, and to implement streaming
    on_redirect RequestRedirectFn
    // Proxy referenced by `Request`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    proxy &HttpProxy

    // NOT implemented for ssl connections
    // time = -1 for no timeout
    read_timeout i64

    // remote_addr is the network address of the peer that sent this request,
    // in `ip:port` form (`[ipv6]:port` for IPv6) -- the equivalent of Go's
    // http.Request.RemoteAddr. `http.Server` fills it in for every request it
    // hands to a `Handler`, over HTTP/1.1 and HTTP/2, plain and TLS, reading it
    // straight off the accepted socket, so a client cannot forge it.
    //
    // It is empty for a request you build yourself to send with the client, and
    // for one served by `veb`, which has its own server: use `ctx.ip()` there.
    //
    // A scoped IPv6 peer keeps its RFC 4007 zone, as in `[fe80::1%3]:8080`;
    // without it a link-local address neither identifies an interface nor can
    // be dialled back. The zone is the numeric interface index.
    //
    // When the server sits behind a reverse proxy this is the proxy's address.
    // Recovering the original client then means trusting a header the proxy set
    // (X-Forwarded-For, X-Real-Ip), which is only safe if nothing but that proxy
    // can reach the server.
    remote_addr string

    // positive limits cap body bytes copied to the response. Progress callbacks continue until the full response is read
    stop_copying_limit i64

    // after this many bytes are received, break out of the loop that reads the response, effectively stopping the request early. No more on_progress callbacks will be fired. The on_finish callback will fire.
    stop_receiving_limit i64
    // Target URL for the outgoing request. Include the scheme and host for an absolute URL.
    url string
    // Identifies the HTTP client in the `User-Agent` header. Set it when the remote service expects an application identifier. Defaults to `'v.http'`. Used by `do()`.
    user_agent string
    // User pointer of `Request`. Pass to `http.ReverseProxy.handle()` and `http.ReverseProxy.proxy()`.
    user_ptr voidptr

    // abort on an invalid certificate; false skips it, except HTTP/3 which always verifies
    validate bool
    // Flag indicating verbose for `Request`. Pass to `http.ReverseProxy.handle()` and `http.ReverseProxy.proxy()`.
    verbose bool
    // Verify of `Request`. Pass to `http.ReverseProxy.handle()` and `http.ReverseProxy.proxy()`.
    verify string
    // Protocol version governing the wire representation for `Request`. Defaults to `.v1_1`. Used by `dump_request()` and `proxy()`.
    version Version
    // Maximum time to wait for a single I/O operation before treating the connection as stalled. Defaults to `30 * time.second`.
    write_timeout i64
  }

  // RequestBodyLimitError is returned when a declared Content-Length exceeds the configured limit.
  pub struct RequestBodyLimitError {
  }

  // RequestHeaderLimitError is returned when an HTTP/1 request head exceeds its byte limit.
  pub struct RequestHeaderLimitError {
  }

  // Response represents the result of the request
  pub struct Response {
  pub:
    // Response payload. Check the response status and content type before interpreting the data.
    body string
    // Headers received from the server. Inspect the content type before decoding the body.
    header Header
    // HTTP protocol version used to receive the response.
    http_version string
    // Numeric HTTP result code. Values from 200 through 299 indicate a successful response.
    status_code int
    // Status message of `Response`. Response represents the result of the request
    status_msg string

    // trailers are emitted as a trailing HEADERS block by the HTTP/2 server
    // path (net.http.h2_server.v) after the body, e.g. for `grpc-status`.
    // Ignored by the HTTP/1.1 write path — H1 has no wire mechanism for this
    // enabled here (chunked-encoding trailers are a separate, unimplemented
    // feature), so fields set here simply do not appear on an H1 response.
    trailers Header
  }
  // Options for response in `net.http`. Pass to `http.new_response()`.
  pub struct ResponseConfig {
  pub:
    // Message content carried separately from the headers for `ResponseConfig`. Used by `new_response()`.
    body string
    // Set header when constructing `ResponseConfig`. Used by `new_response()`.
    header Header
    // Result status reported by the peer for `ResponseConfig`. Defaults to `.ok`. Used by `new_response()`.
    status Status
    // Protocol version governing the wire representation for `ResponseConfig`. Defaults to `.v1_1`. Used by `new_response()`.
    version Version
  }

  // ResponseContentEncodingLayerLimitError is returned when a response has too many encoding layers.
  pub struct ResponseContentEncodingLayerLimitError {
  pub:
    // Maximum layers tracked by `ResponseContentEncodingLayerLimitError`. Used by `msg()`.
    max_layers int
  }

  // ResponseDecompressionLimitError is returned when decoded output exceeds its configured or
  // representational limit.
  pub struct ResponseDecompressionLimitError {
  pub:

    // max_stage_decompressed_bytes is nonzero when a stage's array representation
    // ceiling, rather than the configured total budget, stopped decoding.
    max_stage_decompressed_bytes i64
    // Maximum total decompressed for `ResponseDecompressionLimitError` in bytes. Used by `msg()`.
    max_total_decompressed_bytes i64
  }

  // ReverseProxy is an HTTP Handler that takes an incoming request and
  // sends it to another server, proxying the response back to the client.
  pub struct ReverseProxy {
  pub:
    // Config of `ReverseProxy`. Used by `handle()` and `proxy()`.
    config ReverseProxyConfig
  }

  // ReverseProxyConfig holds configuration options for ReverseProxy.
  pub struct ReverseProxyConfig {
  pub:

    // director, if non-nil, modifies the outbound request before forwarding.
    director DirectorFn

    // error_handler produces an HTTP response when forwarding fails.
    // Defaults to default_reverse_proxy_error_handler (502 Bad Gateway).
    error_handler ErrorHandlerFn

    // modify_response, if non-nil, inspects or alters the response returned from upstream.
    modify_response ModifyResponseFn

    // preserve_host controls whether the incoming Host header is forwarded unchanged (true),
    // or rewritten to target.host (false, default).
    preserve_host bool

    // target is the upstream base URL to which requests will be proxied.
    target urllib.URL
  }

  // SSEEvent is a single Server-Sent Events message, as defined by the
  // event-stream format (https://html.spec.whatwg.org/multipage/server-sent-events.html).
  // It is the shared SSE encoder for vlib: `veb.sse`, veb live-reload, and `mcp`
  // stream responses all frame events through it, so every SSE producer in vlib
  // emits byte-identical output for the same input.
  pub struct SSEEvent {
  pub:
    // Data of `SSEEvent`. Example initializer: `data: 'ping'`. Used by `encode_into()`.
    data string
    // Event of `SSEEvent`. Example initializer: `event: 'update'`. Used by `encode_into()`.
    event string
    // Identifier used to distinguish this `SSEEvent` from other entries. Used by `encode_into()`.
    id string
    // Retry of `SSEEvent`. Example initializer: `retry: 3000`. Used by `encode_into()`.
    retry int
  }
  // Represents server in `net.http`. Available operations include `close`, `listen_and_serve` and `status`.
  pub struct Server {
  pub:
    // Accept timeout of `Server`. Defaults to `30 * time.second`. Used by `listen_and_serve()`.
    accept_timeout time.Duration
    // Network endpoint address for `Server`. Defaults to `':${default_server_port}'`. Used by `listen_and_serve()`.
    addr string

    // TLS termination: when both `cert` and `cert_key` are set, the server
    // accepts HTTPS connections instead of plain HTTP. With
    // `in_memory_verification = true`, `cert` and `cert_key` are PEM strings;
    // otherwise they are filesystem paths. Currently implemented on the
    // default mbedtls backend; building with `-d use_openssl` reports a clear
    // runtime error from listen_and_serve.
    cert string
    // Cert key of `Server`. Used by `listen_and_serve()`.
    cert_key string

    // opt in to HTTP/2. On the TLS listener, advertises ALPN `h2, http/1.1`; clients that select `h2` are served by the HTTP/2 driver, others keep the existing HTTP/1.1 path. On the plain listener, opts into prior-knowledge cleartext h2c (RFC 9113 §3.4): a connection whose first bytes are the HTTP/2 client preface is served by the HTTP/2 driver, others are parsed as HTTP/1.1 as before. A `Server` only ever runs one listener (see listen_and_serve), so one flag unambiguously covers both.
    enable_http2 bool
    // Handler of `Server`. Defaults to `DebugHandler{}`. Used by `listen_and_serve()`.
    handler Handler
    // Flag indicating in memory verification for `Server`.
    in_memory_verification bool
    // Listener of `Server`. Used by `listen_and_serve()` and `close()`.
    listener net.TcpListener

    // max_http1_request_body_size caps HTTP/1.1 request bodies before allocation; 0 means unlimited.
    max_http1_request_body_size int

    // max requests per keep-alive connection (0 = unlimited)
    max_keep_alive_requests int

    // Blocking cb. If set, ran by the web server on transitions to its .closed state.
    on_closed fn (mut s Server)

    // Blocking cb. If set, ran by the web server on transitions to its .running state.
    on_running fn (mut s Server)

    // Blocking cb. If set, ran by the web server on transitions to its .stopped state.
    on_stopped fn (mut s Server)

    // Defaults to `1024` when omitted from the `Server` initializer.
    pool_channel_slots int

    // read_header_timeout bounds the total time to receive an HTTP/1 request line and headers; 0 disables the deadline.
    read_header_timeout time.Duration
    // Maximum time to wait for a single I/O operation before treating the connection as stalled. Defaults to `30 * time.second`. Used by `listen_and_serve()`.
    read_timeout time.Duration

    // set to false, to remove the default `Listening on ...` message.
    show_startup_message bool

    // fallback handshake budget used when accept_timeout is zero or net.infinite_timeout; ignored on non-TLS servers
    tls_handshake_timeout time.Duration
    // Worker number of of `Server`. Defaults to `runtime.nr_jobs()`. Used by `listen_and_serve()`.
    worker_num int
    // Maximum time to wait for a single I/O operation before treating the connection as stalled. Defaults to `30 * time.second`. Used by `listen_and_serve()`.
    write_timeout time.Duration
  }

  // SilentStreamingDownloader just saves the downloaded file chunks to the given path.
  // It does *no reporting at all*.
  // Note: the folder part of the path should already exist, and has to be writable.
  pub struct SilentStreamingDownloader {
  pub:
    // F of `SilentStreamingDownloader`. Used by `on_start()` and `on_chunk()`.
    f os.File
    // Path component of the target resource for `SilentStreamingDownloader`. Used by `on_start()` and `on_finish()`.
    path string
  }

  // StripPrefixHandler wraps a handler, stripping a literal request path prefix.
  pub struct StripPrefixHandler {
  pub:
    // Handler of `StripPrefixHandler`. Used by `handle()`.
    handler Handler
    // Prefix of `StripPrefixHandler`. Used by `handle()`.
    prefix string
  }

  // TerminalStreamingDownloader is the same as http.SilentStreamingDownloader, but produces a progress line on stdout.
  pub struct TerminalStreamingDownloader {
  }

  // Transport holds the connection pools and reuse policy for HTTP requests. It
  // is safe for concurrent use; fetch()/Request.do() share one process-global
  // instance (see default_transport).
  //
  // Idle connections expire in the background even when their origin is never revisited.
  pub struct Transport {
  pub:

    // idle_timeout is how long an idle connection may sit in the pool before it
    // is closed. Background cleanup runs at intervals of at most one second.
    idle_timeout time.Duration

    // max_idle_conns caps the total idle keep-alive connections kept across all
    // pool keys, bounding file-descriptor use when many distinct origins are
    // fetched. The least-recently-used idle connection is evicted on overflow.
    // 0 disables the global cap.
    max_idle_conns int

    // max_idle_conns_per_host caps the idle keep-alive connections retained per
    // pool key (origin + TLS configuration).
    max_idle_conns_per_host int
  }
  // Represents unexpected extra attribute error in `net.http`. Available operations include `msg`.
  pub struct UnexpectedExtraAttributeError {
  pub:
    // Attributes of `UnexpectedExtraAttributeError`. Used by `msg()`.
    attributes []string
  }

  // WaitTillRunningParams allows for parametrising the calls to s.wait_till_running()
  pub struct WaitTillRunningParams {
  pub:

    // how many times to check for the status, for each single s.wait_till_running() call
    max_retries int

    // how much time to wait between each check for the status, in milliseconds
    retry_period_ms int
  }

  // DirectorFn is a hook invoked to modify the outbound request before sending it to the upstream.
  pub type DirectorFn

  // ErrorHandlerFn produces an HTTP response when communicating with the upstream fails.
  pub type ErrorHandlerFn

  // H2DataFn is called for each DATA frame received on the response stream, with
  // the chunk's bytes, the cumulative body bytes received (including this chunk),
  // the body length from Content-Length if known (else 0), and the response
  // status code.
  pub type H2DataFn

  // H2Frame is any HTTP/2 frame.
  pub type H2Frame

  // ModifyResponseFn is a hook invoked to modify the response received from the upstream before returning it.
  pub type ModifyResponseFn
  // Represents request finish function in `net.http`. Refer to the type as `RequestFinishFn` in declarations that use this module.
  pub type RequestFinishFn
  // Represents request progress body function in `net.http`. Refer to the type as `RequestProgressBodyFn` in declarations that use this module.
  pub type RequestProgressBodyFn
  // Represents request progress function in `net.http`. Refer to the type as `RequestProgressFn` in declarations that use this module.
  pub type RequestProgressFn
  // Represents request redirect function in `net.http`. Refer to the type as `RequestRedirectFn` in declarations that use this module.
  pub type RequestRedirectFn

  // SchemeHandlerFn dispatches a `fetch()` call for a non-HTTP scheme. Used by
  // out-of-tree-friendly modules like `net.s3` to register themselves at init
  // time without forcing `net.http` to know about them statically.
  pub type SchemeHandlerFn
