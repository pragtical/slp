// Package url parses URLs and implements query escaping.
package url // import "net/url"

// Error reports an error and the operation and URL that caused it.
type Error struct{}

  // Op recorded by `Error`. Access this field on the url package’s `Error` value.
  Op string

  // URL recorded by `Error`. Access this field on the url package’s `Error` value.
  URL string

  // Underlying failure. Use `errors.Is` or `errors.As` to examine the cause without parsing the message.
  Err error

  // Expose the underlying error to `errors.Is` and `errors.As`.
  func (v Error) Unwrap() error

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v Error) Error() string

  // Test whether a timeout caused this network error.
  func (v Error) Timeout() bool

  // Report a potentially transient network failure. Prefer checking for the specific
  // condition before retrying.
  func (v Error) Temporary() bool

// A malformed percent escape encountered while decoding a URL component.
type EscapeError struct{}

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v EscapeError) Error() string

// A character not permitted in a URL host.
type InvalidHostError struct{}

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v InvalidHostError) Error() string

// QueryUnescape does the inverse transformation of [QueryEscape], converting each 3-byte encoded substring of the form "%AB" into the hex-decoded byte 0xAB. It returns an error if any % is not followed by two hexadecimal digits.
func QueryUnescape(s string) (string, error)

// PathUnescape does the inverse transformation of [PathEscape], converting each 3-byte encoded substring of the form "%AB" into the hex-decoded byte 0xAB. It returns an error if any % is not followed by two hexadecimal digits.
func PathUnescape(s string) (string, error)

// QueryEscape escapes the string so it can be safely placed inside a [URL] query.
func QueryEscape(s string) string

// PathEscape escapes the string so it can be safely placed inside a [URL] path segment, replacing special characters (including /) with %XX sequences as needed.
func PathEscape(s string) string

// A URL represents a parsed URL (technically, a URI reference).
type URL struct{}

  // Scheme recorded by `URL`. Access this field on the url package’s `URL` value.
  Scheme string

  // encoded opaque data
  Opaque string

  // username and password information
  User *Userinfo

  // "host" or "host:port" (see Hostname and Port methods)
  Host string

  // path (relative paths may omit leading slash)
  Path string

  // fragment for references (without '#')
  Fragment string

  // RawQuery contains the encoded query values, without the initial '?'. Use URL.Query to decode the query.
  RawQuery string

  // RawPath is an optional field containing an encoded path hint. See the EscapedPath method for more details.
  RawPath string

  // RawFragment is an optional field containing an encoded fragment hint. See the EscapedFragment method for more details.
  RawFragment string

  // ForceQuery indicates whether the original URL contained a query ('?') character. When set, the String method will include a trailing '?', even when RawQuery is empty.
  ForceQuery bool

  // OmitHost indicates the URL has an empty host (authority). When set, the String method will not include the host when it is empty.
  OmitHost bool

  // EscapedPath returns the escaped form of u.Path. In general there are multiple possible escaped forms of any path. EscapedPath returns u.RawPath when it is a valid escaping of u.Path. Otherwise EscapedPath ignores u.RawPath and computes an escaped form on its own. The [URL.String] and [URL.RequestURI] methods use EscapedPath to construct their results. In general, code should call EscapedPath instead of reading u.RawPath directly.
  func (v URL) EscapedPath() string

  // EscapedFragment returns the escaped form of u.Fragment. In general there are multiple possible escaped forms of any fragment. EscapedFragment returns u.RawFragment when it is a valid escaping of u.Fragment. Otherwise EscapedFragment ignores u.RawFragment and computes an escaped form on its own. The [URL.String] method uses EscapedFragment to construct its result. In general, code should call EscapedFragment instead of reading u.RawFragment directly.
  func (v URL) EscapedFragment() string

  // String reassembles the [URL] into a valid URL string. The general form of the result is one of:
  func (v URL) String() string

  // Redacted is like [URL.String] but replaces any password with "xxxxx". Only the password in u.User is redacted.
  func (v URL) Redacted() string

  // IsAbs reports whether the [URL] is absolute. Absolute means that it has a non-empty scheme.
  func (v URL) IsAbs() bool

  // Parse parses a [URL] in the context of the receiver. The provided URL may be relative or absolute. Parse returns nil, err on parse failure, otherwise its return value is the same as [URL.ResolveReference].
  func (v URL) Parse(ref string) (*URL, error)

  // ResolveReference resolves a URI reference to an absolute URI from an absolute base URI u, per RFC 3986 Section 5.2. The URI reference may be relative or absolute. ResolveReference always returns a new [URL] instance, even if the returned URL is identical to either the base or reference. If ref is an absolute URL, then ResolveReference ignores base and returns a copy of ref.
  func (v URL) ResolveReference(ref *URL) *URL

  // Query parses RawQuery and returns the corresponding values. It silently discards malformed value pairs. To check errors use [ParseQuery].
  func (v URL) Query() Values

  // RequestURI returns the encoded path?query or opaque?query string that would be used in an HTTP request for u.
  func (v URL) RequestURI() string

  // Hostname returns u.Host, stripping any valid port number if present.
  func (v URL) Hostname() string

  // Port returns the port part of u.Host, without the leading colon.
  func (v URL) Port() string

  // Serialize the receiver to a byte slice. Check the returned error before persisting the
  // result.
  func (v URL) MarshalBinary() (text []byte, err error)

  // Append the binary form to an existing buffer. Use the returned slice since the backing
  // array may change.
  func (v URL) AppendBinary(b []byte) ([]byte, error)

  // Replace the receiver’s state from its binary representation. Check the error before
  // using the result.
  func (v URL) UnmarshalBinary(text []byte) error

  // JoinPath returns a new [URL] with the provided path elements joined to any existing path and the resulting path cleaned of any ./ or ../ elements. Any sequences of multiple / characters will be reduced to a single /. Path elements must already be in escaped form, as produced by [PathEscape].
  func (v URL) JoinPath(elem ...string) *URL

  // Clone creates a deep copy of the fields of the subject [URL].
  func (v URL) Clone() *URL

