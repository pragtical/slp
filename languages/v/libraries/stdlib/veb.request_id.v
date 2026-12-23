// This module implements request ID tracking functionality for V web applications. Request IDs are unique identifiers assigned to each HTTP request, which is essential for request tracing, debugging, and maintaining distributed systems.
module request_id

  // get_request_id returns the current request ID
  pub fn (s RequestIdContext) get_request_id() string

  // middleware returns a handler that you can use with veb's middleware
  pub fn middleware(config Config) veb.MiddlewareOptions[T]
  // Represents config in `veb.request_id`. Pass to `request_id.middleware()`.
  pub struct Config {
  pub:

    // Allow empty sets whether to allow empty request IDs
    allow_empty bool

    // Force determines whether to always generate a new ID even if one exists
    force bool

    // Generator defines a function to generate the unique identifier.
    generator fn () string

    // Header is the header key where to get/set the unique request ID.
    header string

    // Next defines a function to skip this middleware when returned true.
    next ?fn (ctx &veb.Context) bool
  }
  // Represents request ID context in `veb.request_id`. Available operations include `get_request_id`.
  pub struct RequestIdContext {
  pub:
    // Identifier that correlates a request with the corresponding reply or diagnostic message. Used by `get_request_id()`.
    request_id string
    // Request ID config stored as `Config` on `RequestIdContext`.
    request_id_config Config
    // Flag indicating request ID exempt for `RequestIdContext`.
    request_id_exempt bool
  }
