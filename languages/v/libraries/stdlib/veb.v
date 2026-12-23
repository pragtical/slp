// A simple yet powerful web server with built-in routing, parameter handling, templating, and other features.
module veb
  // Cors safelisted response headers constant used by `veb`. Refer to the named constant so the value follows the selected target.
  pub const cors_safelisted_response_headers
  // Default port in `veb`, defined as `int($d('veb_default_port', 8080))`.
  pub const default_port
  // Headers close constant used by `veb`. Refer to the named constant so the value follows the selected target.
  pub const headers_close
  // HTTP 302 constant used by `veb`. Refer to the named constant so the value follows the selected target.
  pub const http_302
  // HTTP 400 constant used by `veb`. Refer to the named constant so the value follows the selected target.
  pub const http_400
  // HTTP 404 constant used by `veb`. Refer to the named constant so the value follows the selected target.
  pub const http_404
  // HTTP 408 constant used by `veb`. Refer to the named constant so the value follows the selected target.
  pub const http_408
  // HTTP 413 constant used by `veb`. Refer to the named constant so the value follows the selected target.
  pub const http_413
  // HTTP 500 constant used by `veb`. Refer to the named constant so the value follows the selected target.
  pub const http_500
  // Max HTTP post size in `veb`, defined as `$d('veb_max_http_post_size_bytes', 1048576)`.
  pub const max_http_post_size
  // Methods with form constant used by `veb`. Refer to the named constant so the value follows the selected target.
  pub const methods_with_form
  // Mime types constant used by `veb`. Refer to the named constant so the value follows the selected target.
  pub const mime_types
  // Select one of the redirect type alternatives in `veb`. Use the named variants when matching a value.
  pub enum RedirectType

  // finish writes one JSON line for the response the handler produced, then
  // lets it through. A request the stamp half never saw still logs; its
  // latency is -1, which is honest about what is unknown. The handler keeps its
  // own copy of the options, so the pair may be built in a helper function
  // that returns before the server starts.
  pub fn (s AccessLog) finish() MiddlewareOptions[T]

  // stamp records the arrival time on the request context.
  pub fn (s AccessLog) stamp() MiddlewareOptions[T]

  // after answers the request later without holding the worker: the handler
  // returns at once, and no sooner than `ms` milliseconds on, `cb` runs and
  // writes the single response. `ms <= 0` runs `cb` on the next timer turn.
  // `cb` may call `after` again to re-arm the timer; otherwise the connection
  // closes once `cb` returns.
  //
  // Boundaries, compared with a plain handler:
  //   - `cb` runs on a dedicated timer thread, not the accept-loop worker, and
  //     receives the base `Context`, not the app's wrapper type. The request is
  //     still readable (nothing is cleared), but only base state is shared.
  //   - The timer closes the connection after the response, and advertises
  //     `Connection: close`, so do not pipeline another request behind a
  //     deferred one. After-middleware is skipped for deferred responses: at
  //     middleware time there is no response yet to frame.
  //   - Without a live client transport (unit tests, `render_request`, the SSL
  //     path, which has no takeover support) `after` answers inline instead:
  //     the response and its timing stay correct, on the caller's thread.
  pub fn (s Context) after(ms int, cb AfterCallback, arg u64) Result

  // before_request is *always* the first function that is executed.
  // It can be overriden on your custom context. You can use it to
  // log information about the current request, like its target url,
  // client IP etc, or to enrich the request with common information,
  // by setting session cookies, adding custom headers etc.
  // For more control over the request, use the explicit Middleware
  // support described in https://modules.vlang.io/veb.html#middleware .
  pub fn (s Context) before_request()

  // bind decodes the request into a struct of type `T` and validates it,
  // returning the filled value. A JSON body (by content type) decodes into the
  // full type, nested values included; anything else fills the scalar `string`,
  // `int` and `bool` fields from the query and the form, form winning on
  // conflict. A body that cannot fill the type, and a value that breaks a rule,
  // is an error naming the field — never a silently coerced zero.
  //
  // Validation reads struct attributes. Only this vocabulary is understood, and
  // everything else — `sql:`, `json:` and whatever other layers annotate the
  // same struct with — is ignored, so one struct can serve the table, the wire
  // and the form at once:
  //   - `required`: the input must contain the key, and a string must be
  //     non-empty.
  //   - `min: N` / `max: N`: string length bounds, integer value bounds.
  //   - `email`: the string looks like `local@domain.tld`.
  // An attribute outside this vocabulary that *looks* like validation is still
  // ignored; misspelling a rule fails safe in the other direction, toward an
  // unchecked field rather than a rejected request, so spell them right.
  //
  // ```v
  // struct SignupInput {
  //     name     string @[required; max: 64]
  //     email    string @[required; email]
  //     password string @[required; min: 12]
  //     age      int    @[min: 13]
  // }
  //
  // @['/signup'; post]
  // pub fn (app &App) signup(mut ctx Context) veb.Result {
  //     input := ctx.bind[SignupInput]() or {
  //         return ctx.request_error(err.msg())
  //     }
  //     return ctx.json(input)
  // }
  // ```
  pub fn (s Context) bind() !T

  // clear_session deletes the named session cookie on the response.
  pub fn (s Context) clear_session(opts SessionOptions)

  // Set s to the form error
  pub fn (s Context) error(s string)

  // error_with answers a handler that declined to respond and returned an error
  // instead, which is what a `!veb.Result` handler does. The response is a JSON
  // envelope carrying the message. When the handler already chose a status with
  // `ctx.res.set_status`, it is kept, so such handlers still control 4xx
  // themselves; otherwise this is a 500.
  pub fn (s Context) error_with(err IError) Result
  // File using the `veb` API. Use `Context.file` with the context state.
  pub fn (s Context) file(file_path string) Result

  // Gets a cookie by a key
  pub fn (s Context) get_cookie(key string) ?string

  // returns the request header data from the key
  pub fn (s Context) get_custom_header(key string) ?string

  // returns the request header data from the key
  pub fn (s Context) get_header(key http.CommonHeader) ?string

  // Response with payload and content-type `text/html`
  pub fn (s Context) html(s string) Result

  // ip returns the client's IP address, defaulting to the socket peer.
  // Forwarding headers are honoured only when the peer is in the app's
  // `trusted_proxies []string` field. X-Forwarded-For is walked right to left
  // until the nearest untrusted address. Only when it is absent are
  // CF-Connecting-IP and then X-Real-Ip used; trusted proxies must overwrite
  // or remove these single-address headers received from untrusted clients.
  pub fn (s Context) ip() string

  // Response with json_s as payload and content-type `application/json`
  pub fn (s Context) json(j T) Result

  // json_buf responds exactly like `Context.json` — status 200 unless already
  // set, `Content-Type: application/json` — but encodes into the caller-provided
  // `buf` instead of allocating a fresh intermediate string per request. Keep
  // `buf` on the app (or in a pool) and reuse it across requests; it is cleared
  // on entry. The response body still owns its own copy, so `buf` may be reused
  // immediately after this call returns.
  pub fn (s Context) json_buf(val T, mut buf []u8) Result

  // Response with a pretty-printed JSON result
  pub fn (s Context) json_pretty(j T) Result

  // method_not_allowed returns a HTTP 405 response, listing the methods the
  // matched route does accept in the `Allow` header.
  pub fn (s Context) method_not_allowed(allowed []http.Method) Result

  // send a 204 No Content response without body and content-type
  pub fn (s Context) no_content() Result

  // returns a HTTP 404 response
  pub fn (s Context) not_found() Result

  // Response HTTP_OK with s as payload
  pub fn (s Context) ok(s string) Result

  // Redirect to an url
  pub fn (s Context) redirect(url string, params RedirectParams) Result

  // send an error 400 with a message
  pub fn (s Context) request_error(msg string) Result

  // save_session persists the session in a signed cookie on the response.
  // An empty secret saves nothing.
  pub fn (s Context) save_session(s Session)

  // send_response_to_client finalizes the response headers and sets Content-Type to `mimetype`
  // and the response body to `response`
  pub fn (s Context) send_response_to_client(mimetype string, response string) Result

  // send an error 500 with a message
  pub fn (s Context) server_error(msg string) Result

  // send an error with a custom status
  pub fn (s Context) server_error_with_status(s http.Status) Result

  // session loads the named session from the request cookies, or returns a new
  // empty one when absent, tampered with, expired, or the secret is empty.
  pub fn (s Context) session(opts SessionOptions) Session

  // set_content_type sets the Content-Type header to `mime`
  pub fn (s Context) set_content_type(mime string)

  // Sets a cookie
  pub fn (s Context) set_cookie(cookie http.Cookie)

  // set a custom header on the response object
  pub fn (s Context) set_custom_header(key string, value string) !

  // set a header on the response object
  pub fn (s Context) set_header(key http.CommonHeader, value string)

  // takeover_conn prevents veb from automatically sending a response and closing
  // the connection. You are responsible for closing the connection.
  // In takeover mode if you call a Context method the response will be directly
  // send over the connection and you can send multiple responses.
  // This function is useful when you want to keep the connection alive and/or
  // send multiple responses. Like with the SSE.
  pub fn (s Context) takeover_conn()

  // takeover_conn_reusable prevents veb from automatically sending a response,
  // but lets veb keep the connection in the read loop after the handler returns.
  // The handler must write exactly one complete HTTP response with a clear body
  // boundary, such as Content-Length or a final chunk for Transfer-Encoding:
  // chunked. If the client asked to close the connection, veb will still close it.
  pub fn (s Context) takeover_conn_reusable()

  // Response with `s` as payload and content-type `text/plain`
  pub fn (s Context) text(s string) Result

  // time_to_render returns the time in milliseconds that it took to render the page
  pub fn (s Context) time_to_render() i64

  // user_agent returns the user-agent header for the current client
  pub fn (s Context) user_agent() string

  // register_controller adds a new Controller to your app
  pub fn (s Controller) register_controller(path string, mut global_app A) !

  // register_controller adds a new Controller to your app
  pub fn (s Controller) register_host_controller(host string, path string, mut global_app A) !

  // set_headers adds the CORS headers on the response
  pub fn (s CorsOptions) set_headers(mut ctx Context)

  // validate_request checks if a cross-origin request is made and verifies the CORS
  // headers. If a cross-origin request is invalid this method will send a response
  // using `ctx`.
  // Header allow-lists apply to names advertised in `Access-Control-Request-Headers`.
  pub fn (s CorsOptions) validate_request(mut ctx Context) bool

  // route_use registers a middleware handler for a specific route(s)
  pub fn (s Middleware) route_use(route string, options MiddlewareOptions[T])

  // string representation of Middleware
  pub fn (s Middleware) str() string

  // use registers a global middleware handler
  pub fn (s Middleware) use(options MiddlewareOptions[T])

  // add_app includes root routes and all recursively mounted controllers, with handler descriptions.
  pub fn (s OpenApiDocument) add_app(app &A) !

  // custom_schema registers a named schema, overriding reflection for that component name.
  pub fn (s OpenApiDocument) custom_schema(name string, schema OpenApiSchema)

  // json renders deterministic JSON and rejects duplicate operation IDs or undefined security schemes.
  pub fn (s OpenApiDocument) json(pretty bool) !string

  // operation applies structured metadata to an existing operation.
  pub fn (s OpenApiDocument) operation(path string, method http.Method, options OpenApiOperation) !

  // raw_response adds a complete Response Object, including custom headers and error envelopes.
  pub fn (s OpenApiDocument) raw_response(path string, method http.Method, status int, response map[string]json2.Any) !

  // request adds a reflected JSON body or query parameters to an existing operation.
  // Call twice with explicit query values to document both a body and query fields.
  pub fn (s OpenApiDocument) request(path string, method http.Method, options OpenApiRequest) !

  // response adds a typed response; only successful responses inherit success_field wrapping.
  pub fn (s OpenApiDocument) response(path string, method http.Method, options OpenApiResponse) !

  // schema registers T and its referenced types and returns its OpenAPI schema.
  pub fn (s OpenApiDocument) schema() OpenApiSchema

  // serve sends the specification from a veb handler with the JSON content type.
  pub fn (s OpenApiDocument) serve(mut ctx Context, pretty bool) !Result

  // write saves a rendered document to disk.
  pub fn (s OpenApiDocument) write(path string, pretty bool) !

  // raw_response documents a complete response, including custom envelopes and headers.
  pub fn (s OpenApiHandler) raw_response(status int, response map[string]json2.Any) !

  // request documents a request DTO using the operation's mounted path and HTTP method.
  pub fn (s OpenApiHandler) request(options OpenApiRequest) !

  // response documents a response DTO using the operation's mounted path and HTTP method.
  pub fn (s OpenApiHandler) response(options OpenApiResponse) !

  // set_headers writes the configured security headers onto the response. It
  // replaces any value already set, so a handler that sets e.g. its own
  // `Content-Security-Policy` keeps it and the middleware only fills the rest.
  pub fn (s SecureHeadersOptions) set_headers(mut ctx Context)

  // shutdown gracefully stops accepting new requests and waits for in-flight requests to finish.
  pub fn (s Server) shutdown(params ShutdownParams) !

  // wait_till_running waits until the server starts accepting requests.
  pub fn (s Server) wait_till_running(params WaitTillRunningParams) !int

  // get returns a session value, or none when the key is absent.
  pub fn (s Session) get(key string) ?string

  // set stores a value in the session. Call save_session to persist it.
  pub fn (s Session) set(key string, value string)

  // handle_static is used to mark a folder (relative to the current working folder)
  // as one that contains only static resources (css files, images etc).
  // If `root` is set the mount path for the dir will be in '/'
  // Usage:
  // ```v
  // os.chdir( os.executable() )?
  // app.handle_static('assets', true)
  // ```
  pub fn (s StaticHandler) handle_static(directory_path string, root bool) !bool

  // host_handle_static is used to mark a folder (relative to the current working folder)
  // as one that contains only static resources (css files, images etc).
  // If `root` is set the mount path for the dir will be in '/'
  // Usage:
  // ```v
  // os.chdir( os.executable() )?
  // app.host_handle_static('localhost', 'assets', true)
  // ```
  pub fn (s StaticHandler) host_handle_static(host string, directory_path string, root bool) !bool

  // host_mount_static_folder_at - makes all static files in `directory_path` and inside it, available at http://host/mount_path
  // For example: suppose you have called .host_mount_static_folder_at('localhost', '/var/share/myassets', '/assets'),
  // and you have a file /var/share/myassets/main.css .
  // => That file will be available at URL: http://localhost/assets/main.css .
  pub fn (s StaticHandler) host_mount_static_folder_at(host string, directory_path string, mount_path string) !bool

  // Serves a file static
  // `url` is the access path on the site, `file_path` is the real path to the file
  // `host` is the host to serve the file from
  pub fn (s StaticHandler) host_serve_static(host string, url string, file_path string) !

  // mount_static_folder_at - makes all static files in `directory_path` and inside it, available at http://server/mount_path
  // For example: suppose you have called .mount_static_folder_at('/var/share/myassets', '/assets'),
  // and you have a file /var/share/myassets/main.css .
  // => That file will be available at URL: http://server/assets/main.css .
  pub fn (s StaticHandler) mount_static_folder_at(directory_path string, mount_path string) !bool

  // Serves a file static
  // `url` is the access path on the site, `file_path` is the real path to the file, `mime_type` is the file type
  pub fn (s StaticHandler) serve_static(url string, file_path string) !

  // acquire returns the middleware that takes a handler slot before the
  // handler runs. A request that cannot start promptly is refused with 503 and
  // `Retry-After` instead. The middleware keeps its own copy of the throttle,
  // so the `Throttle` may be a local of a setup function that returns before
  // the first request arrives.
  pub fn (s Throttle) acquire() MiddlewareOptions[T]

  // access_log builds the pair. Register both halves, globally or on the same
  // route:
  // ```v
  // log := veb.access_log[Context]()
  // app.use(log.stamp())
  // app.use(log.finish())
  // ```
  pub fn access_log(options AccessLogOptions) AccessLog[T]

  // body_limit returns middleware that answers a request whose body has more
  // than `max_bytes` bytes with a 413 that names the limit, before the handler
  // runs. Register it with `route_use` on the routes that need a lower limit
  // than the rest of the app: a JSON API may take 100KB while the avatar upload
  // beside it takes 5MB.
  // ```v
  // app.route_use('/api/profile', veb.body_limit[Context](100 * 1024))
  // ```
  //
  // It is a per-route policy, not memory protection: before any middleware runs,
  // veb has already read the whole body into memory and parsed its form or
  // multipart data. The limit for that is `max_request_body_size` in `RunParams`
  // (64 MiB by default), which answers a larger body with 413 and closes the
  // connection. `body_limit` only has an effect when `max_bytes` is lower than
  // `max_request_body_size`, and it does not close the connection.
  //
  // `max_bytes` of 0 refuses any non-empty body. A negative `max_bytes` panics.
  pub fn body_limit(max_bytes int) MiddlewareOptions[T]

  // controller generates a new Controller for the main app
  pub fn controller(path string, mut global_app A) !&ControllerPath

  // controller_host generates a controller which only handles incoming requests from the `host` domain
  pub fn controller_host(host string, path string, mut global_app A) !&ControllerPath

  // cors handles cross-origin requests by adding Access-Control-* headers to a
  // preflight request and validating the headers of a cross-origin request.
  // Usage example:
  // ```v
  // app.use(veb.cors[Context](veb.CorsOptions{
  //     origins: ['*']
  //     allowed_methods: [.get, .head, .patch, .put, .post, .delete]
  // }))
  // ```
  pub fn cors(options CorsOptions) MiddlewareOptions[T]

  // decode_gzip decodes the body of a gzip'ed HTTP request.
  // Register this middleware before you do anything with the request body!
  // Usage example: app.use(veb.decode_gzip[Context]())
  pub fn decode_gzip() MiddlewareOptions[T]

  // decode_zstd decodes the body of a zstd-compressed HTTP request.
  // Register this middleware before you do anything with the request body!
  // Usage example: app.use(veb.decode_zstd[Context]())
  pub fn decode_zstd() MiddlewareOptions[T]

  // encode_auto adds automatic content encoding (zstd or gzip) based on the client's Accept-Encoding header.
  // This middleware checks the Accept-Encoding header and compresses with zstd if supported, otherwise gzip.
  // Static files in streaming mode are compressed by send_file() when static compression is enabled,
  // and this middleware skips them to avoid double compression (via the already_compressed flag).
  // Register this middleware as last!
  // Usage example: app.use(veb.encode_auto[Context]())
  pub fn encode_auto() MiddlewareOptions[T]

  // encode_gzip adds gzip encoding to the HTTP Response body.
  // This middleware compresses dynamic routes and static files loaded in memory (takeover mode).
  // Static files in streaming mode are compressed by send_file() when static compression is enabled,
  // and this middleware skips them to avoid double compression (via the already_compressed flag).
  // Register this middleware as last!
  // Usage example: app.use(veb.encode_gzip[Context]())
  pub fn encode_gzip() MiddlewareOptions[T]

  // encode_zstd adds zstd encoding to the HTTP Response body.
  // This middleware compresses dynamic routes and static files loaded in memory (takeover mode).
  // Static files in streaming mode are compressed by send_file() when static compression is enabled,
  // and this middleware skips them to avoid double compression (via the already_compressed flag).
  // Register this middleware as last!
  // Usage example: app.route_use('/api', veb.encode_zstd[Context]())
  pub fn encode_zstd() MiddlewareOptions[T]

  // etag_matches reports whether an If-None-Match header value
  // matches etag. `*` matches anything, `W/` prefixes are stripped (weak
  // comparison), entries are comma-separated, anything else must match exactly.
  pub fn etag_matches(header_value string, etag string) bool

  // filter_html renders a `$veb.html()` template interpolation value. A plain string is
  // HTML-escaped so user-controlled data cannot inject markup; a `veb.RawHtml` value is
  // emitted verbatim; any other value uses its default string representation. This
  // mirrors v1, where cgen wraps only `string`-typed template interpolations with
  // `veb__filter` (`RawHtml` has a distinct type there). The v3 backend lowers templates
  // to source before types are known, so the escaping decision is made here at render
  // time; the comptime `string` branch also matches string aliases, so the trusted type is
  // matched by its exact `veb.RawHtml` name. Any other alias (e.g. a `main.RawHtml` holding
  // user-controlled data) is still escaped rather than emitted verbatim.
  pub fn filter_html(x T) string

  // format_access_log renders one response as a JSON log line. It is a pure
  // function of the finished context so the format is testable without a
  // server, a clock, or stdout.
  pub fn format_access_log(o AccessLogOptions, ctx &Context) string

  // handle_raw feeds raw HTTP request bytes through the real wire parser
  // (`read_request_from_buffered_reader`, the same reader the server accepts
  // connections with) and the veb dispatcher, returning the raw response bytes.
  // No socket is opened and no listener is started, which makes it usable for
  // in-process request tests. Unlike `render_request`, which takes an already
  // parsed `http.Request`, this exercises the wire parser too, so malformed
  // bytes and body framing behave as they do on the wire. Pipelined requests
  // are answered in order and their responses are concatenated. A request that
  // fails to parse yields that parse error's response (400-class, via
  // `request_read_error_response`) and stops processing, mirroring the server
  // closing the connection; route configuration errors yield a 500 response.
  pub fn handle_raw(mut app A, raw []u8) []u8

  // if_range_holds reports whether an If-Range value matches the current identity
  // representation. An absent value holds; an
  // ETag value uses exact strong comparison. File modification dates have only
  // second precision, so their strength cannot be guaranteed and date values fail.
  // The caller then serves the full 200 response instead of a stale range.
  pub fn if_range_holds(header_value string, etag string, _mtime i64) bool

  // json_encode_into appends the JSON encoding of `val` to `buf`, growing it as
  // needed. It is the buffer-reusing counterpart of `Context.json`: `json2.encode`
  // builds a fresh `strings.Builder` (2048 bytes) on every call and copies it out
  // with `Builder.str()`, so a hot response path pays a Builder buffer plus an
  // intermediate string on top of the unavoidable copy into `res.body`. Encoding
  // into a caller-owned buffer that is reused across requests removes both of
  // those per-request allocations; only the single copy into `res.body` remains.
  // The caller owns `buf`: clear it (or let `json_buf` do so) before reuse, and
  // do not share it across threads while encoding.
  //
  // Output is byte-identical to `json2.encode` for the same value, including
  // struct field order, `json:` names, `omitempty`, enum/string/float formatting
  // (shortest round-trip via `strlong`), and the `{"error": msg}` envelope that
  // `Context.error_with` sends; see `jsonenc_test.v`.
  pub fn json_encode_into(val T, mut buf []u8)

  // new_openapi creates a document, optionally reading its API version from a v.mod file.
  pub fn new_openapi(config OpenApiConfig) !OpenApiDocument

  // no_result does nothing, but returns `veb.Result`. Only use it when you are sure
  // a response will be send over the connection, or in combination with `Context.takeover_conn`
  pub fn no_result() Result

  // openapi_json renders the app's route table as an OpenAPI 3.0 document: one
  // path entry per route, one operation per method, with path parameters
  // listed. It reads the same `generate_routes` output the dispatcher reads,
  // so the document cannot drift from the code — it is the code, printed.
  //
  // Parameters are typed `string`: the route table records names, not declared
  // kinds. Typed binding (`ctx.bind[T]`) will enrich this when it lands; until
  // then a skeleton clients can generate against beats no document at all.
  //
  // ```v
  // spec := veb.openapi_json[App, Context](app, 'Shop API', '1.0.0')!
  // os.write_file('openapi.json', spec)!
  // ```
  pub fn openapi_json(app &A, title string, version string) !string

  // parse_range_header parses a single `Range` header value against a body of
  // size bytes. It returns none for values the server must ignore (not a
  // bytes-range, multiple ranges, malformed bounds). Whether the range is
  // satisfiable (start < size) is checked by the caller, which answers 416 for
  // out-of-bounds ranges.
  pub fn parse_range_header(header_value string, size i64) ?HttpRange

  // rate_limit returns middleware that caps requests per client key at the
  // configured rate, answering 429 with a `Retry-After` header past it.
  // New clients also receive 429 while all `max_keys` buckets are occupied.
  // Register it globally or on the routes that need it:
  // ```v
  // app.use(veb.rate_limit[Context](requests_per_second: 5, burst: 10))
  // ```
  pub fn rate_limit(options RateLimitOptions) MiddlewareOptions[T]
  // Raw using the `veb` API. Import `veb` and call `veb.raw`.
  pub fn raw(s string) RawHtml

  // render_request dispatches one request without starting a listener and returns
  // the completed base context. Read the response from `ctx.res`; fields added to
  // the application's context type are only available inside its handlers.
  // Static file responses retain `return_type` and `return_file`, as on the server.
  // X must embed veb.Context. Context, route, and controller configuration errors
  // are returned to the caller.
  pub fn render_request(mut app A, req http.Request) !&Context

  // route_info returns root and recursively registered controller routes from the dispatcher metadata.
  pub fn route_info(app &A) ![]RouteInfo

  // run - start a new veb server, listening to all available addresses, at the specified `port`
  pub fn run(mut global_app A, port int)
  // Run at using the `veb` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn run_at(mut global_app A, params RunParams) !

  // run_new - start a new veb server using the parallel fasthttp backend.
  pub fn run_new(mut global_app A, params RunParams) !

  // secure_headers returns middleware that sets security headers on every
  // response, then lets the request continue. Register it before any route that
  // serves a browser, and before compression so the headers travel with the
  // compressed body.
  // Usage example:
  // ```v
  // app.use(veb.secure_headers[Context]())
  // ```
  pub fn secure_headers(options SecureHeadersOptions) MiddlewareOptions[T]

  // static_file_etag hashes the file contents to build a strong identity validator.
  // It reads the file in bounded chunks, including for streaming responses.
  pub fn static_file_etag(file_path string) !string

  // static_not_modified_since reports whether an If-Modified-Since value is at
  // least as recent as the file mtime (second granularity). Unparseable values
  // never count as unmodified, so the caller serves the full response.
  pub fn static_not_modified_since(header_value string, mtime i64) bool

  // throttle builds a throttle. Register its middleware globally or on routes,
  // after any middleware that refuses requests cheaply, such as authentication,
  // so refused requests never wait for a slot:
  // ```v
  // th := veb.throttle[Context](max_concurrent: 8)
  // app.use(th.acquire())
  // ```
  // There is no release half to register: veb frees the slot when the request
  // finishes, whichever way it finishes.
  pub fn throttle(options ThrottleOptions) Throttle[T]

  // Used by %key in templates
  pub fn tr(lang string, key string) string
  // Tr plural using the `veb` API. Import `veb` and call `veb.tr_plural`.
  pub fn tr_plural(lang string, key string, amount int) string

  // url_for builds the URL for one of the app's handlers from its method name
  // and the route parameters in the order the route declares them, so renaming
  // a handler or reordering its parameters breaks the call site at compile
  // time instead of shipping a 404. An unknown handler, or a parameter count
  // that does not fit the route, is `none` rather than a half-built path.
  //
  // ```v
  // @['/user/:id']
  // pub fn (app &App) user(mut ctx Context, id int) veb.Result { ... }
  //
  // url := veb.url_for[App]('user', '42') or { '' } // '/user/42'
  // ```
  pub fn url_for(handler string, params ...string) ?string
  // Implement this contract for static app operations.
  pub interface StaticApp

  // AccessLog is the stamp half and the log half of one access log sharing
  // nothing but the request context: veb middleware runs before a handler or
  // after it, never around it.
  pub struct AccessLog {
  }

  // AccessLogOptions configures the `access_log` middleware: one JSON line on
  // stdout for each response that reaches veb's after-middleware, carrying
  // method, path, status, bytes, latency and the request id when one is present.
  // Standard output is the destination on purpose — collectors, files and
  // rotation belong outside the process.
  //
  // veb runs no after-middleware for a request that matched no route (the 404
  // the router answers with) or whose response a before-middleware sent by
  // returning `false` (a 401 from an auth check, a CORS rejection), so those
  // responses are not logged.
  pub struct AccessLogOptions {
  pub:

    // include_query decides whether the logged path keeps its query string.
    // Query strings often carry tokens and secrets; the default drops them.
    include_query bool

    // request_id_header is the response header the request id is read from.
    // Keep it equal to `request_id.Config.header` when that one is changed.
    request_id_header string
  }

  // The Context struct represents the Context which holds the HTTP request and response.
  // It has fields for the query, form, files and methods for handling the request and response
  pub struct Context {
  pub:

    // TCP connection to client. Only for advanced usage!
    conn &net.TcpConn
    // Custom mime types of `Context`. Look up individual entries by key or iterate over key-value pairs.
    custom_mime_types map[string]string

    // Files from multipart-form.
    files map[string][]http.FileData

    // Multipart-form fields.
    form map[string]string

    // use form_error to pass errors from the context to your frontend
    form_error string

    // livereload_poll_interval_ms is not used: veb serves the livereload script
    // before any user code runs, so it could never be set. With
    // `-d veb_livereload_polling`, use `-d veb_livereload_poll_ms=<ms>` instead.
    livereload_poll_interval_ms int
    // time.ticks() from start of veb connection handle.
    // You can use it to determine how much time is spent on your request.
    page_gen_start i64

    // Map containing query params for the route.
    // http://localhost:3000/index?q=vpm&order_by=desc => { 'q': 'vpm', 'order_by': 'desc' }
    query map[string]string
    // Request of `Context`. Used by `format_access_log()` and `get_header()`.
    req http.Request
    // Res of `Context`. Used by `format_access_log()` and `after()`.
    res http.Response

    // how the http response should be handled by veb's backend
    return_type ContextReturnType
  }
  // Represents controller in `veb`. Available operations include `register_controller` and `register_host_controller`.
  pub struct Controller {
  pub:
    // Controllers of `Controller`. Used by `register_controller()` and `register_host_controller()`.
    controllers []&ControllerPath
  }
  // Represents controller path in `veb`. Returned by `veb.controller()` and `veb.controller_host()`.
  pub struct ControllerPath {
  pub:
    // Handler of `ControllerPath`. Defaults to `unsafe { nil }`.
    handler ControllerHandler
    // Network host to contact. Supply the port separately when the configuration has a `port` field. Returned by `veb.controller()` and `veb.controller_host()`.
    host string
    // Path of `ControllerPath`. Returned by `veb.controller()` and `veb.controller_host()`.
    path string
  }

  // CorsOptions is used to set CORS response headers.
  // See https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS#the_http_response_headers
  pub struct CorsOptions {
  pub:

    // indicate whether the server allows credentials, e.g. cookies, in cross-origin requests.
    // ;`Access-Control-Allow-Credentials`
    allow_credentials bool

    // allowed CORS request header names; `Access-Control-Allow-Headers`.
    // Compared case-insensitively with `Access-Control-Request-Headers`.
    allowed_headers []string

    // allowed HTTP methods for a cross-origin request; `Access-Control-Allow-Methods`
    allowed_methods []http.Method

    // indicate if clients are able to access other headers than the "CORS-safelisted"
    // response headers; `Access-Control-Expose-Headers`
    expose_headers []string

    // how long the results of a preflight request can be cached, value is in seconds
    // ; `Access-Control-Max-Age`
    max_age ?int

    // from which origin(s) can cross-origin requests be made; `Access-Control-Allow-Origin`
    origins []string
  }

  // HttpRange is an inclusive, zero-based byte range of a representation body.
  pub struct HttpRange {
  pub:
    // Ending position of the span described by `HttpRange`. Returned by `veb.parse_range_header()`.
    end i64
    // Starting position of the span described by `HttpRange`. Returned by `veb.parse_range_header()`.
    start i64
  }
  // Represents middleware in `veb`. Available operations include `route_use`, `str` and `use`.
  pub struct Middleware {
  }
  // Options for middleware in `veb`. Pass to `veb.Middleware.route_use()` and `veb.Middleware.use()`.
  pub struct MiddlewareOptions {
  pub:
    // Controls after for `MiddlewareOptions`. Pass to `veb.Middleware.route_use()` and `veb.Middleware.use()`.
    after bool
    // Set handler when constructing `MiddlewareOptions`. This field is required when constructing the value.
    handler fn (mut ctx T) bool
    // Set methods when constructing `MiddlewareOptions`. Iterate over `obj.methods` or inspect `obj.methods.len` before indexing.
    methods []http.Method
  }

  // OpenApi links a route handler to a typed OpenAPI metadata method on its controller.
  pub struct OpenApi {
  pub:
    // Handler of `OpenApi`. OpenApi links a route handler to a typed OpenAPI metadata method on its controller.
    handler string
  }

  // OpenApiConfig configures an additive, typed OpenAPI document.
  pub struct OpenApiConfig {
  pub:
    // Set controller security when constructing `OpenApiConfig`. Look up individual entries by key or iterate over key-value pairs.
    controller_security map[string][]map[string][]string

    // Each status maps to a complete Response Object (description, content, headers, ...).
    default_errors bool
    // Set description when constructing `OpenApiConfig`. Pass to `veb.new_openapi()`.
    description string
    // Set error responses when constructing `OpenApiConfig`. Look up individual entries by key or iterate over key-value pairs.
    error_responses map[string]json2.Any
    // Controls nullable options for `OpenApiConfig`. Pass to `veb.new_openapi()`.
    nullable_options bool
    // Set openapi version when constructing `OpenApiConfig`. Defaults to `'3.0.3'`. Used by `new_openapi()`.
    openapi_version string
    // Set response descriptions when constructing `OpenApiConfig`. Look up individual entries by key or iterate over key-value pairs.
    response_descriptions map[string]string
    // Set schema names when constructing `OpenApiConfig`. Look up individual entries by key or iterate over key-value pairs.
    schema_names map[string]string
    // Set security when constructing `OpenApiConfig`. Iterate over `obj.security` or inspect `obj.security.len` before indexing.
    security []map[string][]string

    // Defaults to `true` when omitted from the `OpenApiConfig` initializer.
    security_errors bool
    // Set security schemes when constructing `OpenApiConfig`. Look up individual entries by key or iterate over key-value pairs.
    security_schemes map[string]json2.Any
    // Set servers when constructing `OpenApiConfig`. Iterate over `obj.servers` or inspect `obj.servers.len` before indexing.
    servers []map[string]json2.Any

    // Wrap successful typed responses in an object with this property, if nonempty.
    success_field string
    // Set tag definitions when constructing `OpenApiConfig`. Iterate over `obj.tag_definitions` or inspect `obj.tag_definitions.len` before indexing.
    tag_definitions []OpenApiTagConfig
    // Set tags when constructing `OpenApiConfig`. Iterate over `obj.tags` or inspect `obj.tags.len` before indexing.
    tags []map[string]json2.Any
    // Set title when constructing `OpenApiConfig`. Pass to `veb.new_openapi()`.
    title string
    // Controls validation response for `OpenApiConfig`. Pass to `veb.new_openapi()`.
    validation_response bool
    // Set version when constructing `OpenApiConfig`. Defaults to `'1.0.0'`. Used by `new_openapi()`.
    version string
    // Set version file when constructing `OpenApiConfig`. Used by `new_openapi()`.
    version_file string
  }

  // OpenApiDocument collects dispatcher routes and explicitly configured DTO metadata.
  pub struct OpenApiDocument {
  }

  // OpenApiHandler supplies the mounted operation to a handler's typed metadata method.
  // Register that method with `@[veb.OpenApi('method_name')]` on the route handler.
  pub struct OpenApiHandler {
  }

  // OpenApiOperation configures one handler without parsing source comments.
  pub struct OpenApiOperation {
  pub:
    // Description of `OpenApiOperation`. Used by `operation()`.
    description string
    // Operation ID of `OpenApiOperation`. Used by `operation()`.
    operation_id string
    // Parameters of `OpenApiOperation`. Used by `operation()`.
    parameters []map[string]json2.Any
    // Path schemas of `OpenApiOperation`. Used by `operation()`.
    path_schemas map[string]OpenApiSchema

    // none inherits controller/document security; an empty array explicitly disables it.
    security ?[]map[string][]string
    // Summary of `OpenApiOperation`. Used by `operation()`.
    summary string
    // Tags of `OpenApiOperation`. Used by `operation()`.
    tags []string
  }

  // OpenApiRequest configures the location and media type of a typed request DTO.
  pub struct OpenApiRequest {
  pub:
    // Description of `OpenApiRequest`. Used by `request()`.
    description string
    // Media type of `OpenApiRequest`. Used by `request()`.
    media_type string

    // none selects query for GET/DELETE/HEAD and a body for other methods.
    query ?bool

    // Defaults to `true` when omitted from the `OpenApiRequest` initializer.
    required bool
  }

  // OpenApiResponse configures the status, media type and description of a typed response.
  pub struct OpenApiResponse {
  pub:
    // Description of `OpenApiResponse`. Used by `response()`.
    description string

    // none inherits success_field for 2xx only; an empty string disables wrapping.
    envelope ?string
    // Media type of `OpenApiResponse`. Used by `response()`.
    media_type string

    // Defaults to `200` when omitted from the `OpenApiResponse` initializer.
    status int
  }

  // OpenApiTagConfig defines a public tag and maps reflected controller names to it.
  // A controller listed by multiple definitions receives all of those tags.
  pub struct OpenApiTagConfig {
  pub:
    // Set controllers when constructing `OpenApiTagConfig`. Iterate over `obj.controllers` or inspect `obj.controllers.len` before indexing.
    controllers []string
    // Set description when constructing `OpenApiTagConfig`. Example initializer: `description: 'Public API'`.
    description string
    // Set external docs when constructing `OpenApiTagConfig`. Look up individual entries by key or iterate over key-value pairs.
    external_docs map[string]json2.Any
    // Set kind when constructing `OpenApiTagConfig`. Defaults to `'nav'`.
    kind string
    // Set name when constructing `OpenApiTagConfig`. Example initializer: `name: 'middle'`.
    name string
    // Set parent when constructing `OpenApiTagConfig`. Example initializer: `parent: 'z-root'`.
    parent string
    // Set summary when constructing `OpenApiTagConfig`.
    summary string
  }

  // RateLimitOptions configures the `rate_limit` middleware: a token bucket per
  // client key, refilled at `requests_per_second` up to `burst` tokens. The key
  // is the request IP. Once the table reaches `max_keys`, buckets idle longer
  // than `idle_timeout` are swept first. If no slot is available, new clients
  // receive 429 without evicting existing buckets. A nonpositive `max_keys`
  // rejects every request without allocating buckets.
  // See [rate_limit.md](rate_limit.md) for capacity and retry behavior.
  pub struct RateLimitOptions {
  pub:

    // Defaults to `20` when omitted from the `RateLimitOptions` initializer.
    burst int
    // Set idle timeout when constructing `RateLimitOptions`. Defaults to `time.hour`.
    idle_timeout time.Duration

    // Defaults to `10000` when omitted from the `RateLimitOptions` initializer.
    max_keys int
    // Set message when constructing `RateLimitOptions`. Defaults to `'429 Too Many Requests'`. Used by `rate_limit()`.
    message string

    // Defaults to `10` when omitted from the `RateLimitOptions` initializer.
    requests_per_second f64
  }
  // Options for redirect in `veb`. Pass to `veb.Context.redirect()`.
  pub struct RedirectParams {
  pub:
    // Set typ when constructing `RedirectParams`. Used by `redirect()`.
    typ RedirectType
  }

  // A dummy structure that returns from routes to indicate that you actually sent something to a user
  pub struct Result {
  }

  // RouteInfo describes a dispatched route, including its mounted controller path.
  pub struct RouteInfo {
  pub:
    // Controller of `RouteInfo`. Returned by `veb.route_info()`.
    controller string
    // Description of `RouteInfo`. Returned by `veb.route_info()`.
    description string
    // Network host to contact. Supply the port separately when the configuration has a `port` field. Returned by `veb.route_info()`.
    host string
    // Methods of `RouteInfo`. Iterate over `obj.methods` or inspect `obj.methods.len` before indexing.
    methods []http.Method
    // Name identifying the `RouteInfo` entry in `veb`. Returned by `veb.route_info()`.
    name string
    // Parameter names of `RouteInfo`. Iterate over `obj.parameter_names` or inspect `obj.parameter_names.len` before indexing.
    parameter_names []string
    // Parameter required of `RouteInfo`. Iterate over `obj.parameter_required` or inspect `obj.parameter_required.len` before indexing.
    parameter_required []bool
    // Parameter schemas of `RouteInfo`. Iterate over `obj.parameter_schemas` or inspect `obj.parameter_schemas.len` before indexing.
    parameter_schemas []map[string]json2.Any
    // Parameter types of `RouteInfo`. Iterate over `obj.parameter_types` or inspect `obj.parameter_types.len` before indexing.
    parameter_types []string
    // Path of `RouteInfo`. Returned by `veb.route_info()`.
    path string
  }
  // Options for run in `veb`. Pass to `veb.run_at()` and `veb.run_new()`.
  pub struct RunParams {
  pub:

    // for the "page rendered in X ms"
    benchmark_page_generation bool

    // use `family: .ip, host: 'localhost'` when you want it to bind only to 127.0.0.1
    family net.AddrFamily
    // Network host to contact. Supply the port separately when the configuration has a `port` field. Used by `run_new()`.
    host string

    // max_request_body_size is the largest request body, in bytes, that the server accepts
    // (64 MiB by default). It answers a request that has a larger body with `413`, and
    // closes the connection. 0 removes the limit: a body is kept in memory, so use it only
    // where every client is trusted. A negative value is an error.
    max_request_body_size int

    // Defaults to `8192` when omitted from the `RunParams` initializer.
    max_request_buffer_size int

    // Defaults to `1` when omitted from the `RunParams` initializer.
    nr_workers int
    // TCP or UDP endpoint number. Use the port configured on the peer rather than assuming the protocol default. Defaults to `default_port`. Used by `run_new()`.
    port int

    // Defaults to `true` when omitted from the `RunParams` initializer.
    show_startup_message bool
    // Set SSL config when constructing `RunParams`. Pass to `veb.run_at()` and `veb.run_new()`.
    ssl_config mbedtls.SSLConnectConfig
    // Set SSL config when constructing `RunParams`. Pass to `veb.run_at()` and `veb.run_new()`.
    ssl_config openssl.SSLConnectConfig

    // Defaults to `30` when omitted from the `RunParams` initializer.
    timeout_in_seconds int
  }

  // SecureHeadersOptions configures the response headers the `secure_headers`
  // middleware sets on every response. Every field ships with a safe default,
  // and setting a field to `''` disables that header. The defaults follow what
  // Echo's `Secure` middleware and Fiber's `Helmet` integration send; the one
  // deliberate omission is `X-XSS-Protection`, which modern guidance says not to
  // send because content sniffing is already off and the header can re-enable
  // attacks in old browsers that still honour it.
  pub struct SecureHeadersOptions {
  pub:

    // content_security_policy is the `Content-Security-Policy` value. The
    // default allows only resources from the same origin.
    content_security_policy string

    // referrer_policy is the `Referrer-Policy` value.
    referrer_policy string

    // strict_transport_security is the `Strict-Transport-Security` value. It
    // only takes effect over HTTPS; disable it while developing over plain
    // HTTP if the browser has pinned an earlier value.
    strict_transport_security string

    // x_content_type_options is the `X-Content-Type-Options` value.
    x_content_type_options string

    // x_frame_options is the `X-Frame-Options` value.
    x_frame_options string
  }
  // Represents server in `veb`. Available operations include `shutdown` and `wait_till_running`.
  pub struct Server {
  }

  // Session is a set of name/value pairs persisted in a signed cookie.
  // Get one from `Context.session`, mutate it with `set`, persist it with
  // `Context.save_session`.
  pub struct Session {
  }

  // SessionOptions configures a signed-cookie session.
  pub struct SessionOptions {
  pub:

    // Defaults to `true` when omitted from the `SessionOptions` initializer.
    http_only bool

    // Defaults to `24 * 60 * 60` when omitted from the `SessionOptions` initializer.
    max_age int

    // name is the cookie name. Each name is an independent session.
    name string
    // Set path when constructing `SessionOptions`. Used by `clear_session()`.
    path string

    // secret signs the cookie. It must be non-empty and unpredictable;
    // an empty secret refuses to load and to save anything.
    secret string
    // Controls secure for `SessionOptions`. Used by `clear_session()`.
    secure bool
  }

  // ShutdownParams configures how graceful shutdown waits for in-flight requests.
  pub struct ShutdownParams {
  pub:

    // Defaults to `10` when omitted from the `ShutdownParams` initializer.
    retry_period_ms int
    // Set timeout when constructing `ShutdownParams`. Defaults to `time.infinite`. Used by `shutdown()`.
    timeout time.Duration
  }

  // StaticHandler provides methods to handle static files in your veb App
  pub struct StaticHandler {
  pub:

    // enable_markdown_negotiation allows the client sends Accept: text/markdown, then the server will serve .md files, if any.
    // Default: false (for backward compatibility)
    enable_markdown_negotiation bool

    // enable_static_compression enables automatic compression (zstd/gzip) for static files.
    // When enabled, Veb will choose zstd over gzip when client supports both (better compression ratio).
    // For gzip-only or zstd-only compression, use enable_static_gzip or enable_static_zstd instead.
    // Default: false
    enable_static_compression bool

    // enable_static_gzip enables gzip compression for static files.
    // Use this for gzip-only compression. For automatic zstd/gzip selection, use enable_static_compression.
    // Default: false
    enable_static_gzip bool

    // enable_static_zstd enables zstd compression for static files.
    // Use this for zstd-only compression. For automatic zstd/gzip selection, use enable_static_compression.
    // Default: false
    enable_static_zstd bool

    // static_compression_max_size sets the maximum file size in bytes for auto-compression.
    // Files larger than this threshold will not be auto-compressed.
    // Manual `.zst`/`.gz` files are still served for allowed MIME types.
    // Default: 1MB (1024*1024 bytes). Set to 0 to disable auto-compression completely.
    // Auto-generated cache files are stored in os.cache_dir()/veb/static_compression/.
    // If that cache directory is not writable, compressed content is served from memory as fallback.
    static_compression_max_size int

    // static_compression_mime_types limits static compression to the listed MIME types.
    // Manual `.zst`/`.gz` files and auto-generated compressed cache files are only used for matching types.
    // Leave empty to preserve the default behavior and allow compression for all static MIME types.
    static_compression_mime_types []string
    // Static files of `StaticHandler`. Used by `host_serve_static()`.
    static_files map[string]string
    // Static hosts of `StaticHandler`. Used by `host_serve_static()`.
    static_hosts map[string]string
    // Static mime types of `StaticHandler`. Used by `host_serve_static()`.
    static_mime_types map[string]string
    // Static prefixes of `StaticHandler`. Iterate over `obj.static_prefixes` or inspect `obj.static_prefixes.len` before indexing.
    static_prefixes []string
  }

  // Throttle is one cap on concurrent handlers: a slot store and the middleware
  // that takes slots from it. Every registration of the same throttle's
  // middleware shares the one cap.
  pub struct Throttle {
  }

  // ThrottleOptions configures the `throttle` middleware: at most
  // `max_concurrent` requests run their handlers at once, and at most
  // `max_waiting` further requests queue for a slot, waiting up to
  // `wait_timeout` each. Past either bound the middleware answers 503 with a
  // `Retry-After` header instead of letting the pileup reach the handlers.
  //
  // A rate limiter caps how often clients may arrive; a throttle caps how many
  // may be inside at once.
  //
  // A queued request waits by sleeping on the thread that serves it. veb's
  // fasthttp backend serves each connection inline on a fixed set of worker
  // threads, so a waiting request also stalls the other connections of its
  // thread, and no more requests than there are worker threads run handlers at
  // once. Keep `max_concurrent` below the worker count for the cap to bind, and
  // set `max_waiting: 0` to refuse at once instead of queueing.
  //
  // veb frees a slot when its request finishes, however it finishes.
  // `lease_timeout` is only a backstop: a slot held longer is reclaimed, so a
  // handler still running past it over-admits rather than blocks everyone. Set
  // it above your slowest handler, or to 0 to never reclaim a slot early.
  pub struct ThrottleOptions {
  pub:
    // Set lease timeout when constructing `ThrottleOptions`. Defaults to `time.minute`. Used by `throttle()`.
    lease_timeout time.Duration

    // Defaults to `100` when omitted from the `ThrottleOptions` initializer.
    max_concurrent int

    // Defaults to `100` when omitted from the `ThrottleOptions` initializer.
    max_waiting int
    // Set message when constructing `ThrottleOptions`. Defaults to `'503 Service Unavailable'`.
    message string
    // Set wait timeout when constructing `ThrottleOptions`. Defaults to `30 * time.second`. Used by `throttle()`.
    wait_timeout time.Duration
  }

  // WaitTillRunningParams configures how long the server waits to report that it is serving.
  pub struct WaitTillRunningParams {
  pub:

    // Defaults to `100` when omitted from the `WaitTillRunningParams` initializer.
    max_retries int

    // Defaults to `10` when omitted from the `WaitTillRunningParams` initializer.
    retry_period_ms int
  }

  // AfterCallback is the deferred work `Context.after` runs no sooner than the
  // requested delay after the handler returns. It answers exactly like a
  // handler: write one response (`ctx.text`, `ctx.json`, ...) and return.
  // `arg` carries whatever the callback needs; only base-Context state travels
  // with the timer, so pass an id, or a pointer cast, for app state.
  pub type AfterCallback
  // Represents middleware handler in `veb`. Refer to the type as `MiddlewareHandler` in declarations that use this module.
  pub type MiddlewareHandler

  // OpenApiSchema is an OpenAPI Schema Object. Custom schemas may use any OpenAPI keywords.
  pub type OpenApiSchema

  // A type which doesn't get filtered inside templates
  pub type RawHtml
