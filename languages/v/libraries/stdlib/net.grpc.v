// `net.grpc` speaks gRPC over V's standard-library HTTP stack: the 5-byte length-prefixed message framing, the `grpc-status` / `grpc-message` terminal status, and per-call metadata. It is transport-only — messages cross the wire as `[]u8` — so it pairs with any protobuf codec you like, including the bundled `encoding.protobuf` runtime and its `v pbgen` generator; see
module grpc

  // Use `grpc.frame_header_len` for the declared value `5`.
  pub const frame_header_len

  // max_frame_len rejects absurd lengths before allocating; gRPC's own default
  // receive limit is 4 MiB, we allow 32.
  pub const max_frame_len

  // Code is a gRPC status code, carried in the grpc-status trailer as an integer.
  pub enum Code
  // Select one of the codec alternatives in `net.grpc`. Use the named variants when matching a value.
  pub enum Codec

  // client_stream sends the whole request stream — every message framed into one
  // body — and returns the single response. The buffered request rides in one
  // POST, so the server's receive-body cap applies to the batch.
  pub fn (s Client) client_stream(path string, msgs [][]u8, opts ...CallOption) !RawReply

  // server_stream sends one request and buffers the whole response stream: every
  // response message the server framed into the body, in order. The transport is
  // a single POST, so this materializes the stream rather than delivering it
  // incrementally.
  pub fn (s Client) server_stream(path string, msg []u8, opts ...CallOption) !RawStreamReply

  // unary sends one framed request to path ('/pkg.Service/Method') and returns
  // the single response payload plus response metadata. Client.metadata forms the
  // defaults; CallOptions layer on top (deadline, per-call metadata). Non-OK
  // outcomes — including a fired deadline — surface as StatusError.
  pub fn (s Client) unary(path string, msg []u8, opts ...CallOption) !RawReply

  // handle implements http.Handler; exposed so tests can drive it without
  // sockets.
  pub fn (s ConnectServer) handle(req http.Request) http.Response

  // listen_and_serve starts the HTTP listener and serves until it closes.
  pub fn (s ConnectServer) listen_and_serve() !

  // mount registers svc to answer the paths it claims.
  pub fn (s ConnectServer) mount(svc Service)

  // handle implements http.Handler; exposed so tests can drive it without
  // sockets. Every gRPC response is HTTP 200 — the real outcome rides in the
  // grpc-status trailer — so even failures go out through grpc_error, never an
  // HTTP error code.
  pub fn (s GrpcServer) handle(req http.Request) http.Response

  // listen_and_serve starts the HTTP/2 listener and serves gRPC until it closes.
  pub fn (s GrpcServer) listen_and_serve() !

  // mount registers svc to answer the paths it claims.
  pub fn (s GrpcServer) mount(svc GrpcService)

  // add_header appends a leading response metadata value, keeping any existing.
  pub fn (s ServerContext) add_header(key string, value string)

  // add_trailer appends a trailing response metadata value, keeping any existing.
  pub fn (s ServerContext) add_trailer(key string, value string)

  // header returns the first incoming value for a metadata key (case-insensitive),
  // or '' — the common single-value case. For the rare repeated key, read the
  // public `request_headers` map directly.
  pub fn (s ServerContext) header(key string) string

  // set_header replaces any leading response metadata for key with a single value.
  pub fn (s ServerContext) set_header(key string, value string)

  // set_trailer replaces any trailing response metadata for key with a single value.
  pub fn (s ServerContext) set_trailer(key string, value string)
  // Test whether the receiver is ok for `Status`.
  pub fn (s Status) is_ok() bool
  // Return the error message for display or logging. Use the error type for programmatic handling.
  pub fn (s StatusError) msg() string

  // code_from_int validates a grpc-status value; the spec reserves 0..16.
  pub fn code_from_int(v int) !Code

  // decode_frame reads one frame from the start of data, returning it and the
  // bytes consumed. Zero consumed means data is a valid but incomplete prefix
  // of a frame — read more and retry.
  pub fn decode_frame(data []u8) !(Frame, int)

  // decode_frames reads a complete stream of frames, erroring on trailing bytes.
  pub fn decode_frames(data []u8) ![]Frame

  // encode_frame prefixes payload with the 5-byte header.
  pub fn encode_frame(payload []u8, compressed bool) []u8

  // header appends one request header (metadata entry) to the call; calling it
  // again with the same key adds another value rather than replacing.
  pub fn header(key string, value string) CallOption

  // metadata appends several request headers to the call at once.
  pub fn metadata(kvs map[string][]string) CallOption

  // grpc-message decoding (spec "Percent-Encoded"): %XX byte sequences,
  // malformed ones pass through untouched
  pub fn percent_decode(s string) string

  // percent_encode is the inverse used when a server writes grpc-message:
  // printable ASCII (0x20..0x7E) passes through except `%`; every other byte
  // becomes %XX with uppercase hex, matching what percent_decode reverses.
  pub fn percent_encode(s string) string

  // timeout sets a deadline: a `grpc-timeout` header for the server plus a
  // matching client-side read/write timeout, surfaced as `deadline_exceeded`.
  pub fn timeout(d time.Duration) CallOption

  // GrpcService is the native-gRPC dispatch a generated `<Name>Service` satisfies
  // (alongside Service, the Connect one): a list of request message payloads in,
  // a list of response message payloads out — so one call covers unary (one in,
  // one out), server-streaming (one in, many out), and client-streaming (many in,
  // one out). found=false means the path belongs to another mounted service.
  pub interface GrpcService

  // Service is implemented by generated `<Name>Service` dispatch structs;
  // found=false means the path belongs to another service.
  pub interface Service

  // CallConfig is the config for a single call after the client defaults and
  // every CallOption have been applied. Metadata is multi-valued (a header key
  // may repeat), mirroring the server's ServerContext.
  pub struct CallConfig {
  pub:

    // request headers (metadata) sent with the call
    metadata map[string][]string

    // deadline for the call; 0 = transport default
    timeout time.Duration
  }

  // Client speaks unary + buffered-streaming gRPC over V's stdlib HTTP client.
  // Real gRPC requires HTTP/2, so every call opts into it explicitly
  // (`FetchConfig.enable_http2` defaults to false since #28996) and the target
  // must be `https`: `net.http` negotiates h2 over ALPN there, while plain
  // `http://` targets stay on HTTP/1.1 and a conforming server refuses them.
  pub struct Client {
  pub:

    // scheme://host[:port], no trailing slash
    base_url string

    // client certificate, for mutual TLS
    cert string

    // client private key, for mutual TLS
    cert_key string

    // `verify`/`cert`/`cert_key` are PEM strings, not paths
    in_memory_verification bool

    // default headers merged into every call
    metadata map[string][]string

    // abort when the server certificate is invalid; false skips that check
    validate bool

    // TLS verification. `verify` is a path to a rootca.pem holding the trusted
    // CA certificate(s); leave it empty to use the platform trust store.
    verify string
  }

  // ConnectServer serves mounted Service implementations over the Connect unary
  // protocol on HTTP/1.1.
  pub struct ConnectServer {
  pub:
    // Network endpoint address for `ConnectServer`. Used by `listen_and_serve()`.
    addr string
    // Cert of `ConnectServer`. Used by `listen_and_serve()`.
    cert string
    // Cert key of `ConnectServer`. Used by `listen_and_serve()`.
    cert_key string
    // Flag indicating in memory verification for `ConnectServer`. Used by `listen_and_serve()`.
    in_memory_verification bool
    // Services of `ConnectServer`. Used by `mount()` and `handle()`.
    services []Service
  }

  // ErrorDetail is a typed error detail (a google.rpc.* message or any proto)
  // carried on the wire as a Connect error `details` entry: type_name is the
  // message's fully-qualified proto name, value its serialized bytes.
  pub struct ErrorDetail {
  pub:
    // Type name of `ErrorDetail`. ErrorDetail is a typed error detail (a google.rpc.* message or any proto) carried on the wire as a Connect error `details` entry: type_name is the message's fully-qualified proto name, value its serialized bytes.
    type_name string
    // Value stored in this `ErrorDetail` entry, represented by `[]u8`. Iterate over `obj.value` or inspect `obj.value.len` before indexing.
    value []u8
  }
  // Represents frame in `net.grpc`. Returned by `grpc.decode_frame()` and `grpc.decode_frames()`.
  pub struct Frame {
  pub:
    // Flag indicating compressed for `Frame`. Returned by `grpc.decode_frame()` and `grpc.decode_frames()`.
    compressed bool
    // Data carried after the protocol header for `Frame`. Iterate over `obj.payload` or inspect `obj.payload.len` before indexing.
    payload []u8
  }

  // GrpcServer serves mounted GrpcService implementations over native gRPC.
  pub struct GrpcServer {
  pub:
    // Network endpoint address for `GrpcServer`. Used by `listen_and_serve()`.
    addr string

    // TLS termination: set both `cert` and `cert_key` to serve gRPC over HTTPS
    // (ALPN h2). Left empty, the server runs cleartext h2c on the plain
    // listener — what insecure gRPC clients use.
    cert string
    // Cert key of `GrpcServer`. Used by `listen_and_serve()`.
    cert_key string

    // `cert`/`cert_key` are PEM strings, not paths
    in_memory_verification bool
    // Services of `GrpcServer`. Used by `mount()` and `handle()`.
    services []GrpcService
  }

  // RawReply is the untyped result of Client.unary: the single response message
  // payload plus response metadata. Generated stubs decode it into a Reply[T].
  pub struct RawReply {
  pub:
    // Metadata of `RawReply`. Look up individual entries by key or iterate over key-value pairs.
    metadata map[string][]string
    // Data carried after the protocol header for `RawReply`. Iterate over `obj.payload` or inspect `obj.payload.len` before indexing.
    payload []u8
  }

  // RawStreamReply is the untyped result of Client.server_stream: every response
  // message payload (buffered) plus response metadata. Generated server-streaming
  // stubs decode the list into a Reply[[]T].
  pub struct RawStreamReply {
  pub:
    // Metadata of `RawStreamReply`. Look up individual entries by key or iterate over key-value pairs.
    metadata map[string][]string
    // Payloads of `RawStreamReply`. Iterate over `obj.payloads` or inspect `obj.payloads.len` before indexing.
    payloads [][]u8
  }

  // Reply pairs a decoded unary response with the server's response metadata.
  // V's HTTP/2 layer merges response headers and trailers into one set, so
  // `metadata` holds both, minus the gRPC control headers the client consumes.
  // Keys may repeat, so values are ordered lists.
  pub struct Reply {
  pub:
    // Metadata of `Reply`. Look up individual entries by key or iterate over key-value pairs.
    metadata map[string][]string
    // Message of `Reply`. Reply pairs a decoded unary response with the server's response metadata. V's HTTP/2 layer merges response headers and trailers into one set, so `metadata` holds both, minus the gRPC control headers the client consumes.
    msg T
  }

  // ServerContext carries per-call metadata between the transport and a handler:
  // request leading metadata in, response leading metadata (headers) and
  // trailing metadata (trailers) out. Keys are case-insensitive and may repeat
  // (HTTP metadata is multi-valued), so values are ordered lists. In the Connect
  // unary protocol, trailers are sent as response headers with a `Trailer-`
  // prefix; in native gRPC they are real HTTP/2 trailers.
  pub struct ServerContext {
  pub:
    // Request headers of `ServerContext`. Used by `header()`.
    request_headers map[string][]string
  }

  // Status is an RPC outcome: `ok` plus an empty message means success.
  pub struct Status {
  pub:
    // Code of `Status`. Example initializer: `code: .not_found`. Used by `is_ok()`.
    code Code
    // Details of `Status`. Iterate over `obj.details` or inspect `obj.details.len` before indexing.
    details []ErrorDetail
    // Message of `Status`. Example initializer: `message: 'gone'`.
    message string
  }

  // StatusError carries a non-OK RPC outcome as a V error
  pub struct StatusError {
  pub:
    // Result status reported by the peer for `StatusError`. Used by `msg()`.
    status Status
  }

  // CallOption mutates the resolved config for one call.
  pub type CallOption
