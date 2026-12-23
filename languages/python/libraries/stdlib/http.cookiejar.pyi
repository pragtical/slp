"""
HTTP cookie handling for web clients.
"""

class LoadError(OSError):
  """
  Instances of `FileCookieJar` raise this exception on failure to load cookies from a file.  `LoadError` is a subclass of `OSError`.
  """

class CookieJar:
  """
  Collection of HTTP cookies.
  """

  non_word_re: ClassVar[Pattern[str]]
  """
  Class attribute. Access it on the class with `http.cookiejar.CookieJar.non_word_re`.
  """

  quote_re: ClassVar[Pattern[str]]
  """
  Class attribute. Access it on the class with `http.cookiejar.CookieJar.quote_re`.
  """

  strict_domain_re: ClassVar[Pattern[str]]
  """
  Class attribute. Access it on the class with `http.cookiejar.CookieJar.strict_domain_re`.
  """

  domain_re: ClassVar[Pattern[str]]
  """
  Class attribute. Access it on the class with `http.cookiejar.CookieJar.domain_re`.
  """

  dots_re: ClassVar[Pattern[str]]
  """
  Class attribute. Access it on the class with `http.cookiejar.CookieJar.dots_re`.
  """

  magic_re: ClassVar[Pattern[str]]
  """
  Class attribute. Access it on the class with `http.cookiejar.CookieJar.magic_re`.
  """

  def add_cookie_header(self, request: Request) -> None:
    """
    Add correct Cookie: header to request (urllib.request.Request object).
    """
    ...

  def extract_cookies(self, response: HTTPResponse, request: Request) -> None:
    """
    Extract cookies from response, where allowable given the request.
    """
    ...

  def set_policy(self, policy: CookiePolicy) -> None:
    """
    Set the `CookiePolicy` instance to be used.
    """
    ...

  def make_cookies(self, response: HTTPResponse, request: Request) -> Sequence[Cookie]:
    """
    Return sequence of Cookie objects extracted from response object.
    """
    ...

  def set_cookie(self, cookie: Cookie) -> None:
    """
    Set a cookie, without checking whether or not it should be set.
    """
    ...

  def set_cookie_if_ok(self, cookie: Cookie, request: Request) -> None:
    """
    Set a cookie if policy says it's OK to do so.
    """
    ...

  def clear(self, domain: str | None=None, path: str | None=None, name: str | None=None) -> None:
    """
    Clear some cookies.
    """
    ...

  def clear_session_cookies(self) -> None:
    """
    Discard all session cookies.
    """
    ...

  def clear_expired_cookies(self) -> None:
    """
    Discard all expired cookies.
    """
    ...

class FileCookieJar(CookieJar):
  """
  CookieJar that can be loaded from and saved to a file.
  """

  filename: str | None
  """
  Filename of default file in which to keep cookies.  This attribute may be assigned to.
  """

  delayload: bool
  """
  If true, load cookies lazily from disk.  This attribute should not be assigned to.  This is only a hint, since this only affects performance, not behaviour (unless the cookies on disk are changing). A `CookieJar` object may ignore it.  None of the `FileCookieJar` classes included in the standard library lazily loads cookies.
  """

  def save(self, filename: str | None=None, ignore_discard: bool=False, ignore_expires: bool=False) -> None:
    """
    Save cookies to a file.
    """
    ...

  def load(self, filename: str | None=None, ignore_discard: bool=False, ignore_expires: bool=False) -> None:
    """
    Load cookies from a file.
    """
    ...

  def revert(self, filename: str | None=None, ignore_discard: bool=False, ignore_expires: bool=False) -> None:
    """
    Clear all cookies and reload cookies from a saved file.
    """
    ...

class MozillaCookieJar(FileCookieJar):
  """
  WARNING: you may want to backup your browser's cookies file if you use this class to save cookies. I *think* it works, but there have been bugs in the past!
  """

class LWPCookieJar(FileCookieJar):
  """
  The LWPCookieJar saves a sequence of "Set-Cookie3" lines. "Set-Cookie3" is the format used by the libwww-perl library, not known to be compatible with any browser, but which is easy to read and doesn't lose information about RFC 2965 cookies.
  """

  def as_lwp_str(self, ignore_discard: bool=True, ignore_expires: bool=True) -> str:
    """
    ignore_discard and ignore_expires: see docstring for FileCookieJar.save
    """
    ...

