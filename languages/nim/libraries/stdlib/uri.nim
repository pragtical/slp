import std/uri

## This module implements URI parsing as specified by RFC 3986.
module uri

  ## Raises a `UriParseError` exception with message `msg`.
  proc uriParseError*(msg: string)

  ## Encodes a URL according to RFC3986.
  func encodeUrl*(s: string, usePlus = true): string

  ## Decodes a URL according to RFC3986.
  func decodeUrl*(s: string, decodePlus = true): string

  ## Reads and decodes the query string `data` and yields the `(key, value)` pairs the data consists of. If compiled with `-d:nimLegacyParseQueryStrict`, a `UriParseError` is raised when there is an unencoded `=` character in a decoded value, which was the behavior in Nim < 1.5.1.
  iterator decodeQuery*(data: string, sep = '&'): tuple[key, value: string]

  ## Initializes a URI with `scheme`, `username`, `password`, `hostname`, `port`, `path`, `query`, `anchor` and `isIpv6`.
  func initUri*(isIpv6 = false): Uri

  ## Parses a URI. The `result` variable will be cleared before.
  func parseUri*(uri: string, result: var Uri)

  ## Parses a URI and returns it.
  func parseUri*(uri: string): Uri

  ## Combines a base URI with a reference URI.
  func combine*(base: Uri, reference: Uri): Uri

  ## Combines multiple URIs together.
  func combine*(uris: varargs[Uri]): Uri

  ## Returns true if URI is absolute, false otherwise.
  func isAbsolute*(uri: Uri): bool

  ## Convenience proc for `base64.encode` returns a standard Base64 Data URI (RFC-2397)
  proc getDataUri*(data, mime: string, encoding = "utf-8"): string
