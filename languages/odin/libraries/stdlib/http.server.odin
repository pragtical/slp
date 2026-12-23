import "core:http/server"


// Package `http_server` implements an asynchronous HTTP/1.1 server built on `core:nbio`.
package http_server

  // Callback invoked with request body chunks from `body`.
  Body_Cb :: proc(ctx: ^Ctx, body: []byte, is_partial: bool)
  // Data handle proc for `http.server`. Usage: `http_server.Data_Handle_Proc(user_data, ctx)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/handlers.odin#L16)
  Data_Handle_Proc :: proc(user_data: rawptr, ctx: ^Ctx)
  // Data middleware proc for `http.server`. Usage: `http_server.Data_Middleware_Proc(user_data, ctx, next)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/handlers.odin#L17)
  Data_Middleware_Proc :: proc(user_data: rawptr, ctx: ^Ctx, next: []Handler)
  // Handle proc for `http.server`. Usage: `http_server.Handle_Proc(ctx)`.
  Handle_Proc :: proc(ctx: ^Ctx)
  // Middleware proc for `http.server`. Usage: `http_server.Middleware_Proc(ctx, next)`.
  Middleware_Proc :: proc(ctx: ^Ctx, next: []Handler)
  // Scan cb for `http.server`. Usage: `http_server.Scan_Cb(c, data)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/scanner.odin#L24)
  Scan_Cb :: proc(c: ^Connection, data: []byte)

  // Callback invoked on the owning server thread when a `send`, `send_chunk`, `send_file`, or `send_heading` operation completes.
  Send_Callback :: proc(ctx: ^Ctx, err: Send_Error)

  // Resolves a parsed `Range` against a resource of `size` bytes into `(offset, nbytes)`.
  apply_range_to_size :: proc(range: Range, size: int) -> (offset, nbytes: int, ok: bool)
  // Arena alloc for `http.server`. When `size == 0`, returns `nil, nil`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/arena.odin#L116)
  arena_alloc :: proc(a: ^Arena, size, align: int, should_zero := true) -> (bs: []byte, err: mem.Allocator_Error)
  // Returns `_arena_allocator(a, true)`.
  arena_allocator :: proc(a: ^Arena) -> mem.Allocator

  // Allocates a standalone self-hosted `^Arena` stored inside its first pooled block (not tied to any transaction). Free with `arena_destroy`, which safely releases all blocks including the one holding `arena`.
  arena_bootstrap :: proc() -> (arena: ^Arena, err: mem.Allocator_Error)
  // Arena destroy for `http.server`. Updates `a.tail`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/arena.odin#L194)
  arena_destroy :: proc(a: ^Arena)

  // Frees `ptr` only if it was the most recent allocation on `a.tail` (LIFO); returns `.Mode_Not_Implemented` otherwise.
  arena_free :: proc(a: ^Arena, ptr: rawptr, size: int) -> mem.Allocator_Error
  // Arena free all for `http.server`. Updates `a.tail`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/arena.odin#L210)
  arena_free_all :: proc(a: ^Arena)

  // Allocates an independent `^Arena` backed by the server's pooled block allocator and registers `arena_destroy` via `response_defer` so all blocks are guaranteed to be released when `ctx`'s transaction ends.
  arena_make_for_ctx :: proc(ctx: ^Ctx) -> (arena: ^Arena, err: mem.Allocator_Error)

  // Returns a standalone `Arena` backed by the current server thread's pooled block allocator (or `context.allocator` outside a server thread). Free with `defer arena_destroy(&a)`.
  arena_make_standalone :: proc() -> Arena
  // Arena resize for `http.server`. When `raw_data(old_memory) == nil`, returns `arena_alloc(a, size, align, should_zero)`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/arena.odin#L139)
  arena_resize :: proc(a: ^Arena, old_memory: []byte, size, align: int, should_zero := true) -> (bs: []byte, err: mem.Allocator_Error)

  // Streams the request body to `cb`.
  body :: proc(ctx: ^Ctx, cb: Body_Cb, retain := false, loc := #caller_location)

  // Middleware that buffers the entire request body (`body(..., retain = true)`) onto `transaction_allocator(ctx)` under `body_limits` before invoking `next`.
  body_parser :: proc(ctx: ^Ctx, next: []Handler)

  // Returns the full request body buffered by `body_parser` (returning `false` if `body_parser` was not run, on size overflow, or on OOM).
  body_parser_collect :: proc(ctx: ^Ctx, allocator := context.temp_allocator, loc := #caller_location) -> ([]byte, bool)

  // Advances `s`, returning the next `(chunk, index, ok)` slice zero-copy.
  body_parser_iter :: proc(s: ^Body_Parser_Iterator) -> ([]byte, int, bool)

  // Zero-copy iterator over the raw body chunks buffered by `body_parser`.
  body_parser_iterator :: proc(ctx: ^Ctx) -> Body_Parser_Iterator

  // Returns an `io.Stream` (`Read`, `Read_At`, `Seek`, `Size`) backed zero-copy by `s` (which must outlive the stream).
  body_parser_stream :: proc(s: ^Body_Parser_Stream) -> io.Stream

  // Initializes a read-only seekable `Body_Parser_Stream` over the chunks buffered by `body_parser` (must be called after `body_parser`).
  body_parser_stream_init :: proc(s: ^Body_Parser_Stream, ctx: ^Ctx)

  // Pauses streaming body reads for `ctx` until `body_resume` is called.
  body_pause :: proc(ctx: ^Ctx)

  // Resumes streaming body reads previously paused with `body_pause`.
  body_resume :: proc(ctx: ^Ctx)

  // Returns the read-only chunked trailer headers received after a chunked request body completes (`is_partial == false` in `Body_Cb`, or in handlers after `body_parser`).
  body_trailers :: proc(ctx: ^Ctx) -> Headers

  // Parses an `application/x-www-form-urlencoded` body into a map of decoded key/value pairs (last value wins on duplicate keys; use `query_iter` + `url_encoded_decode` to preserve duplicates).
  body_url_encoded :: proc(plain: string, allocator := context.temp_allocator) -> (res: map[string]string, ok: bool)
  // Budget init for `http.server`. Requires `b.transferred == 0`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/limits.odin#L111)
  budget_init :: proc(b: ^Budget, l: ^Limits)
  // Budget reset for `http.server`. Usage: `http_server.budget_reset(b, l)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/limits.odin#L106)
  budget_reset :: proc(b: ^Budget, l: ^Limits)

  // Recomputes remaining max and timeout from l while accounting for bytes and duration already transferred.
  budget_set_limits :: proc(b: ^Budget, l: ^Limits)
  // Budget update for `http.server`. Requires `transferred > 0`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/limits.odin#L151)
  budget_update :: proc(b: ^Budget, transferred: int, dur: time.Duration)

  // Returns the canonical wire header name for `h` (e.g. `.Content_Type` -> `"Content-Type"`).
  common_header_string :: proc(h: Common_Header) -> string
  // Connection close connection for `http.server`. Updates `c.curr_recv`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/server.odin#L752)
  connection_close_connection :: proc(c: ^Connection)
  // Connection close context for `http.server`. Delegates to `connection_close_connection(_connection_of_context(ctx))`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/server.odin#L748)
  connection_close_ctx :: proc(ctx: ^Ctx)

  // Removes the connection from the server pool without closing the socket, returning the underlying `socket` and a copy of any unread bytes still buffered in `c.scanner`.
  connection_detach :: proc(ctx: ^Ctx, allocator := context.allocator) -> (socket: nbio.TCP_Socket, buffered: []byte, err: runtime.Allocator_Error)

  // Clones `var` onto `transaction_allocator(ctx)` and attaches it to `ctx` under type `T` for the duration of the current request (retrieved via `context_get(ctx, T)`).
  context_add :: proc(ctx: ^Ctx, var: $T) -> (val: ^T, err: runtime.Allocator_Error)

  // Returns the most recently added value of type `T` attached via `context_add`, or `nil` if absent.
  context_get :: proc(ctx: ^Ctx, $T: typeid) -> ^T

  // Allocates a map with the given allocator and puts all cookie pairs from the request's `Cookie` header(s) into it.
  cookies :: proc(ctx: ^Ctx, allocator := context.temp_allocator) -> (res: map[string]string)

  // Iterates the cookies (from a `Cookie` header) from right to left.
  cookies_iter :: proc(cookies: ^string) -> (key: string, value: string, ok: bool)

  // Parses an HTTP GMT date string of length `DATE_LENGTH` (IMF-fixdate `Fri, 05 Feb 2023 09:01:10 GMT` or deprecated `-Mon-` separator form).
  date_parse :: proc(value: string) -> (t: time.Time, ok: bool)

  // Formats a time in the HTTP header format (no timezone conversion is done, GMT expected): `<day-name>, <day> <month> <year> <hour>:<minute>:<second> GMT`
  date_write :: proc(buf: []byte, t: time.Time)

  // Parses the request's `Content-Length` header as a non-negative base-10 integer.
  get_content_length_header :: proc(req: ^Request) -> (clen: int, has, ok: bool)

  // Retrieves the cookie with the given `key` out of the request's `Cookie` header(s).
  get_cookie :: proc(ctx: ^Ctx, key: string) -> (value: string, ok: bool)
  // Read header common for `http_server`. Returns `headers_get(ctx.req.headers, key)`.
  get_header_common :: proc(ctx: ^Ctx, key: Common_Header) -> (string, bool)
  // Read header string for `http_server`. Returns `headers_get(ctx.req.headers, key)`.
  get_header_string :: proc(ctx: ^Ctx, key: string) -> (string, bool)

  // Parses the request's `Range` header (`bytes=...`).
  get_range_header :: proc(req: ^Request) -> (range: Range, ok: bool)
  // Read trailer common for `http_server`. Returns `headers_get(body_trailers(ctx), key)`.
  get_trailer_common :: proc(ctx: ^Ctx, key: Common_Header) -> (string, bool)
  // Read trailer string for `http_server`. Returns `headers_get(body_trailers(ctx), key)`.
  get_trailer_string :: proc(ctx: ^Ctx, key: string) -> (string, bool)

  // Executes the next handler in `handlers` (typically called by middleware with `next`). No-op when `handlers` is empty.
  handle :: proc(handlers: []Handler, ctx: ^Ctx)
  // Handler 404 for `http.server`. Usage: `http_server.handler_404(ctx)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/handlers.odin#L123)
  handler_404 :: proc(ctx: ^Ctx)
  // Handler with data for `http.server`. Usage: `http_server.handler_with_data(user_data, handle)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/handlers.odin#L76)
  handler_with_data :: proc(user_data: rawptr, handle: Data_Handle_Proc) -> Handler

  // Returns if this is a valid trailer header.
  header_allowed_trailer :: proc(key: string) -> bool

  // Parses a header line into a validated token key and trimmed field value.
  header_parse :: proc(line: string) -> (key, value: string, ok: bool)

  // Iterates the header value, replacing ASCII control characters (`< 0x20` except `'\t'`, and `0x7f`) with spaces.
  header_value_iterator :: proc(value: ^string) -> (part: string, ok: bool)
  // Headers add common for `http.server`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/headers.odin#L121)
  headers_add_common :: proc(m: ^Headers, key: Common_Header, value: string, loc := #caller_location) -> mem.Allocator_Error
  // Headers add string for `http.server`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/headers.odin#L111)
  headers_add_string :: proc(m: ^Headers, key, value: string, loc := #caller_location) -> mem.Allocator_Error
  // Headers delete common for `http.server`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/headers.odin#L351)
  headers_delete_common :: proc(m: ^Headers, key: Common_Header, loc := #caller_location) -> (deleted_key, deleted_value: string)
  // Headers delete string for `http.server`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/headers.odin#L345)
  headers_delete_string :: proc(m: ^Headers, key: string, loc := #caller_location) -> (deleted_key, deleted_value: string)
  // Headers destroy for `http.server`. Delegates to `delete(m.spots, m.allocator)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/headers.odin#L46)
  headers_destroy :: proc(m: Headers)
  // Returns `_headers_entry_with_hash(m, common_header_string(key), _common_header_hash(key), loc)`.
  headers_entry_common :: proc(m: ^Headers, key: Common_Header, loc := #caller_location) -> (key_ptr, val_ptr: ^string, just_inserted: bool, err: mem.Allocator_Error)
  // Returns `_headers_entry_with_hash(m, key, _headers_hash_key(key), loc)`.
  headers_entry_string :: proc(m: ^Headers, key: string, loc := #caller_location) -> (key_ptr, val_ptr: ^string, just_inserted: bool, err: mem.Allocator_Error)

  // Advances `iter`, returning the next `(value, ok)` entry matching the iterator's key.
  headers_get_all_iter :: proc(iter: ^Headers_Get_All_Iterator) -> (value: string, ok: bool)
  // Headers get all iterator common for `http.server`. Usage: `http_server.headers_get_all_iterator_common(h, key)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/headers.odin#L180)
  headers_get_all_iterator_common :: proc(h: ^Headers, key: Common_Header) -> Headers_Get_All_Iterator
  // Headers get all iterator string for `http.server`. Usage: `http_server.headers_get_all_iterator_string(h, key)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/headers.odin#L172)
  headers_get_all_iterator_string :: proc(h: ^Headers, key: string) -> Headers_Get_All_Iterator
  // Headers get common for `http.server`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/headers.odin#L149)
  headers_get_common :: proc(m: Headers, key: Common_Header) -> (value: string, ok: bool)
  // Headers get string for `http.server`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/headers.odin#L142)
  headers_get_string :: proc(m: Headers, key: string) -> (value: string, ok: bool)
  // Headers has common for `http.server`. Usage: `http_server.headers_has_common(m, key)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/headers.odin#L232)
  headers_has_common :: proc(m: Headers, key: Common_Header) -> bool
  // Headers has string for `http.server`. Usage: `http_server.headers_has_string(m, key)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/headers.odin#L226)
  headers_has_string :: proc(m: Headers, key: string) -> bool
  // Headers has token common for `http.server`. When `len(token) == 0 || h.len == 0`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/headers.odin#L255)
  headers_has_token_common :: proc(h: ^Headers, key: Common_Header, token: string) -> bool
  // Headers has token string for `http.server`. When `len(token) == 0 || h.len == 0`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/headers.odin#L247)
  headers_has_token_string :: proc(h: ^Headers, key, token: string) -> bool

  // Iterates all `(key, value)` entries in `m` in unspecified order, including duplicate keys.
  headers_iter :: proc(m: ^Headers, state: ^int) -> (string, string, bool)
  // Returns `m.len`.
  headers_len :: proc(m: Headers) -> int
  // Returns `_headers_set_with_hash(m, common_header_string(key), value, _common_header_hash(key), loc)`.
  headers_set_common :: proc(m: ^Headers, key: Common_Header, value: string, loc := #caller_location) -> mem.Allocator_Error
  // Returns `_headers_set_with_hash(m, key, value, _headers_hash_key(key), loc)`.
  headers_set_string :: proc(m: ^Headers, key, value: string, loc := #caller_location) -> mem.Allocator_Error

  // Returns `true` if `key` is non-empty and consists solely of RFC 9110 `tchar` token characters.
  headers_valid_key :: proc(key: string) -> bool

  // Acquires the calling thread's `nbio` event loop, binds and starts listening on the configured endpoint (populating `s.endpoint`), and prepares `shutdown_async` without spawning worker threads yet.
  listen :: proc(s: ^Server) -> (err: Error)

  // Binds `s`, starts worker threads, and blocks serving requests until `shutdown` or `shutdown_async` is called (or a fatal event-loop error occurs), cleaning up all resources before returning.
  listen_and_serve :: proc(s: ^Server) -> Error

  // A middleware that logs requests.
  logged :: proc(ctx: ^Ctx, next: []Handler)
  // Method parse for `http.server`. When `_method_strings[r] == m`, returns `r, true`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/http.odin#L51)
  method_parse :: proc(m: string) -> (method: Method, ok: bool)
  // Method string for `http.server`. When `m < .Get || m > .Trace`, returns `""`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/http.odin#L45)
  method_string :: proc(m: Method) -> string
  // Middleware with data for `http.server`. Usage: `http_server.middleware_with_data(user_data, handle)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/handlers.odin#L81)
  middleware_with_data :: proc(user_data: rawptr, handle: Data_Middleware_Proc) -> Handler

  // Returns the `Mime_Type` for `s`, accepting a full file path (`"dir/app.js"`), a dotted extension (`.js`), or a bare extension (`"js"`), ASCII case-insensitively.
  mime_from_extension :: proc(s: string) -> (Mime_Type, bool)
  // Convert mime to content type.
  mime_to_content_type :: proc(m: Mime_Type) -> string

  // Returns the raw query string (everything after the first `'?'`) of the request target, or `""` if none.
  query :: proc(ctx: ^Ctx) -> string

  // Returns the `application/x-www-form-urlencoded`-decoded value (`+` -> `' '`, `%XX` -> byte) for the first query parameter on `ctx` whose decoded key matches `key`. Rejects malformed percent-escapes.
  query_get :: proc(ctx: ^Ctx, key: string, allocator := context.temp_allocator) -> (val: string, ok: bool)

  // Parses the decoded value of the first query parameter on `ctx` whose decoded key matches `key` as a boolean.
  query_get_bool :: proc(ctx: ^Ctx, key: string) -> (result: bool, ok: bool, set: bool)

  // Parses the decoded value of the first query parameter on `ctx` whose decoded key matches `key` as an integer (`base == 0` auto-detects `0x`/`0o`/`0b`). Returns `(0, false, false)` if absent, or `(result, ok, true)` when present.
  query_get_int :: proc(ctx: ^Ctx, key: string, base := 0) -> (result: int, ok: bool, set: bool)

  // Parses the decoded value of the first query parameter on `ctx` whose decoded key matches `key` as an unsigned integer (`base == 0` auto-detects `0x`/`0o`/`0b`). Returns `(0, false, false)` if absent, or `(result, ok, true)` when present.
  query_get_uint :: proc(ctx: ^Ctx, key: string, base := 0) -> (result: uint, ok: bool, set: bool)

  // Iterates `(key, value)` pairs in a raw query string (excluding any leading `'?'`), skipping empty `&` segments. Keys and values are returned raw (not percent-decoded).
  query_iter :: proc(query: ^string) -> (entry: Query_Entry, ok: bool)

  // Returns the raw query string (everything after the first `'?'`) of `url`, or `""` if none.
  query_of_url :: proc(url: string) -> string
  // Returns `_connection_of_context(ctx).remote`.
  remote_endpoint :: proc(ctx: ^Ctx) -> nbio.Endpoint

  // A request-line begins with a method token, followed by a single space (SP), the request-target, another single space (SP), the protocol version, and ends with CRLF.
  request_line_parse :: proc(s: string) -> (line: Request_Line, err: Request_Line_Error)

  // Overrides the limits applied to receiving the remaining request headers/body. The given pointer must live as long as the transaction.
  request_set_limits :: proc(req: ^Request, limits: ^Limits)

  // Finalizes the response. Call once per request after all `send` / `send_chunk` / `send_file` calls (or standalone to send just `res.status` and `res.headers`).
  respond :: proc(ctx: ^Ctx)

  // Sets `Content-Length`, sends `bytes` (if non-empty and allowed for the request/status), and finalizes the response.
  respond_bytes :: proc(ctx: ^Ctx, bytes: []byte)

  // Serves a static file from `target` (optionally relative to `dir`) for the already percent-decoded request `path` (such as `route_suffix(ctx)` from a wildcard route). Redirects bare-prefix (`""`) and directory paths without a trailing slash using `307 Temporary Redirect`. Symlinks inside `target` are followed.
  respond_dir :: proc(ctx: ^Ctx, target, path: string, dir := nbio.CWD)

  // Associates `file` with the current thread's `nbio` event loop, sets `Content-Type` from `os.name(file)` (if unset and recognized), and serves it via `respond_handle`.
  respond_file :: proc(ctx: ^Ctx, file: ^os.File) -> nbio.Association_Error

  // Responds with the given content, automatically setting `Content-Type` from `file`'s extension if not already set. Supports conditional GET (`If-None-Match` / `If-Modified-Since` -> `304 Not Modified`) and `Range` / `If-Range` requests (disable ranges with `Accept-Ranges: none`, or pre-set `ETag` / `Last-Modified` before calling). Useful when serving files embedded at compile time with `#load(path)`.
  respond_file_content :: proc(ctx: ^Ctx, file: string, content: []byte)

  // Asynchronously opens `file` (relative to `dir`), detects `Content-Type` from its extension if unset, and serves it with conditional GET (`If-None-Match` / `If-Modified-Since` -> `304 Not Modified`) and `Range` / `If-Range` support (closing the opened handle automatically via `response_defer`).
  respond_file_path :: proc(ctx: ^Ctx, file: string, dir := nbio.CWD)

  // Serves an already-open `nbio.Handle`, supporting conditional GET (`If-None-Match` / `If-Modified-Since` -> `304 Not Modified`) and `Range` / `If-Range` requests, responding with `404 Not Found` if stat fails or the handle is not a regular file.
  respond_handle :: proc(ctx: ^Ctx, file: nbio.Handle)

  // Sets `Content-Type: text/html; charset=utf-8` (if unset) and responds with `html` via `respond_bytes`. `html` must outlive the async send (do not pass stack buffers or prematurely freed memory).
  respond_html :: proc(ctx: ^Ctx, html: string)

  // Marshals `v` as JSON into the transaction arena and sends the response with `Content-Type: application/json` (if unset). Buffering the serialized JSON sets an exact `Content-Length` and returns any marshal error before headers are sent. For custom streaming or incremental formatting without buffering the whole payload, write into a reusable `strings.Builder` (or buffer) and emit chunks with `send_chunk(..., on_sent)`, or build into `transaction_allocator` with `strings.to_writer` and finish with `respond_bytes`.
  respond_json :: proc(ctx: ^Ctx, v: any, opt: json.Marshal_Options = {}, loc := #caller_location) -> json.Marshal_Error

  // Sets `Content-Type: text/plain; charset=utf-8` (if unset) and responds with `text` via `respond_bytes`. `text` must outlive the async send (do not pass stack buffers or prematurely freed memory).
  respond_plain :: proc(ctx: ^Ctx, text: string)

  // Returns the outgoing response `Content-Length` from `res.headers` or the fast-path field set by `set_content_length_header` / `respond_*`.
  response_content_length :: proc(ctx: ^Ctx) -> (int, bool)

  // Returns the outgoing response `Content-Type` from `res.headers` or the fast-path field set by `respond_plain`, `respond_html`, `respond_json`, or file-serving procedures.
  response_content_type :: proc(ctx: ^Ctx) -> (string, bool)
  // Response defer proc for `http.server`. Usage: `http_server.response_defer_proc(ctx, deferred)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/server.odin#L424)
  response_defer_proc :: proc(ctx: ^Ctx, deferred: proc(ctx: ^Ctx)) -> runtime.Allocator_Error
  // Response defer with data for `http.server`. Usage: `http_server.response_defer_with_data(ctx, data, deferred, data)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/server.odin#L436)
  response_defer_with_data :: proc(ctx: ^Ctx, data: $T, deferred: proc(ctx: ^Ctx, data: T)) -> runtime.Allocator_Error

  // Overrides the limits applied to sending the response. The given pointer must live as long as the transaction.
  response_set_limits :: proc(res: ^Response, limits: ^Limits)

  // Registers a fallback route matching any HTTP method after method-specific routes. Useful for catch-alls and mounting sub-routers.
  route_all :: proc(r: ^Router, pattern: string, handlers: ..Handler, loc := #caller_location)

  // Registers a `CONNECT` route for `pattern`.
  route_connect :: proc(r: ^Router, pattern: string, handlers: ..Handler, loc := #caller_location)

  // Registers a `DELETE` route for `pattern`.
  route_delete :: proc(r: ^Router, pattern: string, handlers: ..Handler, loc := #caller_location)

  // Registers a `GET` route for `pattern`.
  route_get :: proc(r: ^Router, pattern: string, handlers: ..Handler, loc := #caller_location)

  // Registers a `HEAD` route for `pattern`, overriding the `HEAD` -> `GET` fallback.
  route_head :: proc(r: ^Router, pattern: string, handlers: ..Handler, loc := #caller_location)

  // Registers an `OPTIONS` route for `pattern`.
  route_options :: proc(r: ^Router, pattern: string, handlers: ..Handler, loc := #caller_location)
  // Returns `route_param_from_params(route_params(ctx), name)`.
  route_param_from_ctx :: proc(ctx: ^Ctx, name: string) -> string
  // Route param from params for `http.server`. When `param.name == name`, returns `param.value`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/router.odin#L224)
  route_param_from_params :: proc(params: []Route_Param, name: string) -> string
  // Returns `route_param_int_from_params(route_params(ctx), name)`.
  route_param_int_from_ctx :: proc(ctx: ^Ctx, name: string) -> (value: int, ok: bool)
  // Returns `parse_int(route_param(params, name))`.
  route_param_int_from_params :: proc(params: []Route_Param, name: string) -> (value: int, ok: bool)

  // Returns all captured `:param` values in path order, or `nil` outside a `Router`.
  route_params :: proc(ctx: ^Ctx) -> (params: []Route_Param)

  // Registers a `PATCH` route for `pattern`.
  route_patch :: proc(r: ^Router, pattern: string, handlers: ..Handler, loc := #caller_location)

  // Registers a `POST` route for `pattern`.
  route_post :: proc(r: ^Router, pattern: string, handlers: ..Handler, loc := #caller_location)

  // Registers a `PUT` route for `pattern`.
  route_put :: proc(r: ^Router, pattern: string, handlers: ..Handler, loc := #caller_location)

  // Returns the percent-decoded path remainder matched by a prefix wildcard (including its leading `'/'`, e.g. `"/a/b"` or `"/"`), or `""` for non-wildcard routes or outside a `Router`.
  route_suffix :: proc(ctx: ^Ctx) -> string

  // Returns the full percent-decoded request path without the query string.
  route_target :: proc(ctx: ^Ctx) -> string

  // Registers a `TRACE` route for `pattern`.
  route_trace :: proc(r: ^Router, pattern: string, handlers: ..Handler, loc := #caller_location)

  // Wraps `router` in a `Handler`. `router` must outlive the returned `Handler`.
  router :: proc(router: ^Router) -> Handler

  // Frees memory allocated by `r`.
  router_destroy :: proc(r: Router)

  // Creates a `Router` using `allocator` for all route trie allocations. Zero-initialized `Router` values default to `context.allocator` on first registration.
  router_make :: proc(allocator := context.allocator) -> Router

  // Scans between `1` and `n` available bytes backed by `transaction_arena` and invokes `cb`.
  scan_at_most :: proc(s: ^Scanner, n: int, cb: Scan_Cb)

  // Scans exactly `n` bytes backed by `transaction_arena` (valid for the request lifetime) and invokes `cb`.
  scan_bytes :: proc(s: ^Scanner, n: int, cb: Scan_Cb)

  // Scans a `\r\n`-terminated line (excluding the trailing `\r\n`) backed by `transaction_arena` and invokes `cb`.
  scan_line :: proc(s: ^Scanner, cb: Scan_Cb)

  // Scans between `1` and `n` available bytes backed by `temp_arena` and invokes `cb`.
  scan_temp_at_most :: proc(s: ^Scanner, n: int, cb: Scan_Cb)

  // Scans exactly `n` bytes backed by `temp_arena` (reclaimed on `free_all(context.temp_allocator)` or response end) and invokes `cb`.
  scan_temp_bytes :: proc(s: ^Scanner, n: int, cb: Scan_Cb)

  // Scans a `\r\n`-terminated line (excluding the trailing `\r\n`) backed by `temp_arena` and invokes `cb`.
  scan_temp_line :: proc(s: ^Scanner, cb: Scan_Cb)

  // Asynchronously sends `bufs` to the client without finalizing the response (call `respond(ctx)` when done).
  send :: proc(ctx: ^Ctx, bufs: [][]byte, on_sent: Send_Callback = nil)

  // Streams HTTP/1.1 `Transfer-Encoding: chunked` body data.
  send_chunk :: proc(ctx: ^Ctx, bufs: [][]byte, on_sent: Send_Callback = nil)

  // Streams `nbytes` from `file` starting at `offset` zero-copy, flushing the response heading first if not yet sent.
  send_file :: proc(ctx: ^Ctx, file: nbio.Handle, offset: int = 0, nbytes: int = SEND_ENTIRE_FILE, on_sent: Send_Callback = nil)

  // Flushes the response status line and headers without sending a body or finalizing the response.
  send_heading :: proc(ctx: ^Ctx, on_sent: Send_Callback = nil)

  // Spawns the server's worker threads and serves requests on `s` until `shutdown` or `shutdown_async` is called (or a fatal event-loop error occurs).
  serve :: proc(s: ^Server, socket: nbio.TCP_Socket = {}) -> (err: Serve_Error)

  // Cleans up all resources owned by `s` (worker threads, connection pools, arenas, listener socket created by `listen`, and event-loop reference).
  server_destroy :: proc(s: ^Server)

  // Initializes a `Server` with `opts` and `allocator`, applying default limits (`DEFAULT_*_LIMITS` and `DEFAULT_MAX_HEADERS`) for zero-valued options without binding a socket or spawning threads yet.
  server_make :: proc(opts: Options, allocator := context.allocator) -> Server

  // Sets the response `Content-Length` header value directly without allocating in `res.headers`.
  set_content_length_header :: proc(ctx: ^Ctx, length: int, loc := #caller_location)

  // Sets the `Content-Range` response header for `size` total bytes.
  set_content_range_header :: proc(ctx: ^Ctx, range: Maybe([2]int), size: int, loc := #caller_location) -> (err: mem.Allocator_Error)

  // Appends a `Set-Cookie` response header formatted from `c` onto `transaction_allocator(ctx)`.
  set_cookie :: proc(ctx: ^Ctx, c: Cookie, loc := #caller_location) -> Set_Cookie_Error
  // Set header common for `http_server`. Returns `headers_set(&ctx.res.headers, key, value, loc)`.
  set_header_common :: proc(ctx: ^Ctx, key: Common_Header, value: string, loc := #caller_location) -> mem.Allocator_Error
  // Set header string for `http_server`. Returns `headers_set(&ctx.res.headers, key, value, loc)`.
  set_header_string :: proc(ctx: ^Ctx, key, value: string, loc := #caller_location) -> mem.Allocator_Error

  // Initiates a graceful shutdown of `s`: stops accepting new connections, closes idle keep-alive connections immediately, drains in-flight requests, and runs each server thread's `thread_deinitializer` before `serve` / `listen_and_serve` returns.
  shutdown :: proc(s: ^Server)

  // Contextless, async-signal-safe version of `shutdown`.
  shutdown_async :: proc(s: ^Server) -> bool
  // Split at most for `http.server`. Usage: `http_server.split_at_most(n)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/scanner.odin#L311)
  split_at_most :: proc(n: int) -> Scan_Splitter
  // Split line for `http.server`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/scanner.odin#L341)
  split_line :: proc() -> Scan_Splitter
  // Split n for `http.server`. Usage: `http_server.split_n(n)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/scanner.odin#L296)
  split_n :: proc(n: int) -> Scan_Splitter
  // Returns `s >= Status(400) && s < Status(500)`.
  status_is_client_error :: proc(s: Status) -> bool
  // Returns `s >= Status(100) && s < Status(200)`.
  status_is_informational :: proc(s: Status) -> bool
  // Returns `s >= Status(300) && s < Status(400)`.
  status_is_redirect :: proc(s: Status) -> bool
  // Returns `s >= Status(500) && s < Status(600)`.
  status_is_server_error :: proc(s: Status) -> bool
  // Returns `s >= Status(200) && s < Status(300)`.
  status_is_success :: proc(s: Status) -> bool
  // Status string for `http.server`. Usage: `http_server.status_string(s)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/http/server/http.odin#L251)
  status_string :: proc(s: Status) -> string
  // Returns `arena_allocator(&c.temp_arena)`.
  temp_allocator_from_connection :: proc(c: ^Connection) -> runtime.Allocator
  // Returns `temp_allocator_from_connection(_connection_of_context(ctx))`.
  temp_allocator_from_ctx :: proc(ctx: ^Ctx) -> runtime.Allocator
  // Returns `_arena_allocator(&c.transaction_arena, false)`.
  transaction_allocator_from_connection :: proc(c: ^Connection) -> runtime.Allocator
  // Returns `transaction_allocator_from_connection(_connection_of_context(ctx))`.
  transaction_allocator_from_ctx :: proc(ctx: ^Ctx) -> runtime.Allocator

  // Decodes an `application/x-www-form-urlencoded` key or value (`+` -> `' '`, `%XX` -> byte). Rejects malformed percent-escapes.
  url_encoded_decode :: proc(s: string, allocator := context.temp_allocator) -> (decoded: string, ok: bool)

  // Parses an HTTP version string according to RFC 9112, section 2.3 ("HTTP/" DIGIT "." DIGIT).
  version_parse :: proc(s: string) -> (version: Version, ok: bool)

  // Returns `true` if the request expects a response body (`false` for `HEAD`).
  wants_body :: proc(ctx: ^Ctx) -> bool

  // Writes a human-readable overview of registered routes to `w`.
  write_routes :: proc(w: io.Writer, r: Router)
