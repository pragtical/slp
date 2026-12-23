import std/jsfetch

## - Fetch for the JavaScript target: https://developer.mozilla.org/docs/Web/API/Fetch_API
module jsfetch

  ## Constructor for `Response`. This does *not* call `fetch()`. Same as `new Response()`.
  func newResponse*(body: cstring | FormData): Response

  ## Constructor for `Request`. This does *not* call `fetch()`. Same as `new Request()`.
  func newRequest*(url: cstring): Request

  ## Constructor for `Request` with `fetchOptions`. Same as `fetch(url, fetchOptions)`.
  func newRequest*(url: cstring; fetchOptions: FetchOptions): Request

  ## https://developer.mozilla.org/en-US/docs/Web/API/Response/clone
  func clone*(self: Response | Request): Response

  ## https://developer.mozilla.org/en-US/docs/Web/API/Response/text
  proc text*(self: Response): Future[cstring]

  ## https://developer.mozilla.org/en-US/docs/Web/API/Response/json
  proc json*(self: Response): Future[JsObject]

  ## https://developer.mozilla.org/en-US/docs/Web/API/Response/formData
  proc formData*(self: Response): Future[FormData]

  ## `fetch()` API, simple `GET` only, returns a `Future[Response]`.
  proc fetch*(url: cstring | Request): Future[Response]

  ## `fetch()` API that takes a `FetchOptions`, returns a `Future[Response]`.
  proc fetch*(url: cstring | Request; options: FetchOptions): Future[Response]
  ## Expose a NUL-terminated string for a C API. Keep the backing storage alive while the pointer is in use.
  func toCstring*(self: Request | Response | FetchOptions): cstring
