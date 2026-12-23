import std/httpcore

## Contains functionality shared between the `httpclient` and `asynchttpserver` modules.
module httpcore

  ## For internal usage only. Do not use.
  func toCaseInsensitive*(headers: HttpHeaders, s: string): string

  ## Returns a new `HttpHeaders` object. if `titleCase` is set to true, headers are passed to the server in title case (e.g. "Content-Length")
  func newHttpHeaders*(titleCase=false): HttpHeaders
  ## Remove all current entries so the collection can be reused.
  proc clear*(headers: HttpHeaders)

  ## Adds the specified value to the specified key. Appends to any existing values associated with the key.
  proc add*(headers: HttpHeaders, key, value: string)

  ## Deletes the header entries associated with `key`
  proc del*(headers: HttpHeaders, key: string)

  ## Yields each key, value pair.
  iterator pairs*(headers: HttpHeaders): tuple[key, value: string]

  ## Determines if `value` is one of the values inside `values`. Comparison is performed without case sensitivity.
  func contains*(values: HttpHeaderValues, value: string): bool
  ## Return true if the table contains this key, even when its value is empty.
  func hasKey*(headers: HttpHeaders, key: string): bool
  ## Number of elements currently in use, independent of the amount of reserved storage.
  func len*(headers: HttpHeaders): int

  ## Parses a single raw header HTTP line into key value pairs.
  func parseHeader*(line: string): tuple[key: string, value: seq[string]]
  ## Determines if `value` is one of the values inside `values`. Comparison is performed without case sensitivity.
  func contains*(methods: set[HttpMethod], x: string): bool

  ## Determines whether `code` is a 1xx HTTP status code.
  func is1xx*(code: HttpCode): bool

  ## Determines whether `code` is a 2xx HTTP status code.
  func is2xx*(code: HttpCode): bool

  ## Determines whether `code` is a 3xx HTTP status code.
  func is3xx*(code: HttpCode): bool

  ## Determines whether `code` is a 4xx HTTP status code.
  func is4xx*(code: HttpCode): bool

  ## Determines whether `code` is a 5xx HTTP status code.
  func is5xx*(code: HttpCode): bool
