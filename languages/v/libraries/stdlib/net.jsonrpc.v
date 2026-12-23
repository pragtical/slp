// Use `import net.jsonrpc` for jsonrpc support. The module provides `decode_batch_request`, `decode_batch_response`, `decode_request` and `decode_response`.
module jsonrpc
  // Empty constant used by `net.jsonrpc`. Refer to the named constant so the value follows the selected target.
  pub const empty
  // Error codes constant used by `net.jsonrpc`. Refer to the named constant so the value follows the selected target.
  pub const error_codes
  // Internal error constant used by `net.jsonrpc`. Refer to the named constant so the value follows the selected target.
  pub const internal_error
  // Invalid params constant used by `net.jsonrpc`. Refer to the named constant so the value follows the selected target.
  pub const invalid_params
  // Invalid request constant used by `net.jsonrpc`. Refer to the named constant so the value follows the selected target.
  pub const invalid_request
  // Method not found constant used by `net.jsonrpc`. Refer to the named constant so the value follows the selected target.
  pub const method_not_found
  // Null constant used by `net.jsonrpc`. Refer to the named constant so the value follows the selected target.
  pub const null
  // Parse error constant used by `net.jsonrpc`. Refer to the named constant so the value follows the selected target.
  pub const parse_error
  // Server error end constant used by `net.jsonrpc`. Refer to the named constant so the value follows the selected target.
  pub const server_error_end
  // Server error start constant used by `net.jsonrpc`. Refer to the named constant so the value follows the selected target.
  pub const server_error_start
  // Server not initialized constant used by `net.jsonrpc`. Refer to the named constant so the value follows the selected target.
  pub const server_not_initialized
  // Unknown error constant used by `net.jsonrpc`. Refer to the named constant so the value follows the selected target.
  pub const unknown_error
  // Version in `net.jsonrpc`, defined as `'2.0'`.
  pub const version

  // batch sends batch of `jsonrpc.Request` and returns batch of`jsonrpc.Response`
  pub fn (s Client) batch(reqs []Request) ![]Response

  // notify sends JSON-RPC 2.0 Notification and returns without waiting for `jsonrpc.Response`
  pub fn (s Client) notify(method string, params T) !

  // request new `jsonrpc.Request` and return `jsonrpc.Response`
  pub fn (s Client) request(method string, params T, id string) !Response

  // str returns empty string: '' (can be passed to jsonrpc.new_request as id or params to omit fields on encoding)
  pub fn (s Empty) str() string

  // get_interceptor tries to find and return interceptor of provided type from `jsonrpc.Interceptors`
  pub fn (s Interceptors) get_interceptor() ?&T

  // on_encoded_request logs json encoded `jsonrpc.Request` as string
  pub fn (s LoggingInterceptor) on_encoded_request(req []u8) !

  // on_encoded_response logs json encoded `jsonrpc.Response` as string
  pub fn (s LoggingInterceptor) on_encoded_response(resp []u8)

  // on_event logs event `name` and `data` into provided `log`
  pub fn (s LoggingInterceptor) on_event(name string, data string)

  // on_request logs `jsonrpc.Request` method, params and id
  pub fn (s LoggingInterceptor) on_request(req &Request) !

  // on_response logs `jsonrpc.Response` result, error and id
  pub fn (s LoggingInterceptor) on_response(resp &Response)

  // str returns string representation of json null: 'null' (can be used for
  // `jsonrpc.Request` id and params as well as `jsonrpc.Response` result and id)
  pub fn (s Null) str() string

  // decode_params tries to decode Request.params into provided type
  pub fn (s Request) decode_params() !T

  // (req Request) encode() returns json string representing Request.
  // In returning string params field can be omited if in new_request was passed jsonrpc.Empty{} as params.
  // In returning string id field can be omited if in new_request was passed empty string ('') as id.
  pub fn (s Request) encode() string

  // encode_batch loops through every `jsonrpc.Request` in array, calls encode() for each of them
  // and writes into json list [] splitting with ','
  pub fn (s Request) encode_batch() string

  // decode_params tries to decode Response.result into provided type
  pub fn (s Response) decode_result() !T

  // encode() returns json string representing Response.
  // In returning string result field only generates if in new_response was passed `jsonrpc.ResponseError{}` as error value.
  // In returning string id field will be json null if in new_request was passed empty string ('') as id.
  pub fn (s Response) encode() string

  // encode_batch loops through every `jsonrpc.Response` in array, calls encode() for each of them
  // and writes into json list [] splitting with ','
  pub fn (s Response) encode_batch() string

  // code returns `jsonrpc.ResponseError.code` field value
  pub fn (s ResponseError) code() int

  // err returns `jsonrpc.ResponseError` casted to `IError`
  pub fn (s ResponseError) err() IError

  // msg returns `jsonrpc.ResponseError.message` field value
  pub fn (s ResponseError) msg() string

  // write payload into `jsonrpc.Response.result`.
  // call when need to send data in response
  pub fn (s ResponseWriter) write(payload T)

  // write_empty writes `jsonrpc.null` as response
  pub fn (s ResponseWriter) write_empty()

  // write_error into the `jsonrpc.Response` of current request
  pub fn (s ResponseWriter) write_error(err IError)

  // handle_jsonrpc must be passed into `Server` handler field to operate
  // it simply tries to invoke registered methods and if none valid found
  // writes `jsonrpc.method_not_found` error into `jsonrpc.ResponseWriter`
  pub fn (s Router) handle_jsonrpc(req &Request, mut wr ResponseWriter)

  // register `handler` to operate when `method` found in incoming `jsonrpc.Request`
  pub fn (s Router) register(method string, handler Handler) bool

  // is_interceptor_enabled checks if interceptor of provided type is enabled on `jsonrpc.Server`
  pub fn (s Server) is_interceptor_enabled() bool

  // respond reads bytes from stream, pass them to the `interceptors.encoded_request`,
  // tries to decode into `jsonrpc.Request` and pass to `interceptors.request`
  // and on fail it responds with `jsonrpc.parse_error` after that it calls handlers
  // (batch requests are handled automatically as well as writing batch response)
  // and passes recieved `jsonrpc.Response` into `interceptors.response` and the
  // last step is to encode `jsonrpc.Response`, pass it into `interceptors.encoded_response`
  // and write to stream
  pub fn (s Server) respond() !

  // start `Server` loop to operate on `stream` passed into constructor
  // it calls `Server.respond()` method in loop
  pub fn (s Server) start()

  // decode_batch_request decodes raw batch request into []jsonrpc.Request by reading after \r\n\r\n.
  pub fn decode_batch_request(raw string) ![]Request

  // decode_batch_response decodes raw batch request into []jsonrpc.Request by reading after \r\n\r\n.
  pub fn decode_batch_response(raw string) ![]Response

  // decode_request decodes raw request into JSONRPC Request by reading after \r\n\r\n.
  pub fn decode_request(raw string) !Request

  // decode_response decodes raw response into JSONRPC Response by reading after \r\n\r\n.
  pub fn decode_response(raw string) !Response

  // dispatch_event sends `event_name` and `data` to provided `jsonrpc.EventInterceptor`s
  pub fn dispatch_event(ints []EventInterceptor, event_name string, data string)

  // error_with_code returns `jsonrpc.ResponseError` with empty data field
  pub fn error_with_code(message string, code int) ResponseError

  // intercept_encoded_request sends raw request data before attempting
  // to decode it into `jsonrpc.Request` to provided `jsonrpc.EncodedRequestInterceptor`s
  pub fn intercept_encoded_request(ints []EncodedRequestInterceptor, req []u8) !

  // intercept_encoded_response sends raw encoded data representing
  // `jsonrpc.Response` to provided `jsonrpc.EncodedResponseInterceptor`s
  pub fn intercept_encoded_response(ints []EncodedResponseInterceptor, resp []u8)

  // intercept_request sends decoded `jsonrpc.Request` to provided `jsonrpc.RequestInterceptor`s
  pub fn intercept_request(ints []RequestInterceptor, req &Request) !

  // intercept_response sends decoded `jsonrpc.Response` to provided `jsonrpc.ResponseInterceptor`s
  pub fn intercept_response(ints []ResponseInterceptor, resp &Response)

  // new_client creates new `jsonrpc.Client` with `stream` to read/write and `interceptors`
  pub fn new_client(cfg ClientConfig) Client

  // new_request is the constructor for Request. ALWAYS use this to initialize new Request.
  // if id is empty string ('') then the Request will be notification (no id field on encode).
  // Pass jsonrpc.Empty{} as params to not generate params field on encode.
  // jsonrpc.null can be used as params to set params field to json null on encode.
  // Limitations: id is always string.
  pub fn new_request(method string, params T, id string) Request

  // new_response is the constructor for Response. ALWAYS use this to initialize new Response.
  // if id is empty string ('') then the Result id will be a json null.
  // Pass jsonrpc.ResponseError{} as error to not generate error field on encode.
  // jsonrpc.null can be used as result to set field to json null on encode.
  // Limitations: id is always string.
  pub fn new_response(result T, error ResponseError, id string) Response

  // new_server creates new `jsonrpc.Server` with `stream` to read/write,
  // the `jsonrpc.Handler` to handle Requests/Responses and `interceptors`
  pub fn new_server(cfg ServerConfig) Server

  // response_error returns `jsonrpc.ResponseError` created from passed error and data
  pub fn response_error(params ResponseErrorGeneratorParams) ResponseError
  // Represents client in `net.jsonrpc`. Returned by `jsonrpc.new_client()`.
  pub struct Client {
  }
  // Options for client in `net.jsonrpc`. Pass to `jsonrpc.new_client()`.
  pub struct ClientConfig {
  pub:
    // Set interceptors when constructing `ClientConfig`. Used by `new_client()`.
    interceptors Interceptors
    // Set stream when constructing `ClientConfig`. Used by `new_client()`.
    stream io.ReaderWriter
  }
  // Represents empty in `net.jsonrpc`. Available operations include `str`.
  pub struct Empty {
  }

  // Interceptors collection of all supported interceptors to be called on events
  pub struct Interceptors {
  pub:
    // Encoded request of `Interceptors`. Used by `get_interceptor()`.
    encoded_request []EncodedRequestInterceptor
    // Encoded response of `Interceptors`. Used by `get_interceptor()`.
    encoded_response []EncodedResponseInterceptor
    // Event of `Interceptors`. Used by `get_interceptor()`.
    event []EventInterceptor
    // Request of `Interceptors`. Used by `get_interceptor()`.
    request []RequestInterceptor
    // Response of `Interceptors`. Used by `get_interceptor()`.
    response []ResponseInterceptor
  }

  // LoggingInterceptor is simple logging full-fledged Interceptor
  // messages will be written in `log`.get_level() Level
  pub struct LoggingInterceptor {
  pub:
    // Log of `LoggingInterceptor`. Used by `on_event()` and `on_encoded_request()`.
    log log.Log
  }

  // Null represents the null value in JSON.
  pub struct Null {
  }

  // Request uses raw JSON strings for id and params in the old VLS code. :contentReference[oaicite:4]{index=4}
  pub struct Request {
  pub:

    // raw JSON (e.g. 1 or "abc") if empty => notification (no id field)
    id string
    // Jsonrpc of `Request`. Defaults to `version`.
    jsonrpc string
    // HTTP verb to send to the server. Use `.post` when submitting a request body to a form endpoint.
    method string

    // raw JSON object/array/null
    params string
  }
  // Represents response in `net.jsonrpc`. Pass to `jsonrpc.LoggingInterceptor.on_response()` and `jsonrpc.intercept_response()`.
  pub struct Response {
  pub:
    // Failure information returned for this `Response` operation. Check it before relying on the associated data. Used by `encode()` and `on_response()`.
    error ResponseError
    // Identifier used to distinguish this `Response` from other entries. Used by `encode()` and `on_response()`.
    id string
    // Jsonrpc of `Response`. Defaults to `version`.
    jsonrpc string
    // Result of `Response`. Used by `encode()` and `decode_result()`.
    result string
  }
  // Represents response error in `net.jsonrpc`. Pass to `jsonrpc.new_response()`.
  pub struct ResponseError {
  pub:
    // Code of `ResponseError`. Used by `new_response()`.
    code int
    // Data of `ResponseError`. Pass to `jsonrpc.new_response()`.
    data string
    // Message of `ResponseError`. Example initializer: `message: 'Invalid params'`. Used by `msg()`.
    message string
  }

  // ResponseErrorGeneratorParams & response_error are used by server.v :contentReference[oaicite:2]{index=2}
  pub struct ResponseErrorGeneratorParams {
  }
  // Represents response writer in `net.jsonrpc`. Pass to `jsonrpc.Router.handle_jsonrpc()`.
  pub struct ResponseWriter {
  pub:
    // Request ID of `ResponseWriter`. Used by `write()` and `write_error()`.
    req_id string
    // Writer of `ResponseWriter`. Pass to `jsonrpc.Router.handle_jsonrpc()`.
    writer io.ReaderWriter
  }

  // Router is simple map of method names and their `Handler`s
  pub struct Router {
  }

  // Server represents a JSONRPC server that sends/receives data
  // from a stream (an io.ReaderWriter) and uses Content-Length framing. :contentReference[oaicite:6]{index=6}
  pub struct Server {
  }
  // Options for server in `net.jsonrpc`. Pass to `jsonrpc.new_server()`.
  pub struct ServerConfig {
  pub:
    // Set handler when constructing `ServerConfig`. This field is required when constructing the value. Used by `new_server()`.
    handler Handler
    // Set interceptors when constructing `ServerConfig`. Used by `new_server()`.
    interceptors Interceptors
    // Set stream when constructing `ServerConfig`. Used by `new_server()`.
    stream io.ReaderWriter
  }

  // EncodedRequestInterceptor called on `jsonrpc.intercept_encoded_request`
  pub type EncodedRequestInterceptor

  // EncodedResponseInterceptor called on `jsonrpc.intercept_encoded_response`
  pub type EncodedResponseInterceptor

  // EventInterceptor called on `jsonrpc.dispatch_event`
  pub type EventInterceptor

  // Handler is the function called when `jsonrpc.Request` is
  // decoded and `jsonrpc.Response` is required which is written
  // into `jsonrpc.ResponseWriter`. Before returning from Handler
  // either `wr.write()` or `wr.write_error()` must be called
  // or the stream will stuck awaiting writing `jsonrpc.Response`
  pub type Handler

  // RequestInterceptor called on `jsonrpc.intercept_request`
  pub type RequestInterceptor

  // ResponseInterceptor called on `jsonrpc.intercept_response`
  pub type ResponseInterceptor