class CookiePolicy:
  """
  Defines which cookies get accepted from and returned to server.
  """

  netscape: bool
  """
  Implement Netscape protocol.
  """

  rfc2965: bool
  """
  Implement `2965` protocol.
  """

  hide_cookie2: bool
  """
  Don't add `Cookie2` header to requests (the presence of this header indicates to the server that we understand `2965` cookies).
  """

  def set_ok(self, cookie: Cookie, request: Request) -> bool:
    """
    Return true if (and only if) cookie should be accepted from server.
    """
    ...

  def return_ok(self, cookie: Cookie, request: Request) -> bool:
    """
    Return true if (and only if) cookie should be returned to server.
    """
    ...

  def domain_return_ok(self, domain: str, request: Request) -> bool:
    """
    Return false if cookies should not be returned, given cookie domain.
    """
    ...

  def path_return_ok(self, path: str, request: Request) -> bool:
    """
    Return false if cookies should not be returned, given cookie path.
    """
    ...

class DefaultCookiePolicy(CookiePolicy):
  """
  Implements the standard rules for accepting and returning cookies.
  """

  rfc2109_as_netscape: bool
  """
  If true, request that the `CookieJar` instance downgrade `2109` cookies (that is, cookies received in a `Set-Cookie` header with a version cookie-attribute of 1) to Netscape cookies by setting the version attribute of the `Cookie` instance to 0.  The default value is `None`, in which case RFC 2109 cookies are downgraded if and only if `2965` handling is turned off.  Therefore, RFC 2109 cookies are downgraded by default.
  """

  strict_domain: bool
  """
  Don't allow sites to set two-component domains with country-code top-level domains like `.co.uk`, `.gov.uk`, `.co.nz`.etc.  This is far from perfect and isn't guaranteed to work!
  """

  strict_rfc2965_unverifiable: bool
  """
  Follow `2965` rules on unverifiable transactions (usually, an unverifiable transaction is one resulting from a redirect or a request for an image hosted on another site).  If this is false, cookies are *never* blocked on the basis of verifiability
  """

  strict_ns_unverifiable: bool
  """
  Apply `2965` rules on unverifiable transactions even to Netscape cookies.
  """

  strict_ns_domain: int
  """
  Flags indicating how strict to be with domain-matching rules for Netscape cookies.  See below for acceptable values.
  """

  strict_ns_set_initial_dollar: bool
  """
  Ignore cookies in Set-Cookie: headers that have names starting with `'$'`.
  """

  strict_ns_set_path: bool
  """
  Don't allow setting cookies whose path doesn't path-match request URI.
  """

  DomainStrictNoDots: ClassVar[int]
  """
  When setting cookies, the 'host prefix' must not contain a dot (for example, `www.foo.bar.com` can't set a cookie for `.bar.com`, because `www.foo` contains a dot).
  """

  DomainStrictNonDomain: ClassVar[int]
  """
  Cookies that did not explicitly specify a `domain` cookie-attribute can only be returned to a domain equal to the domain that set the cookie (for example, `spam.example.com` won't be returned cookies from `example.com` that had no `domain` cookie-attribute).
  """

  DomainRFC2965Match: ClassVar[int]
  """
  When setting cookies, require a full `2965` domain-match.
  """

  DomainLiberal: ClassVar[int]
  """
  Equivalent to 0 (that is, all of the above Netscape domain strictness flags switched off).
  """

  DomainStrict: ClassVar[int]
  """
  Equivalent to `DomainStrictNoDots|DomainStrictNonDomain`.
  """

  def blocked_domains(self) -> tuple[str, ...]:
    """
    Return the sequence of blocked domains (as a tuple).
    """
    ...

  def set_blocked_domains(self, blocked_domains: Sequence[str]) -> None:
    """
    Set the sequence of blocked domains.
    """
    ...

  def is_blocked(self, domain: str) -> bool:
    """
    Return `True` if *domain* is on the blocklist for setting or receiving cookies.
    """
    ...

  def allowed_domains(self) -> tuple[str, ...] | None:
    """
    Return None, or the sequence of allowed domains (as a tuple).
    """
    ...

  def set_allowed_domains(self, allowed_domains: Sequence[str] | None) -> None:
    """
    Set the sequence of allowed domains, or None.
    """
    ...

  def is_not_allowed(self, domain: str) -> bool:
    """
    Return `True` if *domain* is not on the allowlist for setting or receiving cookies.
    """
    ...

  def set_ok_version(self, cookie: Cookie, request: Request) -> bool:
    """
    Set ok version for `DefaultCookiePolicy`.
    """
    ...

  def set_ok_verifiability(self, cookie: Cookie, request: Request) -> bool:
    """
    Set ok verifiability for `DefaultCookiePolicy`.
    """
    ...

  def set_ok_name(self, cookie: Cookie, request: Request) -> bool:
    """
    Set ok name for `DefaultCookiePolicy`.
    """
    ...

  def set_ok_path(self, cookie: Cookie, request: Request) -> bool:
    """
    Set ok path for `DefaultCookiePolicy`.
    """
    ...

  def set_ok_domain(self, cookie: Cookie, request: Request) -> bool:
    """
    Set ok domain for `DefaultCookiePolicy`.
    """
    ...

  def set_ok_port(self, cookie: Cookie, request: Request) -> bool:
    """
    Set ok port for `DefaultCookiePolicy`.
    """
    ...

  def return_ok_version(self, cookie: Cookie, request: Request) -> bool:
    """
    Return ok version for `DefaultCookiePolicy`. For a `DefaultCookiePolicy` instance, call `obj.return_ok_version(cookie, request)`.
    """
    ...

  def return_ok_verifiability(self, cookie: Cookie, request: Request) -> bool:
    """
    Return ok verifiability for `DefaultCookiePolicy`. For a `DefaultCookiePolicy` instance, call `obj.return_ok_verifiability(cookie, request)`.
    """
    ...

  def return_ok_secure(self, cookie: Cookie, request: Request) -> bool:
    """
    Return ok secure for `DefaultCookiePolicy`. For a `DefaultCookiePolicy` instance, call `obj.return_ok_secure(cookie, request)`.
    """
    ...

  def return_ok_expires(self, cookie: Cookie, request: Request) -> bool:
    """
    Return ok expires for `DefaultCookiePolicy`. For a `DefaultCookiePolicy` instance, call `obj.return_ok_expires(cookie, request)`.
    """
    ...

  def return_ok_port(self, cookie: Cookie, request: Request) -> bool:
    """
    Return ok port for `DefaultCookiePolicy`. For a `DefaultCookiePolicy` instance, call `obj.return_ok_port(cookie, request)`.
    """
    ...

  def return_ok_domain(self, cookie: Cookie, request: Request) -> bool:
    """
    Return ok domain for `DefaultCookiePolicy`. For a `DefaultCookiePolicy` instance, call `obj.return_ok_domain(cookie, request)`.
    """
    ...

