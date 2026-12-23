// `net.urllib` parses and assembles URLs and provides path and query escaping.
module urllib

  // debug returns a string representation of *ALL* the fields of the given URL
  pub fn (s URL) debug() string

  // escaped_path returns the escaped form of u.path.
  // In general there are multiple possible escaped forms of any path.
  // escaped_path returns u.raw_path when it is a valid escaping of u.path.
  // Otherwise escaped_path ignores u.raw_path and computes an escaped
  // form on its own.
  // The String and request_uri methods use escaped_path to construct
  // their results.
  // In general, code should call escaped_path instead of
  // reading u.raw_path directly.
  pub fn (s URL) escaped_path() string

  // hostname returns u.host, stripping any valid port number if present.
  //
  // If the result is enclosed in square brackets, as literal IPv6 addresses are,
  // the square brackets are removed from the result.
  pub fn (s URL) hostname() string

  // is_abs reports whether the URL is absolute.
  // Absolute means that it has a non-empty scheme.
  pub fn (s URL) is_abs() bool

  // parse parses a URL in the context of the receiver. The provided URL
  // may be relative or absolute. parse returns nil, err on parse
  // failure, otherwise its return value is the same as resolve_reference.
  pub fn (s URL) parse(ref string) !URL

  // port returns the port part of u.host, without the leading colon.
  // If u.host doesn't contain a port, port returns an empty string.
  pub fn (s URL) port() string

  // query parses raw_query and returns the corresponding values.
  // It silently discards malformed value pairs.
  // To check errors use parseQuery.
  pub fn (s URL) query() Values

  // request_uri returns the encoded path?query or opaque?query
  // string that would be used in an HTTP request for u.
  pub fn (s URL) request_uri() string

  // resolve_reference resolves a URI reference to an absolute URI from
  // an absolute base URI u, per RFC 3986 Section 5.2. The URI reference
  // may be relative or absolute. resolve_reference always returns a new
  // URL instance, even if the returned URL is identical to either the
  // base or reference. If ref is an absolute URL, then resolve_reference
  // ignores base and returns a copy of ref.
  pub fn (s URL) resolve_reference(ref &URL) !URL

  // set_path sets the path and raw_path fields of the URL based on the provided
  // escaped path p. It maintains the invariant that raw_path is only specified
  // when it differs from the default encoding of the path.
  // For example:
  // - set_path('/foo/bar')   will set path='/foo/bar' and raw_path=''
  // - set_path('/foo%2fbar') will set path='/foo/bar' and raw_path='/foo%2fbar'
  // set_path will return an error only if the provided path contains an invalid
  // escaping.
  pub fn (s URL) set_path(p string) !bool

  // str reassembles the URL into a valid URL string.
  // The general form of the result is one of:
  //
  // scheme:opaque?query#fragment
  // scheme://userinfo@host/path?query#fragment
  //
  // If u.opaque is non-empty, String uses the first form;
  // otherwise it uses the second form.
  // Any non-ASCII characters in host are escaped.
  // To obtain the path, String uses u.escaped_path().
  //
  // In the second form, the following rules apply:
  // - if u.scheme is empty, scheme: is omitted.
  // - if u.user is none, userinfo@ is omitted.
  // - if u.host is empty, host/ is omitted.
  // - if u.scheme and u.host are empty and u.user is nil,
  // the entire scheme://userinfo@host/ is omitted.
  // - if u.host is non-empty and u.path begins with a /,
  // the form host/path does not add its own /.
  // - if u.raw_query is empty, ?query is omitted.
  // - if u.fragment is empty, #fragment is omitted.
  pub fn (s URL) str() string

  // add adds the value to key. It appends to any existing
  // values associated with key.
  pub fn (s Values) add(key string, value string)

  // del deletes the values associated with key.
  pub fn (s Values) del(key string)

  // encode encodes the values into ``URL encoded'' form
  // ('bar=baz&foo=quux').
  // The syntx of the query string is specified in the
  // RFC173 https://datatracker.ietf.org/doc/html/rfc1738
  //
  // HTTP grammar
  //
  // httpurl        = "http://" hostport [ "/" hpath [ "?" search ]]
  // hpath          = hsegment *[ "/" hsegment ]
  // hsegment       = *[ uchar | ";" | ":" | "@" | "&" | "=" ]
  // search         = *[ uchar | ";" | ":" | "@" | "&" | "=" ]
  pub fn (s Values) encode() string

  // get gets the first value associated with the given key.
  // If there are no values associated with the key, get returns
  // none.
  pub fn (s Values) get(key string) ?string

  // get_all gets the all the values associated with the given key.
  // If there are no values associated with the key, get returns
  // a empty []string.
  pub fn (s Values) get_all(key string) []string

  // set sets the key to value. It replaces any existing
  // values, or create a new bucket with the new key if it is missed.
  pub fn (s Values) set(key string, value string)

  // return a map <key []value> of the query string
  pub fn (s Values) to_map() map[string][]string

  // return the list of values in the query string
  pub fn (s Values) values() []string
  // Ishex using the `net.urllib` API. Import `net.urllib` and call `urllib.ishex`.
  pub fn ishex(c u8) bool

  // join_host_port joins host and port into a network address of the form
  // `host:port`. The colon is retained when port is empty. IPv6 addresses are
  // bracketed, and an already bracketed host is preserved. No validation or
  // service-name resolution is performed.
  pub fn join_host_port(host string, port string) string

  // new_values returns a new Values struct for creating
  // urlencoded query string parameters. it can also be to
  // post form data with application/x-www-form-urlencoded.
  // values.encode() will return the encoded data
  pub fn new_values() Values

  // parse parses rawurl into a URL structure.
  // IPv6 zone identifiers permit escaped percent signs (%25) and spaces (%20),
  // including at the end of the zone. Invalid or prohibited escapes return an error.
  //
  // The rawurl may be relative (a path, without a host) or absolute
  // (starting with a scheme). Trying to parse a hostname and path
  // without a scheme is invalid but may not necessarily return an
  // error, due to parsing ambiguities.
  // A literal colon in userinfo sets the password, even when it is empty.
  // Percent-encoded colons do not act as userinfo separators.
  pub fn parse(rawurl string) !URL

  // Values maps a string key to a list of values.
  // It is typically used for query parameters and form values.
  // Unlike in the http.Header map, the keys in a Values map
  // are case-sensitive.
  // parseQuery parses the URL-encoded query string and returns
  // a map listing the values specified for each key.
  // parseQuery always returns a non-nil map containing all the
  // valid query parameters found; err describes the first decoding error
  // encountered, if any.
  //
  // Query is expected to be a list of key=value settings separated by
  // ampersands or semicolons. A setting without an equals sign is
  // interpreted as a key set to an empty value.
  pub fn parse_query(query string) !Values

  // parse_request_uri parses rawurl into a URL structure for an HTTP request.
  // It accepts only absolute URIs or absolute paths and preserves leading `//`
  // sequences as part of the path for request targets.
  // The string rawurl is assumed not to have a #fragment suffix.
  // (Web browsers strip #fragment before sending the URL to a web server.)
  pub fn parse_request_uri(rawurl string) !URL

  // path_escape escapes the string so it can be safely placed inside a URL path segment,
  // replacing special characters (including /) with %XX sequences as needed.
  pub fn path_escape(s string) string

  // path_unescape does the inverse transformation of path_escape,
  // converting each 3-byte encoded substring of the form '%AB' into the
  // hex-decoded byte 0xAB. It returns an error if any % is not followed
  // by two hexadecimal digits.
  //
  // path_unescape is identical to query_unescape except that it does not
  // unescape '+' to ' ' (space).
  pub fn path_unescape(s string) !string

  // query_escape escapes the string so it can be safely placed
  // inside a URL query.
  pub fn query_escape(s string) string

  // query_unescape does the inverse transformation of query_escape,
  // converting each 3-byte encoded substring of the form '%AB' into the
  // hex-decoded byte 0xAB.
  // It returns an error if any % is not followed by two hexadecimal
  // digits.
  pub fn query_unescape(s string) !string

  // split_host_port separates host and port. If the port is not valid, it returns
  // the entire input as host, and it doesn't check the validity of the host.
  // Per RFC 3986, it requires ports to be numeric.
  pub fn split_host_port(hostport string) (string, string)

  // user returns a Userinfo containing the provided username
  // and no password set.
  pub fn user(username string) Userinfo

  // valid_userinfo reports whether s is a valid userinfo string per RFC 3986
  // Section 3.2.1:
  // ```
  // userinfo    = *( unreserved / pct-encoded / sub-delims / ':' )
  // unreserved  = ALPHA / DIGIT / '-' / '.' / '_' / '~'
  // sub-delims  = '!' / '$' / '&' / ''' / '(' / ')'
  //             / '*' / '+' / ',' / ';' / '='
  // ```
  //
  // It doesn't validate pct-encoded. The caller does that via fn unescape.
  pub fn valid_userinfo(s string) bool
  // Represents query value in `net.urllib`. Inspect `key` and `value` on an instance.
  pub struct QueryValue {
  pub:
    // Lookup key identifying the entry in `QueryValue`.
    key string
    // Value stored in this `QueryValue` entry, represented by `string`.
    value string
  }

  // A URL represents a parsed URL (technically, a URI reference).
  // The general form represented is:
  // [scheme:][//[userinfo@]host][/]path[?query][#fragment]
  // URLs that do not start with a slash after the scheme are interpreted as:
  // scheme:opaque[?query][#fragment]
  //
  // Note that the path field is stored in decoded form: /%47%6f%2f becomes /Go/.
  // A consequence is that it is impossible to tell which slashes in the path were
  // slashes in the raw URL and which were %2f. This distinction is rarely important,
  // but when it is, the code should use raw_path, an optional field which only gets
  // set if the default encoding is different from path.
  //
  // URL's String method uses the escaped_path method to obtain the path. See the
  // escaped_path method for more details.
  pub struct URL {
  pub:

    // append a query ('?') even if raw_query is empty
    force_query bool

    // fragment for references, without '#'
    fragment string

    // host or host:port
    host string

    // encoded opaque data
    opaque string

    // path (relative paths may omit leading slash)
    path string

    // encoded path hint (see escaped_path method)
    raw_path string

    // encoded query values, without '?'
    raw_query string
    // URI scheme used to interpret the address for `URL`. Used by `debug()` and `str()`.
    scheme string

    // username and password information
    user ?Userinfo
  }

  // The Userinfo type is an immutable encapsulation of username and
  // password details for a URL. An existing Userinfo value is guaranteed
  // to have a username set (potentially empty, as allowed by RFC 2396),
  // and optionally a password.
  pub struct Userinfo {
  pub:
    // Password of `Userinfo`. Returned by `urllib.user()`.
    password string
    // Flag indicating password set for `Userinfo`. Example initializer: `password_set: false`.
    password_set bool
    // Username of `Userinfo`. Returned by `urllib.user()`.
    username string
  }
  // Represents values in `net.urllib`. Returned by `urllib.URL.query()` and `urllib.new_values()`.
  pub struct Values {
  pub:
    // Data of `Values`. Used by `encode()` and `get()`.
    data []QueryValue
    // Number of units tracked by `Values`. Use this count when iterating over the corresponding data. Used by `encode()` and `add()`.
    len int
  }