// User returns a [Userinfo] containing the provided username and no password set.
func User(username string) *Userinfo

// UserPassword returns a [Userinfo] containing the provided username and password.
func UserPassword(username, password string) *Userinfo

// The Userinfo type is an immutable encapsulation of username and password details for a [URL]. An existing Userinfo value is guaranteed to have a username set (potentially empty, as allowed by RFC 2396), and optionally a password.
type Userinfo struct{}

  // Username returns the username.
  func (v Userinfo) Username() string

  // Password returns the password in case it is set, and whether it is set.
  func (v Userinfo) Password() (string, bool)

  // String returns the encoded userinfo information in the standard form of "username[:password]".
  func (v Userinfo) String() string

// Parse parses a raw url into a [URL] structure.
func Parse(rawURL string) (*URL, error)

// ParseRequestURI parses a raw url into a [URL] structure. It assumes that url was received in an HTTP request, so the url is interpreted only as an absolute URI or an absolute path. The string url is assumed not to have a #fragment suffix. (Web browsers strip #fragment before sending the URL to a web server.)
func ParseRequestURI(rawURL string) (*URL, error)

// Values maps a string key to a list of values. It is typically used for query parameters and form values. Unlike in the http.Header map, the keys in a Values map are case-sensitive.
type Values struct{}

  // Get gets the first value associated with the given key. If there are no values associated with the key, Get returns the empty string. To access multiple values, use the map directly.
  func (v Values) Get(key string) string

  // Set sets the key to value. It replaces any existing values.
  func (v Values) Set(key, value string)

  // Add adds the value to key. It appends to any existing values associated with key.
  func (v Values) Add(key, value string)

  // Del deletes the values associated with key.
  func (v Values) Del(key string)

  // Has checks whether a given key is set.
  func (v Values) Has(key string) bool

  // Clone creates a deep copy of the subject [Values].
  func (v Values) Clone() Values

  // Encode encodes the values into “URL encoded” form ("bar=baz&foo=quux") sorted by key.
  func (v Values) Encode() string

// ParseQuery parses the URL-encoded query string and returns a map listing the values specified for each key. ParseQuery always returns a non-nil map containing all the valid query parameters found; err describes the first decoding error encountered, if any.
func ParseQuery(query string) (Values, error)

// JoinPath returns a [URL] string with the provided path elements joined to the existing path of base and the resulting path cleaned of any ./ or ../ elements. Path elements must already be in escaped form, as produced by [PathEscape].
func JoinPath(base string, elem ...string) (result string, err error)