class Cookie:
  """
  This class represents both Netscape and RFC 2965 cookies.
  """

  version: int | None
  """
  Integer or `None`.  Netscape cookies have `version` 0. `2965` and
  """

  name: str
  """
  Cookie name (a string).
  """

  value: str | None
  """
  Cookie value (a string), or `None`.
  """

  port: str | None
  """
  String representing a port or a set of ports (for example, '80', or '80,8080'), or `None`.
  """

  path: str
  """
  Cookie path (a string, for example, `'/acme/rocket_launchers'`).
  """

  path_specified: bool
  """
  Read `value.path_specified` on a `Cookie` instance. The annotated type is `bool`.
  """

  secure: bool
  """
  `True` if cookie should only be returned over a secure connection.
  """

  expires: int | None
  """
  Integer expiry date in seconds since epoch, or `None`.  See also the
  """

  discard: bool
  """
  `True` if this is a session cookie.
  """

  comment: str | None
  """
  String comment from the server explaining the function of this cookie, or `None`.
  """

  comment_url: str | None
  """
  URL linking to a comment from the server explaining the function of this cookie, or `None`.
  """

  rfc2109: bool
  """
  `True` if this cookie was received as an `2109` cookie (that is, the cookie arrived in a `Set-Cookie` header, and the value of the Version cookie-attribute in that header was 1).  This attribute is provided because
  """

  port_specified: bool
  """
  `True` if a port or set of ports was explicitly specified by the server (in the
  """

  domain: str
  """
  Cookie domain (a string).
  """

  domain_specified: bool
  """
  `True` if a domain was explicitly specified by the server.
  """

  domain_initial_dot: bool
  """
  `True` if the domain explicitly specified by the server began with a dot (`'.'`).
  """

  def has_nonstandard_attr(self, name: str) -> bool:
    """
    Return `True` if cookie has the named cookie-attribute.
    """
    ...

  def get_nonstandard_attr(self, name: str) -> str | None:
    """
    If cookie has the named cookie-attribute, return its value. Otherwise, return *default*.
    """
    ...

  def get_nonstandard_attr(self, name: str, default: _T) -> str | _T:
    """
    If cookie has the named cookie-attribute, return its value. Otherwise, return *default*.
    """
    ...

  def set_nonstandard_attr(self, name: str, value: str) -> None:
    """
    Set the value of the named cookie-attribute.
    """
    ...

  def is_expired(self, now: int | None=None) -> bool:
    """
    `True` if cookie has passed the time at which the server requested it should expire.  If *now* is given (in seconds since the epoch), return whether the cookie has expired at the specified time.
    """
    ...
