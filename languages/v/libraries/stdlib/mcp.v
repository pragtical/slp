// Use `import mcp` for mcp support. The module provides `LogLevel`, `SessionTransport`, `audio_content` and `audio_content_with_annotations`.
module mcp
  // Empty constant used by `mcp`. Refer to the named constant so the value follows the selected target.
  pub const empty
  // Empty object constant used by `mcp`. Refer to the named constant so the value follows the selected target.
  pub const empty_object
  // Header mismatch constant used by `mcp`. Refer to the named constant so the value follows the selected target.
  pub const header_mismatch
  // Internal error constant used by `mcp`. Refer to the named constant so the value follows the selected target.
  pub const internal_error
  // Invalid params constant used by `mcp`. Refer to the named constant so the value follows the selected target.
  pub const invalid_params
  // Invalid request constant used by `mcp`. Refer to the named constant so the value follows the selected target.
  pub const invalid_request
  // Jsonrpc version in `mcp`, defined as `'2.0'`.
  pub const jsonrpc_version
  // Latest protocol version in `mcp`, defined as `protocol_version_2026_07_28`.
  pub const latest_protocol_version
  // Method not found constant used by `mcp`. Refer to the named constant so the value follows the selected target.
  pub const method_not_found
  // Missing required client capability constant used by `mcp`. Refer to the named constant so the value follows the selected target.
  pub const missing_required_client_capability
  // Null constant used by `mcp`. Refer to the named constant so the value follows the selected target.
  pub const null
  // Parse error constant used by `mcp`. Refer to the named constant so the value follows the selected target.
  pub const parse_error

  // protocol_version is the revision a server speaks by default. It stays on
  // 2025-11-25 so clients that never negotiate keep the current wire behaviour.
  pub const protocol_version

  // protocol_version_2025_11_25 and protocol_version_2026_07_28 name the
  // revisions a server can speak; latest_protocol_version is the newest one.
  // The 2025-11-25 constant aliases protocol_version so the default and the
  // named revision can never drift apart.
  pub const protocol_version_2025_11_25
  // Protocol version 2026 07 28 in `mcp`, defined as `'2026-07-28'`.
  pub const protocol_version_2026_07_28
  // Resource not found constant used by `mcp`. Refer to the named constant so the value follows the selected target.
  pub const resource_not_found
  // Server not initialized constant used by `mcp`. Refer to the named constant so the value follows the selected target.
  pub const server_not_initialized
  // Unsupported protocol version constant used by `mcp`. Refer to the named constant so the value follows the selected target.
  pub const unsupported_protocol_version
  // URL elicitation required constant used by `mcp`. Refer to the named constant so the value follows the selected target.
  pub const url_elicitation_required

  // LogLevel is the RFC 5424 severity used by `notifications/message`.
  pub enum LogLevel

  // SessionTransport identifies how an MCP session is connected.
  pub enum SessionTransport

  // close releases the underlying transport.
  pub fn (s Client) close()

  // initialize starts the MCP initialization handshake using the client's config.
  pub fn (s Client) initialize() !InitializeResult

  // initialize_with starts the MCP initialization handshake using typed capabilities.
  pub fn (s Client) initialize_with(capabilities X, client_info Implementation) !InitializeResult

  // is_stateless_2026 reports whether this client speaks the sessionless
  // 2026-07-28 protocol rather than the 2025-11-25 handshake.
  pub fn (s Client) is_stateless_2026() bool

  // listen subscribes to notifications and returns the subset the server
  // acknowledged. A 2026-07-28 client only: the notifications themselves are
  // queued for `take_notifications`, tagged with the subscription id. It returns
  // after the matching acknowledgment without waiting for a live stdio subscription to end.
  pub fn (s Client) listen(filter P) !SubscriptionFilter

  // notify sends a method notification with a typed params payload.
  pub fn (s Client) notify(method string, params P) !

  // request sends a method call and decodes its result into `Result`.
  pub fn (s Client) request(method string, params P) !R

  // request_message sends a method call and returns the raw MCP response.
  pub fn (s Client) request_message(method string, params P) !Response

  // send_notification sends a typed notification message.
  pub fn (s Client) send_notification(notification Notification) !

  // send_request sends a typed request and waits for its response.
  pub fn (s Client) send_request(request Request) !Response

  // take_notifications drains notifications queued while waiting for responses.
  pub fn (s Client) take_notifications() []Notification

  // take_requests drains server initiated requests queued while waiting for responses.
  pub fn (s Client) take_requests() []Request

  // is_cancelled reports whether the client has sent `notifications/cancelled`
  // for this request. Handlers should poll this for cooperative cancellation.
  pub fn (s Context) is_cancelled() bool

  // list_roots asks the client of this context's session for its roots, as
  // `Server.list_roots` does. It blocks until the answer comes, so on stdio call
  // it from another thread, e.g. `spawn` it from a `NotificationHandler`.
  pub fn (s Context) list_roots(timeout time.Duration) !ListRootsResult

  // notify_progress sends `notifications/progress` for this request when the
  // client included a `_meta.progressToken`. `total` and `message` are optional
  // (pass 0 / '' to omit).
  pub fn (s Context) notify_progress(progress f64, total f64, message string)

  // require_elicit signals that this request cannot finish without an
  // elicitation answer. The dispatcher turns it into an InputRequiredResult and
  // re-invokes the handler when the client retries, so a handler pairs it with
  // `take_elicit_result` for the take-or-require pattern.
  pub fn (s Context) require_elicit(key string, params ElicitParams) InputRequired

  // require_input builds the InputRequired sentinel for one embedded request
  // object, echoing any `requestState` the client already sent.
  pub fn (s Context) require_input(key string, method string, params_json string) InputRequired

  // require_roots signals that this request cannot finish without the client's
  // roots. Pair it with `take_roots_result`.
  pub fn (s Context) require_roots(key string) InputRequired

  // require_sampling signals that this request cannot finish without a sampling
  // answer. Pair it with `take_sampling_result`.
  pub fn (s Context) require_sampling(key string, params CreateMessageParams) InputRequired

  // take_elicit_result returns the elicitation answer the client supplied for
  // `key`, if this request already carries one.
  pub fn (s Context) take_elicit_result(key string) ?ElicitResult

  // take_input_response returns the raw JSON result the client supplied for
  // `key`, or none when this request has not been retried with that answer yet.
  pub fn (s Context) take_input_response(key string) ?string

  // take_roots_result returns the roots answer the client supplied for `key`, if
  // this request already carries one.
  pub fn (s Context) take_roots_result(key string) ?ListRootsResult

  // take_sampling_result returns the sampling answer the client supplied for
  // `key`, if this request already carries one.
  pub fn (s Context) take_sampling_result(key string) ?CreateMessageResult

  // str returns the empty string.
  pub fn (s Empty) str() string

  // str returns the JSON empty object literal.
  pub fn (s EmptyObject) str() string

  // str returns the wire string for a log level (lowercase per spec).
  pub fn (s LogLevel) str() string

  // decode_params decodes the raw notification params into `T`.
  pub fn (s Notification) decode_params() !T

  // encode serializes the notification to JSON.
  pub fn (s Notification) encode() string

  // str returns the JSON `null` literal.
  pub fn (s Null) str() string

  // decode_params decodes the raw request params into `T`.
  pub fn (s Request) decode_params() !T

  // encode serializes the request to JSON.
  pub fn (s Request) encode() string

  // decode_result decodes the response result into `T`.
  pub fn (s Response) decode_result() !T

  // encode serializes the response to JSON.
  pub fn (s Response) encode() string

  // code returns the JSON-RPC error code.
  pub fn (s ResponseError) code() int

  // err casts the response error to `IError`.
  pub fn (s ResponseError) err() IError

  // msg returns the JSON-RPC error message.
  pub fn (s ResponseError) msg() string

  // add_completion registers a completion handler for one argument of a prompt
  // or resource template. `argument` is the argument name being completed.
  pub fn (s Server) add_completion(ref CompletionRef, argument string, handler CompletionHandler) !

  // add_prompt registers a prompt and its handler.
  pub fn (s Server) add_prompt(prompt Prompt, handler PromptHandler) !

  // add_resource registers a concrete resource and its read handler.
  pub fn (s Server) add_resource(resource Resource, handler ResourceHandler) !

  // add_resource_template registers a resource template exposed by `resources/templates/list`.
  pub fn (s Server) add_resource_template(template ResourceTemplate) !

  // add_tool registers a tool and its handler.
  pub fn (s Server) add_tool(tool Tool, handler ToolHandler) !

  // close stops the HTTP server if it is running.
  pub fn (s Server) close()

  // elicit issues `elicitation/create` and waits for the user-supplied content.
  pub fn (s Server) elicit(session_id string, params ElicitParams, timeout time.Duration) !ElicitResult

  // handle_http_request serves one MCP request received by a host HTTP server,
  // letting an existing server own the port instead of `serve_http`.
  pub fn (s Server) handle_http_request(req http.Request) http.Response

  // http_handler returns an `http.Handler` that serves MCP requests, so the
  // endpoint can be mounted on an existing `http.Server` that owns the port.
  // The request URL must match `ServerConfig.http_path`, the same as it must
  // when `serve_http` owns the listener. `close()` only stops a listener started
  // by `serve_http`, so it has no effect on a mounted handler.
  pub fn (s Server) http_handler() http.Handler

  // list_roots issues `roots/list` to the session and waits for the response.
  pub fn (s Server) list_roots(session_id string, timeout time.Duration) !ListRootsResult

  // notify_elicitation_complete emits a `notifications/elicitation/complete`
  // notification for the session that initiated a URL-mode elicitation. Pass
  // the same `elicitation_id` that was supplied to `elicit()` so the client
  // can correlate the out-of-band interaction with its pending request.
  pub fn (s Server) notify_elicitation_complete(session_id string, elicitation_id string)

  // notify_log emits a `notifications/message` payload at `level` filtered per
  // session by the most recent `logging/setLevel` call, or - for the 2026-07-28
  // stateless sessions - by the `logLevel` the request asked for in its `_meta`.
  // A stateless request that did not ask for logs gets none. `data_json` MUST be
  // a valid JSON value (object preferred per spec). `logger` is optional.
  pub fn (s Server) notify_log(level LogLevel, logger string, data_json string)

  // notify_prompts_list_changed broadcasts the prompt catalog change notification.
  pub fn (s Server) notify_prompts_list_changed()

  // notify_resource_updated emits notifications/resources/updated to every
  // session that has subscribed to `uri`.
  pub fn (s Server) notify_resource_updated(uri string)

  // notify_resources_list_changed broadcasts the resource catalog change notification.
  pub fn (s Server) notify_resources_list_changed()

  // notify_tools_list_changed broadcasts the tool catalog change notification.
  pub fn (s Server) notify_tools_list_changed()

  // sample issues `sampling/createMessage` and waits for the LLM result.
  pub fn (s Server) sample(session_id string, params CreateMessageParams, timeout time.Duration) !CreateMessageResult

  // serve_http starts serving MCP over a single HTTP endpoint.
  pub fn (s Server) serve_http(addr string) !

  // serve_stdio starts serving MCP messages over stdio using newline framing.
  // The newline framing of stdio messages is unchanged by 2026-07-28 - that
  // revision removes sessions, not the transport - so the same rule still holds:
  // messages are delimited by newlines and MUST NOT contain embedded newlines. We
  // bypass libc stdio buffering on the way in (raw `read()` on fd 0) and flush
  // stdout after every frame on the way out, so peers behind a pipe see responses
  // immediately and the server reacts to each line as soon as it arrives. This is
  // also the only transport that can push notifications for a live
  // `subscriptions/listen` stream.
  pub fn (s Server) serve_stdio() !

  // wait_till_running waits until the HTTP server transitions to the running state.
  pub fn (s Server) wait_till_running(params http.WaitTillRunningParams) !int

  // audio_content creates a raw MCP audio content block. `data` must be the
  // base64-encoded payload and `mime_type` the IANA media type (e.g. `audio/wav`).
  pub fn audio_content(data string, mime_type string) string

  // audio_content_with_annotations behaves like `audio_content` but attaches
  // the provided `annotations` to the block.
  pub fn audio_content_with_annotations(data string, mime_type string, annotations Annotations) string

  // connect creates an MCP client for a streamable HTTP endpoint.
  pub fn connect(url string) !Client

  // connect_2026 creates a sessionless 2026-07-28 client for a streamable HTTP
  // endpoint. It never runs the initialize handshake.
  pub fn connect_2026(url string, config ClientConfig) !Client

  // connect_http creates an MCP client for a streamable HTTP endpoint.
  pub fn connect_http(url string, config ClientConfig) !Client

  // connect_stdio creates an MCP client that talks to a local stdio server process.
  pub fn connect_stdio(command string, args []string, config ClientConfig) !Client

  // decode_notification decodes a JSON payload into an MCP notification.
  pub fn decode_notification(raw string) !Notification

  // decode_request decodes a JSON payload into an MCP request.
  pub fn decode_request(raw string) !Request

  // decode_response decodes a JSON payload into an MCP response.
  pub fn decode_response(raw string) !Response

  // embedded_blob_resource creates an embedded MCP binary resource content
  // block. `blob` must be the base64-encoded payload.
  pub fn embedded_blob_resource(uri string, mime_type string, blob string) string

  // embedded_blob_resource_with_annotations behaves like `embedded_blob_resource`
  // but attaches the provided `annotations` to the outer `EmbeddedResource`.
  pub fn embedded_blob_resource_with_annotations(uri string, mime_type string, blob string, annotations Annotations) string

  // embedded_text_resource creates an embedded MCP text resource content block.
  pub fn embedded_text_resource(uri string, mime_type string, text string) string

  // embedded_text_resource_with_annotations behaves like `embedded_text_resource`
  // but attaches the provided `annotations` to the outer `EmbeddedResource`.
  pub fn embedded_text_resource_with_annotations(uri string, mime_type string, text string, annotations Annotations) string

  // image_content creates a raw MCP image content block. `data` must be the
  // base64-encoded payload and `mime_type` the IANA media type (e.g. `image/png`).
  pub fn image_content(data string, mime_type string) string

  // image_content_with_annotations behaves like `image_content` but attaches
  // the provided `annotations` to the block.
  pub fn image_content_with_annotations(data string, mime_type string, annotations Annotations) string

  // new_client constructs an MCP client on top of a custom transport.
  pub fn new_client(transport Transport, config ClientConfig) Client

  // new_notification constructs an MCP notification with a typed params payload.
  pub fn new_notification(method string, params P) Notification

  // new_request constructs an MCP request with a typed id and params payload.
  pub fn new_request(id I, method string, params P) Request

  // new_response constructs an MCP response with a typed id and result payload.
  pub fn new_response(id I, result R, err ResponseError) Response

  // new_server constructs a new MCP server.
  pub fn new_server(config ServerConfig) Server

  // parse_log_level decodes the wire string for a log level.
  pub fn parse_log_level(value string) ?LogLevel

  // prompt_text_message creates a prompt message with text content.
  pub fn prompt_text_message(role string, text string) PromptMessage

  // resource_link_content creates a raw MCP `resource_link` content block from
  // a `Resource` description. The block carries the resource's metadata —
  // including any `annotations` set on the resource — so the host can render
  // or read it later.
  pub fn resource_link_content(resource Resource) string

  // subscription_id_of returns the reserved subscriptionId `_meta` value of a
  // notification that arrived on a listen stream. String IDs are decoded, and
  // numeric IDs are returned as text for display.
  pub fn subscription_id_of(notification Notification) ?string

  // text_content creates a raw MCP text content item.
  pub fn text_content(text string) string

  // text_content_with_annotations behaves like `text_content` but attaches the
  // provided `annotations` (audience, priority, lastModified) to the block.
  pub fn text_content_with_annotations(text string, annotations Annotations) string

  // tool_text_result wraps plain text in an MCP tool result.
  pub fn tool_text_result(text string) ToolResult

  // Transport is the boundary between MCP messages and the wire format.
  pub interface Transport

  // Annotations are the optional rendering hints attached to resources, resource
  // templates and content blocks. `audience` is a list of MCP `Role` values
  // (e.g. `'user'`, `'assistant'`); `priority` is in the `[0.0, 1.0]` range with
  // higher meaning more important; `last_modified` is an ISO 8601 timestamp.
  pub struct Annotations {
  pub:
    // Audience in the `Annotations` payload exchanged between an MCP client and server. Iterate over `obj.audience` or inspect `obj.audience.len` before indexing.
    audience []string
    // Timestamp of the most recent content change reported by the storage service. Pass to `mcp.audio_content_with_annotations()` and `mcp.embedded_blob_resource_with_annotations()`.
    last_modified string
    // Priority in the `Annotations` payload exchanged between an MCP client and server. Example initializer: `priority: 0.8`.
    priority ?f64
  }
  // Represents client in `mcp`. Returned by `mcp.connect()` and `mcp.connect_2026()`.
  pub struct Client {
  }
  // Options for client in `mcp`. Pass to `mcp.connect_2026()` and `mcp.connect_http()`.
  pub struct ClientConfig {
  pub:
    // Set capabilities when constructing `ClientConfig`. Defaults to `'{}'`.
    capabilities string
    // Set client info when constructing `ClientConfig`. Pass to `mcp.connect_2026()` and `mcp.connect_http()`.
    client_info Implementation

    // elicitation_handler answers an `elicitation/create` request embedded in a
    // 2026-07-28 MRTR result. It takes the raw params and returns the raw JSON
    // of an ElicitResult.
    elicitation_handler ?fn (string) string
    // Set headers when constructing `ClientConfig`. Look up individual entries by key or iterate over key-value pairs.
    headers map[string]string

    // log_level, when set, is sent as the reserved `_meta` logLevel key of
    // every 2026-07-28 request, which is what opts that request into log
    // notifications.
    log_level string
    // Version identifier used to decide which message fields and features both peers can understand. Defaults to `protocol_version`.
    protocol_version string

    // roots_handler answers a `roots/list` request embedded in a 2026-07-28
    // MRTR result. It returns the raw JSON of a ListRootsResult.
    roots_handler ?fn () string

    // sampling_handler answers a `sampling/createMessage` request embedded in a
    // 2026-07-28 MRTR result. It takes the raw params and returns the raw JSON
    // of a CreateMessageResult.
    sampling_handler ?fn (string) string

    // stateless_2026 selects the sessionless 2026-07-28 client: no initialize
    // handshake, every request carries its version in `_meta`, and the HTTP
    // transport adds the `MCP-Protocol-Version`, `Mcp-Method` and `Mcp-Name`
    // headers. It is also implied by asking for the 2026-07-28 revision.
    stateless_2026 bool

    // supported_versions is the fallback order used when a 2026-07-28 server
    // rejects the requested revision with UnsupportedProtocolVersionError.
    supported_versions []string
  }

  // CompletionRef identifies the prompt or resource template a completion
  // targets. Prompt refs set `name`; resource refs set `uri`.
  pub struct CompletionRef {
  pub:
    // Name identifying the `CompletionRef` entry in `mcp`. Pass to `mcp.Server.add_completion()`.
    name string

    // 'ref/prompt' or 'ref/resource'
    ref_type string
    // URI in the `CompletionRef` payload exchanged between an MCP client and server. Pass to `mcp.Server.add_completion()`.
    uri string
  }

  // CompletionResult is the payload returned by `completion/complete`.
  pub struct CompletionResult {
  pub:
    // Has more in the `CompletionResult` payload exchanged between an MCP client and server. Example initializer: `has_more: false`.
    has_more ?bool
    // Total in the `CompletionResult` payload exchanged between an MCP client and server. Example initializer: `total: 2`.
    total ?int
    // Values in the `CompletionResult` payload exchanged between an MCP client and server. Iterate over `obj.values` or inspect `obj.values.len` before indexing.
    values []string
  }

  // Context provides request-scoped server metadata to handlers.
  pub struct Context {
  pub:
    // Client capabilities in the `Context` payload exchanged between an MCP client and server. Context provides request-scoped server metadata to handlers.
    client_capabilities string
    // Client info in the `Context` payload exchanged between an MCP client and server. Context provides request-scoped server metadata to handlers.
    client_info Implementation

    // input_responses carries the `params.inputResponses` of a 2026-07-28 MRTR
    // retry: the key a `require_*` helper asked for, mapped to the raw JSON
    // result the client returned. Empty on the first attempt.
    input_responses map[string]string
    // Method in the `Context` payload exchanged between an MCP client and server. Context provides request-scoped server metadata to handlers.
    method string
    // Progress token in the `Context` payload exchanged between an MCP client and server. Used by `notify_progress()`.
    progress_token string
    // Version identifier used to decide which message fields and features both peers can understand.
    protocol_version string
    // Identifier that correlates a request with the corresponding reply or diagnostic message. Used by `is_cancelled()`.
    request_id string

    // request_state echoes the opaque `params.requestState` of the retry so a
    // handler can hand it straight back to the client.
    request_state string
    // Selects the session to which subsequent messages belong. Its scope is limited to the provider that issued it. Used by `is_cancelled()` and `notify_progress()`.
    session_id string
    // Transport in the `Context` payload exchanged between an MCP client and server. Context provides request-scoped server metadata to handlers.
    transport SessionTransport
  }

  // CreateMessageParams are the typed parameters for sampling/createMessage.
  pub struct CreateMessageParams {
  pub:
    // Set include context when constructing `CreateMessageParams`. Pass to `mcp.Context.require_sampling()` and `mcp.Server.sample()`.
    include_context string
    // Set maximum tokens when constructing `CreateMessageParams`. Pass to `mcp.Context.require_sampling()` and `mcp.Server.sample()`.
    max_tokens int
    // Set messages when constructing `CreateMessageParams`. Iterate over `obj.messages` or inspect `obj.messages.len` before indexing.
    messages []SamplingMessage
    // Set metadata when constructing `CreateMessageParams`. Pass to `mcp.Context.require_sampling()` and `mcp.Server.sample()`.
    metadata string
    // Set model preferences when constructing `CreateMessageParams`. Pass to `mcp.Context.require_sampling()` and `mcp.Server.sample()`.
    model_preferences ModelPreferences
    // Set stop sequences when constructing `CreateMessageParams`. Iterate over `obj.stop_sequences` or inspect `obj.stop_sequences.len` before indexing.
    stop_sequences []string
    // Set system prompt when constructing `CreateMessageParams`. Pass to `mcp.Context.require_sampling()` and `mcp.Server.sample()`.
    system_prompt string
    // Set temperature when constructing `CreateMessageParams`. Pass to `mcp.Context.require_sampling()` and `mcp.Server.sample()`.
    temperature f64
    // Set tool choice when constructing `CreateMessageParams`. Pass to `mcp.Context.require_sampling()` and `mcp.Server.sample()`.
    tool_choice ToolChoice
    // Set tools when constructing `CreateMessageParams`. Iterate over `obj.tools` or inspect `obj.tools.len` before indexing.
    tools []Tool
  }

  // CreateMessageResult is the typed payload returned by the client.
  pub struct CreateMessageResult {
  pub:
    // Content in the `CreateMessageResult` payload exchanged between an MCP client and server. Returned by `mcp.Context.take_sampling_result()` and `mcp.Server.sample()`.
    content string
    // Model in the `CreateMessageResult` payload exchanged between an MCP client and server. Returned by `mcp.Context.take_sampling_result()` and `mcp.Server.sample()`.
    model string
    // Role in the `CreateMessageResult` payload exchanged between an MCP client and server. Returned by `mcp.Context.take_sampling_result()` and `mcp.Server.sample()`.
    role string
    // Stop reason in the `CreateMessageResult` payload exchanged between an MCP client and server. Returned by `mcp.Context.take_sampling_result()` and `mcp.Server.sample()`.
    stop_reason string
  }

  // DiscoverResult is what `server/discover` answers with: the revisions the
  // server speaks and the capabilities it offers.
  pub struct DiscoverResult {
  pub:
    // Cache scope in the `DiscoverResult` payload exchanged between an MCP client and server. DiscoverResult is what `server/discover` answers with: the revisions the server speaks and the capabilities it offers.
    cache_scope string
    // Capabilities in the `DiscoverResult` payload exchanged between an MCP client and server. DiscoverResult is what `server/discover` answers with: the revisions the server speaks and the capabilities it offers.
    capabilities string
    // Instructions in the `DiscoverResult` payload exchanged between an MCP client and server. DiscoverResult is what `server/discover` answers with: the revisions the server speaks and the capabilities it offers.
    instructions string
    // Result type in the `DiscoverResult` payload exchanged between an MCP client and server. DiscoverResult is what `server/discover` answers with: the revisions the server speaks and the capabilities it offers.
    result_type string
    // Supported versions in the `DiscoverResult` payload exchanged between an MCP client and server. Iterate over `obj.supported_versions` or inspect `obj.supported_versions.len` before indexing.
    supported_versions []string
    // Ttl for `DiscoverResult` in milliseconds.
    ttl_ms int
  }

  // ElicitParams are the typed parameters for elicitation/create. Set `mode`
  // to `'url'` and supply `url` + `elicitation_id` to send a URL-mode request;
  // otherwise the call defaults to form mode and `requested_schema` is
  // expected to describe the form fields.
  pub struct ElicitParams {
  pub:
    // Set elicitation ID when constructing `ElicitParams`. Pass to `mcp.Context.require_elicit()` and `mcp.Server.elicit()`.
    elicitation_id string
    // Set message when constructing `ElicitParams`. Pass to `mcp.Context.require_elicit()` and `mcp.Server.elicit()`.
    message string
    // Set mode when constructing `ElicitParams`. Pass to `mcp.Context.require_elicit()` and `mcp.Server.elicit()`.
    mode string
    // Set requested schema when constructing `ElicitParams`. Pass to `mcp.Context.require_elicit()` and `mcp.Server.elicit()`.
    requested_schema ElicitSchema
    // Set URL when constructing `ElicitParams`. Pass to `mcp.Context.require_elicit()` and `mcp.Server.elicit()`.
    url string
  }

  // ElicitResult is the typed payload returned by the client.
  pub struct ElicitResult {
  pub:
    // Action in the `ElicitResult` payload exchanged between an MCP client and server. Returned by `mcp.Context.take_elicit_result()` and `mcp.Server.elicit()`.
    action string
    // Content in the `ElicitResult` payload exchanged between an MCP client and server. Returned by `mcp.Context.take_elicit_result()` and `mcp.Server.elicit()`.
    content string
  }

  // ElicitSchema is the requested object schema sent to the client for elicitation.
  pub struct ElicitSchema {
  pub:
    // Properties in the `ElicitSchema` payload exchanged between an MCP client and server. ElicitSchema is the requested object schema sent to the client for elicitation.
    properties string
    // Required in the `ElicitSchema` payload exchanged between an MCP client and server. Iterate over `obj.required` or inspect `obj.required.len` before indexing.
    required []string
    // Type in the `ElicitSchema` payload exchanged between an MCP client and server. Defaults to `'object'`.
    type_ string
  }

  // Empty omits a JSON-RPC field when used with MCP helpers.
  pub struct Empty {
  }

  // EmptyObject encodes to an empty JSON object.
  pub struct EmptyObject {
  }

  // GetPromptResult is returned by `prompts/get`.
  pub struct GetPromptResult {
  pub:
    // Description in the `GetPromptResult` payload exchanged between an MCP client and server. Example initializer: `description: 'Review prompt'`.
    description string
    // Messages in the `GetPromptResult` payload exchanged between an MCP client and server. Iterate over `obj.messages` or inspect `obj.messages.len` before indexing.
    messages []PromptMessage
  }

  // Icon describes a UI icon advertised by an MCP implementation, tool,
  // resource, resource template or prompt. `src` is required; `mime_type`,
  // `sizes` and `theme` are optional metadata mirroring the spec's `Icon` shape.
  pub struct Icon {
  pub:
    // Media type used to interpret the accompanying content, such as `application/json`.
    mime_type string
    // Sizes in the `Icon` payload exchanged between an MCP client and server. Iterate over `obj.sizes` or inspect `obj.sizes.len` before indexing.
    sizes []string
    // Source in the `Icon` payload exchanged between an MCP client and server. Icon describes a UI icon advertised by an MCP implementation, tool, resource, resource template or prompt. `src` is required; `mime_type`, `sizes` and `theme` are optional metadata mirroring the spec's `Icon` shape.
    src string
    // Theme in the `Icon` payload exchanged between an MCP client and server. Example initializer: `theme: 'light'`.
    theme string
  }

  // Implementation identifies an MCP client or server implementation. `name`
  // and `version` are required; `title`, `description`, `website_url` and
  // `icons` are optional 2025-11-25 metadata extensions (BaseMetadata + Icons).
  pub struct Implementation {
  pub:
    // Description in the `Implementation` payload exchanged between an MCP client and server. Pass to `mcp.Client.initialize_with()`.
    description string
    // Icons in the `Implementation` payload exchanged between an MCP client and server. Iterate over `obj.icons` or inspect `obj.icons.len` before indexing.
    icons []Icon
    // Name identifying the `Implementation` entry in `mcp`. Example initializer: `name: 'mock-server'`.
    name string
    // Title in the `Implementation` payload exchanged between an MCP client and server. Pass to `mcp.Client.initialize_with()`.
    title string
    // Version in the `Implementation` payload exchanged between an MCP client and server. Pass to `mcp.Client.initialize_with()`.
    version string
    // Website URL in the `Implementation` payload exchanged between an MCP client and server. Pass to `mcp.Client.initialize_with()`.
    website_url string
  }

  // InitializeParams is the typed payload for the `initialize` request.
  pub struct InitializeParams {
  pub:
    // Set capabilities when constructing `InitializeParams`. Example initializer: `capabilities: c.config.capabilities`.
    capabilities string
    // Set client info when constructing `InitializeParams`. Example initializer: `client_info: c.config.client_info`.
    client_info Implementation
    // Version identifier used to decide which message fields and features both peers can understand.
    protocol_version string
  }

  // InitializeResult is the typed result returned by an MCP server after initialization.
  pub struct InitializeResult {
  pub:
    // Capabilities in the `InitializeResult` payload exchanged between an MCP client and server. Returned by `mcp.Client.initialize()` and `mcp.Client.initialize_with()`.
    capabilities string
    // Instructions in the `InitializeResult` payload exchanged between an MCP client and server. Returned by `mcp.Client.initialize()` and `mcp.Client.initialize_with()`.
    instructions string
    // Version identifier used to decide which message fields and features both peers can understand. Returned by `mcp.Client.initialize()` and `mcp.Client.initialize_with()`.
    protocol_version string
    // Server info in the `InitializeResult` payload exchanged between an MCP client and server. Returned by `mcp.Client.initialize()` and `mcp.Client.initialize_with()`.
    server_info Implementation
  }

  // InputRequired is the sentinel a 2026-07-28 handler returns to ask the client
  // for input instead of returning a result. It is not a wire error: on the
  // 2026-07-28 path the dispatcher turns it into a successful InputRequiredResult
  // and re-invokes the handler when the client retries the original request.
  pub struct InputRequired {
  pub:

    // input_requests maps a caller-chosen key to a full JSON-RPC request object
    // (method plus params) that the client must answer. At least one of
    // `input_requests` or `request_state` is set.
    input_requests map[string]string

    // request_state is an opaque token echoed back by the client on retry.
    request_state string
  }

  // ListRootsResult is the typed payload returned by the client to a server
  // `roots/list` request.
  pub struct ListRootsResult {
  pub:
    // Roots in the `ListRootsResult` payload exchanged between an MCP client and server. Iterate over `obj.roots` or inspect `obj.roots.len` before indexing.
    roots []Root
  }

  // MessageEnvelope is the shared wire representation used while decoding MCP messages.
  pub struct MessageEnvelope {
  pub:
    // Failure information returned for this `MessageEnvelope` operation. Check it before relying on the associated data. MessageEnvelope is the shared wire representation used while decoding MCP messages.
    error ResponseError
    // Identifier used to distinguish this `MessageEnvelope` from other entries. MessageEnvelope is the shared wire representation used while decoding MCP messages.
    id string
    // Jsonrpc in the `MessageEnvelope` payload exchanged between an MCP client and server. MessageEnvelope is the shared wire representation used while decoding MCP messages.
    jsonrpc string
    // Method in the `MessageEnvelope` payload exchanged between an MCP client and server. MessageEnvelope is the shared wire representation used while decoding MCP messages.
    method string
    // Params in the `MessageEnvelope` payload exchanged between an MCP client and server. MessageEnvelope is the shared wire representation used while decoding MCP messages.
    params string
    // Result in the `MessageEnvelope` payload exchanged between an MCP client and server. MessageEnvelope is the shared wire representation used while decoding MCP messages.
    result string
  }

  // MetaParams wraps the optional MCP `_meta` request field for JSON decoding.
  pub struct MetaParams {
  pub:
    // Set meta when constructing `MetaParams`.
    meta MetaPayload
  }

  // MetaPayload contains metadata extracted from an MCP request.
  pub struct MetaPayload {
  pub:
    // Client capabilities in the `MetaPayload` payload exchanged between an MCP client and server. MetaPayload contains metadata extracted from an MCP request.
    client_capabilities string
    // Client info in the `MetaPayload` payload exchanged between an MCP client and server. MetaPayload contains metadata extracted from an MCP request.
    client_info string
    // Log level in the `MetaPayload` payload exchanged between an MCP client and server. MetaPayload contains metadata extracted from an MCP request.
    log_level string
    // Progress token in the `MetaPayload` payload exchanged between an MCP client and server. MetaPayload contains metadata extracted from an MCP request.
    progress_token string

    // The reserved 2026-07-28 keys. The scalar fields decode to plain values;
    // the object fields stay raw so they can be re-used verbatim.
    protocol_version string
  }

  // ModelHint is a name hint for sampling/createMessage model selection.
  pub struct ModelHint {
  pub:
    // Name identifying the `ModelHint` entry in `mcp`. ModelHint is a name hint for sampling/createMessage model selection.
    name string
  }

  // ModelPreferences expresses sampling/createMessage routing weights.
  pub struct ModelPreferences {
  pub:
    // Cost priority in the `ModelPreferences` payload exchanged between an MCP client and server. ModelPreferences expresses sampling/createMessage routing weights.
    cost_priority f64
    // Hints in the `ModelPreferences` payload exchanged between an MCP client and server. Iterate over `obj.hints` or inspect `obj.hints.len` before indexing.
    hints []ModelHint
    // Intelligence priority in the `ModelPreferences` payload exchanged between an MCP client and server. ModelPreferences expresses sampling/createMessage routing weights.
    intelligence_priority f64
    // Speed priority in the `ModelPreferences` payload exchanged between an MCP client and server. ModelPreferences expresses sampling/createMessage routing weights.
    speed_priority f64
  }

  // Notification is a JSON-RPC notification encoded for MCP.
  pub struct Notification {
  pub:
    // Jsonrpc in the `Notification` payload exchanged between an MCP client and server. Defaults to `jsonrpc_version`.
    jsonrpc string
    // Method in the `Notification` payload exchanged between an MCP client and server. Used by `encode()` and `send_notification()`.
    method string
    // Params in the `Notification` payload exchanged between an MCP client and server. Used by `encode()` and `decode_params()`.
    params string
  }

  // Null represents the JSON `null` literal.
  pub struct Null {
  }

  // Prompt describes an MCP prompt exposed by the server.
  pub struct Prompt {
  pub:
    // Arguments in the `Prompt` payload exchanged between an MCP client and server. Iterate over `obj.arguments` or inspect `obj.arguments.len` before indexing.
    arguments []PromptArgument
    // Description in the `Prompt` payload exchanged between an MCP client and server. Pass to `mcp.Server.add_prompt()`.
    description string
    // Icons in the `Prompt` payload exchanged between an MCP client and server. Iterate over `obj.icons` or inspect `obj.icons.len` before indexing.
    icons []Icon
    // Name identifying the `Prompt` entry in `mcp`. Used by `add_prompt()`.
    name string
    // Title in the `Prompt` payload exchanged between an MCP client and server. Pass to `mcp.Server.add_prompt()`.
    title string
  }

  // PromptArgument describes one prompt argument.
  pub struct PromptArgument {
  pub:
    // Description in the `PromptArgument` payload exchanged between an MCP client and server. PromptArgument describes one prompt argument.
    description string
    // Name identifying the `PromptArgument` entry in `mcp`. Example initializer: `name: 'code'`.
    name string
    // Flag indicating required for `PromptArgument`. Example initializer: `required: true`.
    required bool
  }

  // PromptMessage is one message returned by `prompts/get`.
  pub struct PromptMessage {
  pub:
    // Content in the `PromptMessage` payload exchanged between an MCP client and server. Returned by `mcp.prompt_text_message()`.
    content string
    // Role in the `PromptMessage` payload exchanged between an MCP client and server. Returned by `mcp.prompt_text_message()`.
    role string
  }

  // ReadResourceResult is returned by `resources/read`.
  pub struct ReadResourceResult {
  pub:
    // Contents in the `ReadResourceResult` payload exchanged between an MCP client and server. Iterate over `obj.contents` or inspect `obj.contents.len` before indexing.
    contents []ResourceContents
  }

  // Request is a JSON-RPC request message encoded for MCP.
  pub struct Request {
  pub:
    // Identifier used to distinguish this `Request` from other entries. Used by `encode()`.
    id string
    // Jsonrpc in the `Request` payload exchanged between an MCP client and server. Defaults to `jsonrpc_version`.
    jsonrpc string
    // HTTP verb to send to the server. Use `.post` when submitting a request body to a form endpoint.
    method string
    // Params in the `Request` payload exchanged between an MCP client and server. Used by `encode()` and `decode_params()`.
    params string
  }

  // Resource describes a concrete MCP resource exposed by the server.
  pub struct Resource {
  pub:
    // Annotations in the `Resource` payload exchanged between an MCP client and server. Pass to `mcp.Server.add_resource()` and `mcp.resource_link_content()`.
    annotations Annotations
    // Description in the `Resource` payload exchanged between an MCP client and server. Pass to `mcp.Server.add_resource()` and `mcp.resource_link_content()`.
    description string
    // Icons in the `Resource` payload exchanged between an MCP client and server. Iterate over `obj.icons` or inspect `obj.icons.len` before indexing.
    icons []Icon
    // Media type used to interpret the accompanying content, such as `application/json`. Pass to `mcp.Server.add_resource()` and `mcp.resource_link_content()`.
    mime_type string
    // Name identifying the `Resource` entry in `mcp`. Pass to `mcp.Server.add_resource()` and `mcp.resource_link_content()`.
    name string
    // Size in the `Resource` payload exchanged between an MCP client and server. Match the option or use `or { ... }` when the field is absent.
    size ?int
    // Title in the `Resource` payload exchanged between an MCP client and server. Pass to `mcp.Server.add_resource()` and `mcp.resource_link_content()`.
    title string
    // URI in the `Resource` payload exchanged between an MCP client and server. Used by `add_resource()`.
    uri string
  }

  // ResourceContents contains the result of `resources/read`.
  pub struct ResourceContents {
  pub:
    // Blob in the `ResourceContents` payload exchanged between an MCP client and server. ResourceContents contains the result of `resources/read`.
    blob string
    // Media type used to interpret the accompanying content, such as `application/json`.
    mime_type string
    // Text in the `ResourceContents` payload exchanged between an MCP client and server. Example initializer: `text: 'guide contents'`.
    text string
    // URI in the `ResourceContents` payload exchanged between an MCP client and server. ResourceContents contains the result of `resources/read`.
    uri string
  }

  // ResourceTemplate describes a parameterized MCP resource URI template.
  pub struct ResourceTemplate {
  pub:
    // Annotations in the `ResourceTemplate` payload exchanged between an MCP client and server. Pass to `mcp.Server.add_resource_template()`.
    annotations Annotations
    // Description in the `ResourceTemplate` payload exchanged between an MCP client and server. Pass to `mcp.Server.add_resource_template()`.
    description string
    // Icons in the `ResourceTemplate` payload exchanged between an MCP client and server. Iterate over `obj.icons` or inspect `obj.icons.len` before indexing.
    icons []Icon
    // Media type used to interpret the accompanying content, such as `application/json`. Pass to `mcp.Server.add_resource_template()`.
    mime_type string
    // Name identifying the `ResourceTemplate` entry in `mcp`. Pass to `mcp.Server.add_resource_template()`.
    name string
    // Title in the `ResourceTemplate` payload exchanged between an MCP client and server. Pass to `mcp.Server.add_resource_template()`.
    title string
    // URI template in the `ResourceTemplate` payload exchanged between an MCP client and server. Used by `add_resource_template()`.
    uri_template string
  }

  // Response is a JSON-RPC response message encoded for MCP.
  pub struct Response {
  pub:
    // Failure information returned for this `Response` operation. Check it before relying on the associated data. Used by `encode()` and `decode_result()`.
    error ResponseError
    // Identifier used to distinguish this `Response` from other entries. Used by `encode()`.
    id string
    // Jsonrpc in the `Response` payload exchanged between an MCP client and server. Defaults to `jsonrpc_version`.
    jsonrpc string
    // Result in the `Response` payload exchanged between an MCP client and server. Used by `encode()` and `decode_result()`.
    result string
  }

  // ResponseError is the JSON-RPC error payload used by MCP responses.
  pub struct ResponseError {
  pub:
    // Code in the `ResponseError` payload exchanged between an MCP client and server. Used by `new_response()`.
    code int
    // Data in the `ResponseError` payload exchanged between an MCP client and server. Pass to `mcp.new_response()`.
    data string
    // Message in the `ResponseError` payload exchanged between an MCP client and server. Used by `msg()`.
    message string
  }

  // Root identifies a filesystem-or-URI boundary advertised by the client in
  // response to `roots/list`.
  pub struct Root {
  pub:
    // Name identifying the `Root` entry in `mcp`. Root identifies a filesystem-or-URI boundary advertised by the client in response to `roots/list`.
    name string
    // URI in the `Root` payload exchanged between an MCP client and server. Root identifies a filesystem-or-URI boundary advertised by the client in response to `roots/list`.
    uri string
  }

  // SamplingMessage is one message of a sampling/createMessage exchange.
  pub struct SamplingMessage {
  pub:
    // Content in the `SamplingMessage` payload exchanged between an MCP client and server. SamplingMessage is one message of a sampling/createMessage exchange.
    content string
    // Role in the `SamplingMessage` payload exchanged between an MCP client and server. Example initializer: `role: 'user'`.
    role string
  }

  // Server handles MCP protocol requests for stdio and HTTP transports.
  pub struct Server {
  }

  // ServerConfig configures an MCP server instance.
  pub struct ServerConfig {
  pub:

    // allowed_origins lists the Origin header values accepted on Streamable
    // HTTP. Use `*` to accept any origin (NOT recommended). When empty the
    // server only accepts requests without an Origin header or from the
    // loopback addresses (`http://localhost[:port]`, `http://127.0.0.1[:port]`,
    // `http://[::1][:port]`, or the literal string `null`).
    allowed_origins []string

    // cache_scope is the `cacheScope` a `server/discover` result advertises on
    // sessions negotiated to 2026-07-28.
    cache_scope string

    // cache_ttl_ms is the `ttlMs` a `server/discover` result advertises on
    // sessions negotiated to 2026-07-28.
    cache_ttl_ms int
    // Set capabilities when constructing `ServerConfig`. Used by `new_server()`.
    capabilities string
    // Set description when constructing `ServerConfig`. Pass to `mcp.new_server()`.
    description string

    // enable_logging declares the `logging` capability and lets clients call
    // `logging/setLevel`. Disabled by default — turn on when the server emits
    // `notifications/message` payloads.
    enable_logging bool
    // Set HTTP path when constructing `ServerConfig`. Defaults to `default_http_path`. Used by `new_server()`.
    http_path string
    // Set icons when constructing `ServerConfig`. Iterate over `obj.icons` or inspect `obj.icons.len` before indexing.
    icons []Icon
    // Set instructions when constructing `ServerConfig`. Used by `new_server()`.
    instructions string
    // Set name when constructing `ServerConfig`. Pass to `mcp.new_server()`.
    name string

    // notification_handler, when set, is called for every notification a
    // client sends (see `NotificationHandler`).
    notification_handler NotificationHandler
    // Version identifier used to decide which message fields and features both peers can understand. Defaults to `protocol_version`. Used by `new_server()`.
    protocol_version string

    // supported_versions lists every protocol revision the server can speak.
    // When empty it defaults to `default_supported_versions`. The preferred
    // `protocol_version` must be part of this list, otherwise `new_server`
    // panics.
    supported_versions []string
    // Set title when constructing `ServerConfig`. Pass to `mcp.new_server()`.
    title string
    // Set version when constructing `ServerConfig`. Pass to `mcp.new_server()`.
    version string
    // Set website URL when constructing `ServerConfig`. Pass to `mcp.new_server()`.
    website_url string
  }

  // SubscriptionFilter is the set of notifications a `subscriptions/listen`
  // request opts into. Every field is opt-in: the server MUST NOT send a type
  // that was not asked for.
  pub struct SubscriptionFilter {
  pub:
    // Flag indicating prompts list changed for `SubscriptionFilter`. Example initializer: `prompts_list_changed: true`.
    prompts_list_changed bool
    // Resource uris in the `SubscriptionFilter` payload exchanged between an MCP client and server. Iterate over `obj.resource_uris` or inspect `obj.resource_uris.len` before indexing.
    resource_uris []string
    // Flag indicating resources list changed for `SubscriptionFilter`. Example initializer: `resources_list_changed: true`.
    resources_list_changed bool
    // Flag indicating tools list changed for `SubscriptionFilter`. Example initializer: `tools_list_changed: true`.
    tools_list_changed bool
  }

  // SubscriptionListenParams is the payload of a `subscriptions/listen` request.
  pub struct SubscriptionListenParams {
  pub:
    // Set notifications when constructing `SubscriptionListenParams`.
    notifications SubscriptionFilter
  }

  // Tool describes an MCP tool exposed by the server.
  pub struct Tool {
  pub:
    // Annotations in the `Tool` payload exchanged between an MCP client and server. Used by `add_tool()`.
    annotations ToolAnnotations
    // Explain the tool’s purpose and when a client should choose it.
    description string
    // Execution in the `Tool` payload exchanged between an MCP client and server. Used by `add_tool()`.
    execution ToolExecution
    // Icons in the `Tool` payload exchanged between an MCP client and server. Used by `add_tool()`.
    icons []Icon
    // JSON Schema describing the argument object accepted by the tool.
    input_schema string
    // Tool identifier exposed to the client. Use this exact value in a tool invocation.
    name string
    // Output schema in the `Tool` payload exchanged between an MCP client and server. Used by `add_tool()`.
    output_schema string
    // Title in the `Tool` payload exchanged between an MCP client and server. Used by `add_tool()`.
    title string
  }

  // ToolAnnotations exposes the optional behavioural hints described by the
  // MCP spec (`tools/list` Annotations object).
  pub struct ToolAnnotations {
  pub:
    // Destructive hint in the `ToolAnnotations` payload exchanged between an MCP client and server. Match the option or use `or { ... }` when the field is absent.
    destructive_hint ?bool
    // Idempotent hint in the `ToolAnnotations` payload exchanged between an MCP client and server. Match the option or use `or { ... }` when the field is absent.
    idempotent_hint ?bool
    // Open world hint in the `ToolAnnotations` payload exchanged between an MCP client and server. Example initializer: `open_world_hint: false`.
    open_world_hint ?bool
    // Read only hint in the `ToolAnnotations` payload exchanged between an MCP client and server. Example initializer: `read_only_hint: true`.
    read_only_hint ?bool
    // Title in the `ToolAnnotations` payload exchanged between an MCP client and server. Example initializer: `title: 'Read-only fetcher'`.
    title string
  }

  // ToolChoice configures `sampling/createMessage` tool-use behaviour. `mode`
  // is one of `'auto'` (default), `'required'`, or `'none'`.
  pub struct ToolChoice {
  pub:
    // Mode in the `ToolChoice` payload exchanged between an MCP client and server. Example initializer: `mode: 'auto'`.
    mode string
  }

  // ToolExecution carries optional execution metadata for a tool. Set
  // `task_support` to one of `'forbidden'`, `'optional'` or `'required'` to
  // advertise tasks/* support; the default (empty) omits the field on the wire.
  pub struct ToolExecution {
  pub:
    // Task support in the `ToolExecution` payload exchanged between an MCP client and server. Example initializer: `task_support: 'optional'`.
    task_support string
  }

  // ToolResult is returned by `tools/call`.
  pub struct ToolResult {
  pub:
    // Content in the `ToolResult` payload exchanged between an MCP client and server. Returned by `mcp.tool_text_result()`.
    content string
    // Whether `ToolResult` is error. Returned by `mcp.tool_text_result()`.
    is_error bool
    // Structured content in the `ToolResult` payload exchanged between an MCP client and server. Returned by `mcp.tool_text_result()`.
    structured_content string
  }

  // CompletionHandler returns candidate values for a partial argument value.
  // `arguments_json` is the JSON object of already-supplied sibling arguments
  // (the spec's `context.arguments`).
  pub type CompletionHandler

  // NotificationHandler is called for every notification a client sends, after
  // the server has handled it: `method` is its method and `params` its raw JSON
  // params, '' when it has none. It runs on the transport's read loop, so it
  // must not wait for the client: to ask the client something in response (e.g.
  // `list_roots` after `notifications/initialized` or
  // `notifications/roots/list_changed`), `spawn` the call.
  pub type NotificationHandler

  // PromptHandler handles `prompts/get` for a registered prompt.
  pub type PromptHandler

  // ResourceHandler handles `resources/read` for a registered resource URI.
  pub type ResourceHandler

  // ToolHandler handles `tools/call` for a registered tool.
  pub type ToolHandler
