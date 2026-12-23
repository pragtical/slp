"""
An extensible library for opening URLs using a variety of protocols
"""

def urlopen(url: str | Request, data: _DataType | None=None, timeout: float | None=..., *, context: ssl.SSLContext | None=None) -> _UrlopenRet:
  """
  Open the URL url, which can be either a string or a Request object.
  """
  ...

def urlopen(url: str | Request, data: _DataType | None=None, timeout: float | None=..., *, cafile: None=None, capath: None=None, cadefault: Literal[False]=False, context: ssl.SSLContext | None=None) -> _UrlopenRet:
  """
  Open the URL url, which can be either a string or a Request object.
  """
  ...

def urlopen(url: str | Request, data: _DataType | None=None, timeout: float | None=..., *, cafile: StrOrBytesPath | None=None, capath: StrOrBytesPath | None=None, cadefault: bool=False, context: None=None) -> _UrlopenRet:
  """
  Open the URL url, which can be either a string or a Request object.
  """
  ...

def install_opener(opener: OpenerDirector | None) -> None:
  """
  Install an `OpenerDirector` instance as the default global opener. Installing an opener is only necessary if you want urlopen to use that opener; otherwise, simply call `OpenerDirector.open` instead of
  """
  ...

def build_opener(*handlers: BaseHandler | Callable[[], BaseHandler]) -> OpenerDirector:
  """
  Create an opener object from a list of handlers.
  """
  ...

def url2pathname(url: str, *, require_scheme: bool=False, resolve_host: bool=False) -> str:
  """
  Convert the given file URL to a local file system path.
  """
  ...

def pathname2url(pathname: str, *, add_scheme: bool=False) -> str:
  """
  Convert the given local file system path to a file URL.
  """
  ...

def url2pathname(pathname: str) -> str:
  """
  Convert the given file URL to a local file system path.
  """
  ...

def pathname2url(pathname: str) -> str:
  """
  Convert the given local file system path to a file URL.
  """
  ...

def getproxies() -> dict[str, str]:
  """
  Scan the environment for variables named <scheme>_proxy; this seems to be the standard convention.
  """
  ...

def getproxies_environment() -> dict[str, str]:
  """
  Scan the environment for variables named <scheme>_proxy; this seems to be the standard convention.
  """
  ...

def parse_http_list(s: str) -> list[str]:
  """
  Parse lists as described by RFC 2068 Section 2.
  """
  ...

def parse_keqv_list(l: list[str]) -> dict[str, str]:
  """
  Parse list of key=value strings where keys are not duplicated.
  """
  ...

def proxy_bypass(host: str) -> Any:
  """
  Test if proxies should not be used for a particular host.
  """
  ...

def proxy_bypass(host: str, proxies: Mapping[str, str] | None=None) -> Any:
  """
  Test if proxies should not be used for a particular host.
  """
  ...

class Request:
  """
  This class is an abstraction of a URL request.
  """

  full_url: str
  """
  The original URL passed to the constructor.
  """

  def full_url(self, value: str) -> None:
    """
    The original URL passed to the constructor.
    """
    ...

  def full_url(self) -> None:
    """
    The original URL passed to the constructor.
    """
    ...

  type: str
  """
  The URI scheme.
  """

  host: str
  """
  The URI authority, typically a host, but may also contain a port separated by a colon.
  """

  origin_req_host: str
  """
  The original host for the request, without port.
  """

  selector: str
  """
  The URI path.  If the `Request` uses a proxy, then selector will be the full URL that is passed to the proxy.
  """

  data: _DataType
  """
  The entity body for the request, or `None` if not specified.
  """

  headers: MutableMapping[str, str]
  """
  Read `value.headers` on a `Request` instance. The annotated type is `MutableMapping[str, str]`.
  """

  unredirected_hdrs: dict[str, str]
  """
  Read `value.unredirected_hdrs` on a `Request` instance. The annotated type is `dict[str, str]`.
  """

  unverifiable: bool
  """
  boolean, indicates whether the request is unverifiable as defined by `2965`.
  """

  method: str | None
  """
  The HTTP request method to use.  By default its value is `None`, which means that `Request.get_method` will do its normal computation of the method to be used.  Its value can be set (thus overriding the default computation in `Request.get_method`) either by providing a default value by setting it at the class level in a `Request` subclass, or by passing a value in to the `Request` constructor via the *method* argument.
  """

  timeout: float | None
  """
  Read `value.timeout` on a `Request` instance. Handle `None` before using the value.
  """

  def get_method(self) -> str:
    """
    Return a string indicating the HTTP request method.
    """
    ...

  def add_header(self, key: str, val: str) -> None:
    """
    Add another header to the request.  Headers are currently ignored by all handlers except HTTP handlers, where they are added to the list of headers sent to the server.  Note that there cannot be more than one header with the same name, and later calls will overwrite previous calls in case the *key* collides.
    """
    ...

  def add_unredirected_header(self, key: str, val: str) -> None:
    """
    Add a header that will not be added to a redirected request.
    """
    ...

  def has_header(self, header_name: str) -> bool:
    """
    Return whether the instance has the named header (checks both regular and unredirected).
    """
    ...

  def remove_header(self, header_name: str) -> None:
    """
    Remove named header from the request instance (both from regular and unredirected headers).
    """
    ...

  def get_full_url(self) -> str:
    """
    Return the URL given in the constructor.
    """
    ...

  def set_proxy(self, host: str, type: str) -> None:
    """
    Prepare the request by connecting to a proxy server. The *host* and *type* will replace those of the instance, and the instance's selector will be the original URL given in the constructor.
    """
    ...

  def get_header(self, header_name: str) -> str | None:
    """
    Return the value of the given header. If the header is not present, return the default value.
    """
    ...

  def get_header(self, header_name: str, default: _T) -> str | _T:
    """
    Return the value of the given header. If the header is not present, return the default value.
    """
    ...

  def header_items(self) -> list[tuple[str, str]]:
    """
    Return a list of tuples (header_name, header_value) of the Request headers.
    """
    ...

  def has_proxy(self) -> bool:
    """
    Returns `self.selector == self.full_url`.
    """
    ...

class OpenerDirector:
  """
  The `OpenerDirector` class opens URLs via `BaseHandler`\\ s chained together. It manages the chaining of handlers, and recovery from errors.
  """

  addheaders: list[tuple[str, str]]
  """
  Read `value.addheaders` on a `OpenerDirector` instance. The annotated type is `list[tuple[str, str]]`.
  """

  def add_handler(self, handler: BaseHandler) -> None:
    """
    *handler* should be an instance of `BaseHandler`.  The following methods are searched, and added to the possible chains (note that HTTP errors are a special case).  Note that, in the following, *protocol* should be replaced with the actual protocol to handle, for example `http_response` would be the HTTP protocol response handler.  Also *type* should be replaced with the actual HTTP code, for example `http_error_404` would handle HTTP 404 errors.
    """
    ...

  def open(self, fullurl: str | Request, data: _DataType=None, timeout: float | None=...) -> _UrlopenRet:
    """
    Open the given *url* (which can be a request object or a string), optionally passing the given *data*. Arguments, return values and exceptions raised are the same as those of `urlopen` (which simply calls the `open` method on the currently installed global `OpenerDirector`).  The optional *timeout* parameter specifies a timeout in seconds for blocking operations like the connection attempt (if not specified, the global default timeout setting will be used).
    """
    ...

  def error(self, proto: str, *args: Any) -> _UrlopenRet:
    """
    Handle an error of the given protocol. This will call the registered error handlers for the given protocol with the given arguments (which are protocol specific). The HTTP protocol is a special case which uses the HTTP response code to determine the specific error handler; refer to the `!http_error_\\<type\\>` methods of the handler classes.
    """
    ...

  def close(self) -> None:
    """
    Remove any parents.
    """
    ...

class BaseHandler:
  """
  This is the base class for all registered handlers --- and handles only the simple mechanics of registration.
  """

  handler_order: ClassVar[int]
  """
  Class attribute. Access it on the class with `urllib.request.BaseHandler.handler_order`.
  """

  parent: OpenerDirector
  """
  A valid `OpenerDirector`, which can be used to open using a different protocol, or handle errors.
  """

  def add_parent(self, parent: OpenerDirector) -> None:
    """
    Add a director as parent.
    """
    ...

  def close(self) -> None:
    """
    Remove any parents.
    """
    ...

class HTTPDefaultErrorHandler(BaseHandler):
  """
  A class which defines a default handler for HTTP error responses; all responses are turned into `urllib.error.HTTPError` exceptions.
  """

  def http_error_default(self, req: Request, fp: IO[bytes], code: int, msg: str, hdrs: HTTPMessage) -> HTTPError:
    """
    This method is *not* defined in `BaseHandler`, but subclasses should override it if they intend to provide a catch-all for otherwise unhandled HTTP errors. It will be called automatically by the `OpenerDirector` getting the error, and should not normally be called in other circumstances.
    """
    ...

class HTTPRedirectHandler(BaseHandler):
  """
  A class to handle redirections.
  """

  max_redirections: ClassVar[int]
  """
  Class attribute. Access it on the class with `urllib.request.HTTPRedirectHandler.max_redirections`.
  """

  max_repeats: ClassVar[int]
  """
  Class attribute. Access it on the class with `urllib.request.HTTPRedirectHandler.max_repeats`.
  """

  inf_msg: ClassVar[str]
  """
  Class attribute. Access it on the class with `urllib.request.HTTPRedirectHandler.inf_msg`.
  """

  def redirect_request(self, req: Request, fp: IO[bytes], code: int, msg: str, headers: HTTPMessage, newurl: str) -> Request | None:
    """
    Return a Request or None in response to a redirect.
    """
    ...

  def http_error_301(self, req: Request, fp: IO[bytes], code: int, msg: str, headers: HTTPMessage) -> _UrlopenRet | None:
    """
    Redirect to the `Location:` or `URI:` URL.  This method is called by the parent `OpenerDirector` when getting an HTTP 'moved permanently' response.
    """
    ...

  def http_error_302(self, req: Request, fp: IO[bytes], code: int, msg: str, headers: HTTPMessage) -> _UrlopenRet | None:
    """
    The same as `http_error_301`, but called for the 'found' response.
    """
    ...

  def http_error_303(self, req: Request, fp: IO[bytes], code: int, msg: str, headers: HTTPMessage) -> _UrlopenRet | None:
    """
    The same as `http_error_301`, but called for the 'see other' response.
    """
    ...

  def http_error_307(self, req: Request, fp: IO[bytes], code: int, msg: str, headers: HTTPMessage) -> _UrlopenRet | None:
    """
    The same as `http_error_301`, but called for the 'temporary redirect' response. It does not allow changing the request method from `POST` to `GET`.
    """
    ...

  def http_error_308(self, req: Request, fp: IO[bytes], code: int, msg: str, headers: HTTPMessage) -> _UrlopenRet | None:
    """
    The same as `http_error_301`, but called for the 'permanent redirect' response. It does not allow changing the request method from `POST` to `GET`.
    """
    ...

class HTTPCookieProcessor(BaseHandler):
  """
  A class to handle HTTP Cookies.
  """

  cookiejar: CookieJar
  """
  The `http.cookiejar.CookieJar` in which cookies are stored.
  """

  def http_request(self, request: Request) -> Request:
    """
    Prepare the request before opening the URL, including protocol-specific headers needed by the handler.
    """
    ...

  def http_response(self, request: Request, response: HTTPResponse) -> HTTPResponse:
    """
    Process HTTP error responses.
    """
    ...

  def https_request(self, request: Request) -> Request:
    """
    Prepare the request before opening the URL, including protocol-specific headers needed by the handler.
    """
    ...

  def https_response(self, request: Request, response: HTTPResponse) -> HTTPResponse:
    """
    Process HTTPS error responses.
    """
    ...

class ProxyHandler(BaseHandler):
  """
  Cause requests to go through a proxy. If *proxies* is given, it must be a dictionary mapping protocol names to URLs of proxies. The default is to read the list of proxies from the environment variables `<protocol>_proxy`.  If no proxy environment variables are set, then in a Windows environment proxy settings are obtained from the registry's Internet Settings section, and in a macOS environment proxy information is retrieved from the System Configuration Framework.
  """

  def proxy_open(self, req: Request, proxy: str, type: str) -> _UrlopenRet | None:
    """
    Route the request through the configured proxy for its URL scheme.
    """
    ...

class HTTPPasswordMgr:
  """
  Keep a database of  `(realm, uri) -> (user, password)` mappings.
  """

  def add_password(self, realm: str, uri: str | Sequence[str], user: str, passwd: str) -> None:
    """
    *uri* can be either a single URI, or a sequence of URIs. *realm*, *user* and *passwd* must be strings. This causes `(user, passwd)` to be used as authentication tokens when authentication for *realm* and a super-URI of any of the given URIs is given. If a URI includes a scheme, its credentials only match authentication URIs with the same scheme or no scheme. A URI without a scheme matches authentication URIs with any scheme.
    """
    ...

  def find_user_password(self, realm: str, authuri: str) -> tuple[str | None, str | None]:
    """
    Get user/password for given realm and URI, if any.  This method will return `(None, None)` if there is no matching user/password.
    """
    ...

  def is_suburi(self, base: str, test: str) -> bool:
    """
    Check if test is below base in a URI tree
    """
    ...

  def reduce_uri(self, uri: str, default_port: bool=True) -> tuple[str, str]:
    """
    Accept authority or URI and extract only the authority and path.
    """
    ...

class HTTPPasswordMgrWithDefaultRealm(HTTPPasswordMgr):
  """
  Keep a database of  `(realm, uri) -> (user, password)` mappings. A realm of `None` is considered a catch-all realm, which is searched if no other realm fits.
  """

  def add_password(self, realm: str | None, uri: str | Sequence[str], user: str, passwd: str) -> None:
    """
    *uri* can be either a single URI, or a sequence of URIs. *realm*, *user* and *passwd* must be strings. This causes `(user, passwd)` to be used as authentication tokens when authentication for *realm* and a super-URI of any of the given URIs is given. If a URI includes a scheme, its credentials only match authentication URIs with the same scheme or no scheme. A URI without a scheme matches authentication URIs with any scheme.
    """
    ...

  def find_user_password(self, realm: str | None, authuri: str) -> tuple[str | None, str | None]:
    """
    Get user/password for given realm and URI, if any. This method will return `(None, None)` if there is no matching user/password.
    """
    ...

class HTTPPasswordMgrWithPriorAuth(HTTPPasswordMgrWithDefaultRealm):
  """
  A variant of `HTTPPasswordMgrWithDefaultRealm` that also has a database of `uri -> is_authenticated` mappings.  Can be used by a BasicAuth handler to determine when to send authentication credentials immediately instead of waiting for a `401` response first.
  """

  def add_password(self, realm: str | None, uri: str | Sequence[str], user: str, passwd: str, is_authenticated: bool=False) -> None:
    """
    *realm*, *uri*, *user*, *passwd* are as for
    """
    ...

  def update_authenticated(self, uri: str | Sequence[str], is_authenticated: bool=False) -> None:
    """
    Update the `is_authenticated` flag for the given *uri* or list of URIs.
    """
    ...

  def is_authenticated(self, authuri: str) -> bool | None:
    """
    Returns the current state of the `is_authenticated` flag for the given URI.
    """
    ...

class AbstractBasicAuthHandler:
  """
  This is a mixin class that helps with HTTP authentication, both to the remote host and to a proxy. *password_mgr*, if given, should be something that is compatible with `HTTPPasswordMgr`; refer to section
  """

  rx: ClassVar[Pattern[str]]
  """
  Class attribute. Access it on the class with `urllib.request.AbstractBasicAuthHandler.rx`.
  """

  passwd: HTTPPasswordMgr
  """
  Read `value.passwd` on a `AbstractBasicAuthHandler` instance. The annotated type is `HTTPPasswordMgr`.
  """

  add_password: Callable[[str, str | Sequence[str], str, str], None]
  """
  Read `value.add_password` on a `AbstractBasicAuthHandler` instance. Handle `None` before using the value.
  """

  def http_error_auth_reqed(self, authreq: str, host: str, req: Request, headers: HTTPMessage) -> None:
    """
    Handle an authentication request by getting a user/password pair, and re-trying the request.  *authreq* should be the name of the header where the information about the realm is included in the request, *host* specifies the URL and path to authenticate for, *req* should be the (failed) `Request` object, and *headers* should be the error headers.
    """
    ...

  def http_request(self, req: Request) -> Request:
    """
    Prepare the request before opening the URL, including protocol-specific headers needed by the handler.
    """
    ...

  def http_response(self, req: Request, response: HTTPResponse) -> HTTPResponse:
    """
    Process HTTP error responses.
    """
    ...

  def https_request(self, req: Request) -> Request:
    """
    Prepare the request before opening the URL, including protocol-specific headers needed by the handler.
    """
    ...

  def https_response(self, req: Request, response: HTTPResponse) -> HTTPResponse:
    """
    Process HTTPS error responses.
    """
    ...

  def retry_http_basic_auth(self, host: str, req: Request, realm: str) -> _UrlopenRet | None:
    """
    Retry the request using the HTTP basic auth challenge. Return the handler’s response if credentials are available.
    """
    ...

class HTTPBasicAuthHandler(AbstractBasicAuthHandler, BaseHandler):
  """
  Handle authentication with the remote host. *password_mgr*, if given, should be something that is compatible with `HTTPPasswordMgr`; refer to section `http-password-mgr` for information on the interface that must be supported. HTTPBasicAuthHandler will raise a `ValueError` when presented with a wrong Authentication scheme.
  """

  auth_header: ClassVar[str]
  """
  Class attribute. Access it on the class with `urllib.request.HTTPBasicAuthHandler.auth_header`.
  """

  def http_error_401(self, req: Request, fp: IO[bytes], code: int, msg: str, headers: HTTPMessage) -> _UrlopenRet | None:
    """
    Retry the request with authentication information, if available.
    """
    ...

class ProxyBasicAuthHandler(AbstractBasicAuthHandler, BaseHandler):
  """
  Handle authentication with the proxy. *password_mgr*, if given, should be something that is compatible with `HTTPPasswordMgr`; refer to section
  """

  auth_header: ClassVar[str]
  """
  Class attribute. Access it on the class with `urllib.request.ProxyBasicAuthHandler.auth_header`.
  """

  def http_error_407(self, req: Request, fp: IO[bytes], code: int, msg: str, headers: HTTPMessage) -> _UrlopenRet | None:
    """
    Retry the request with authentication information, if available.
    """
    ...

class AbstractDigestAuthHandler:
  """
  This is a mixin class that helps with HTTP authentication, both to the remote host and to a proxy. *password_mgr*, if given, should be something that is compatible with `HTTPPasswordMgr`; refer to section
  """

  def reset_retry_count(self) -> None:
    """
    Clear the handler’s authentication retry counter before starting another request.
    """
    ...

  def http_error_auth_reqed(self, auth_header: str, host: str, req: Request, headers: HTTPMessage) -> None:
    """
    *authreq* should be the name of the header where the information about the realm is included in the request, *host* should be the host to authenticate to, *req* should be the (failed) `Request` object, and *headers* should be the error headers.
    """
    ...

  def retry_http_digest_auth(self, req: Request, auth: str) -> _UrlopenRet | None:
    """
    Retry the request using the HTTP digest auth challenge. Return the handler’s response if credentials are available.
    """
    ...

  def get_cnonce(self, nonce: str) -> str:
    """
    Read cnonce from `AbstractDigestAuthHandler`.
    """
    ...

  def get_authorization(self, req: Request, chal: Mapping[str, str]) -> str | None:
    """
    Read authorization from `AbstractDigestAuthHandler`.
    """
    ...

  def get_algorithm_impls(self, algorithm: str) -> tuple[Callable[[str], str], Callable[[str, str], str]]:
    """
    Read algorithm impls from `AbstractDigestAuthHandler`.
    """
    ...

  def get_entity_digest(self, data: ReadableBuffer | None, chal: Mapping[str, str]) -> str | None:
    """
    Read entity digest from `AbstractDigestAuthHandler`.
    """
    ...

class HTTPDigestAuthHandler(BaseHandler, AbstractDigestAuthHandler):
  """
  An authentication protocol defined by RFC 2069
  """

  auth_header: ClassVar[str]
  """
  Class attribute. Access it on the class with `urllib.request.HTTPDigestAuthHandler.auth_header`.
  """

  def http_error_401(self, req: Request, fp: IO[bytes], code: int, msg: str, headers: HTTPMessage) -> _UrlopenRet | None:
    """
    Retry the request with authentication information, if available.
    """
    ...

class ProxyDigestAuthHandler(BaseHandler, AbstractDigestAuthHandler):
  """
  Handle authentication with the proxy. *password_mgr*, if given, should be something that is compatible with `HTTPPasswordMgr`; refer to section
  """

  auth_header: ClassVar[str]
  """
  Class attribute. Access it on the class with `urllib.request.ProxyDigestAuthHandler.auth_header`.
  """

  def http_error_407(self, req: Request, fp: IO[bytes], code: int, msg: str, headers: HTTPMessage) -> _UrlopenRet | None:
    """
    Retry the request with authentication information, if available.
    """
    ...

class AbstractHTTPHandler(BaseHandler):
  """
  Extends `BaseHandler` for abstract HTTP handler. Use `set_http_debuglevel`, `do_request_` and `do_open` to work with an instance.
  """

  def set_http_debuglevel(self, level: int) -> None:
    """
    Set HTTP debuglevel for `AbstractHTTPHandler`.
    """
    ...

  def do_request_(self, request: Request) -> Request:
    """
    Perform request for `AbstractHTTPHandler`.
    """
    ...

  def do_open(self, http_class: _HTTPConnectionProtocol, req: Request, **http_conn_args: Any) -> HTTPResponse:
    """
    Return an HTTPResponse object for the request, using http_class.
    """
    ...

class HTTPHandler(AbstractHTTPHandler):
  """
  A class to handle opening of HTTP URLs.
  """

  def http_open(self, req: Request) -> HTTPResponse:
    """
    Send an HTTP request, which can be either GET or POST, depending on `req.data`.
    """
    ...

  def http_request(self, request: Request) -> Request:
    """
    Prepare the request before opening the URL, including protocol-specific headers needed by the handler.
    """
    ...

class HTTPSHandler(AbstractHTTPHandler):
  """
  A class to handle opening of HTTPS URLs.  *context* and *check_hostname* have the same meaning as in `http.client.HTTPSConnection`.
  """

  def https_open(self, req: Request) -> HTTPResponse:
    """
    Send an HTTPS request, which can be either GET or POST, depending on `req.data`.
    """
    ...

  def https_request(self, request: Request) -> Request:
    """
    Prepare the request before opening the URL, including protocol-specific headers needed by the handler.
    """
    ...

class FileHandler(BaseHandler):
  """
  Open local files.
  """

  names: ClassVar[tuple[str, ...] | None]
  """
  Read `value.names` on a `FileHandler` instance. Handle `None` before using the value.
  """

  def file_open(self, req: Request) -> addinfourl:
    """
    Open the file locally, if there is no host name, or the host name is `'localhost'`.
    """
    ...

  def get_names(self) -> tuple[str, ...]:
    """
    Read names from `FileHandler`.
    """
    ...

  def open_local_file(self, req: Request) -> addinfourl:
    """
    Resolve a local file URL and return the opened response. Use a context manager to release its file descriptor.
    """
    ...

class DataHandler(BaseHandler):
  """
  Open data URLs.
  """

  def data_open(self, req: Request) -> addinfourl:
    """
    Read a data URL. This kind of URL contains the content encoded in the URL itself. The data URL syntax is specified in `2397`. This implementation ignores white spaces in base64 encoded data URLs so the URL may be wrapped in whatever source file it comes from. But even though some browsers don't mind about a missing padding at the end of a base64 encoded data URL, this implementation will raise a `ValueError` in that case.
    """
    ...

class ftpwrapper:
  """
  Class used by open_ftp() for cache of open FTP connections.
  """

  def close(self) -> None:
    """
    Remove any parents.
    """
    ...

  def endtransfer(self) -> None:
    """
    Endtransfer using `ftpwrapper`. Use `request.ftpwrapper.endtransfer` from `urllib.request`.
    """
    ...

  def file_close(self) -> None:
    """
    File close using `ftpwrapper`. Use `request.ftpwrapper.file_close` from `urllib.request`.
    """
    ...

  def init(self) -> None:
    """
    Initialize the internal state used by `ftpwrapper`.
    """
    ...

  def real_close(self) -> None:
    """
    Real close using `ftpwrapper`. Use `request.ftpwrapper.real_close` from `urllib.request`.
    """
    ...

  def retrfile(self, file: str, type: str) -> tuple[addclosehook, int | None]:
    """
    Retrfile for `ftpwrapper`. For a `ftpwrapper` instance, call `obj.retrfile(file, type)`.
    """
    ...

class FTPHandler(BaseHandler):
  """
  Open FTP URLs for an `OpenerDirector`. Use `build_opener` to combine the handler with other protocols.
  """

  def ftp_open(self, req: Request) -> addinfourl:
    """
    Open the FTP file indicated by *req*. The login is always done with empty username and password.
    """
    ...

  def connect_ftp(self, user: str, passwd: str, host: str, port: int, dirs: str, timeout: float) -> ftpwrapper:
    """
    Returns `ftpwrapper(user, passwd, host, port, dirs, timeout, persistent=False)`.
    """
    ...

class CacheFTPHandler(FTPHandler):
  """
  Open FTP URLs, keeping a cache of open FTP connections to minimize delays.
  """

  def setTimeout(self, t: float) -> None:
    """
    Set timeout of connections to *t* seconds.
    """
    ...

  def setMaxConns(self, m: int) -> None:
    """
    Set maximum number of cached connections to *m*.
    """
    ...

  def check_cache(self) -> None:
    """
    Validate cache for `CacheFTPHandler`.
    """
    ...

  def clear_cache(self) -> None:
    """
    Clear cache using `CacheFTPHandler`. Use `request.CacheFTPHandler.clear_cache` from `urllib.request`.
    """
    ...

class UnknownHandler(BaseHandler):
  """
  A catch-all class to handle unknown URLs.
  """

  def unknown_open(self, req: Request) -> NoReturn:
    """
    Raise a `urllib.error.URLError` exception.
    """
    ...

class HTTPErrorProcessor(BaseHandler):
  """
  Process HTTP error responses.
  """

  def http_response(self, request: Request, response: HTTPResponse) -> _UrlopenRet:
    """
    Process HTTP error responses.
    """
    ...

  def https_response(self, request: Request, response: HTTPResponse) -> _UrlopenRet:
    """
    Process HTTPS error responses.
    """
    ...

def urlretrieve(url: str, filename: StrOrBytesPath | None=None, reporthook: Callable[[int, int, int], object] | None=None, data: _DataType=None) -> tuple[str, HTTPMessage]:
  """
  Retrieve a URL into a temporary location on disk.
  """
  ...

def urlcleanup() -> None:
  """
  Clean up temporary files from urlretrieve calls.
  """
  ...

class URLopener:
  """
  Class to open URLs. This is a class rather than just a subroutine because we may need more than one set of global protocol-specific options. Note -- this is a base class for those who don't want the automatic handling of errors type 302 (relocated) and 401 (authorization needed).
  """

  version: ClassVar[str]
  """
  Class attribute. Access it on the class with `urllib.request.URLopener.version`.
  """

  def open(self, fullurl: str, data: ReadableBuffer | None=None) -> _UrlopenRet:
    """
    Use URLopener().open(file) instead of open(file, 'r').
    """
    ...

  def open_unknown(self, fullurl: str, data: ReadableBuffer | None=None) -> _UrlopenRet:
    """
    Overridable interface to open unknown URL type.
    """
    ...

  def retrieve(self, url: str, filename: str | None=None, reporthook: Callable[[int, int, int], object] | None=None, data: ReadableBuffer | None=None) -> tuple[str, Message | None]:
    """
    retrieve(url) returns (filename, headers) for a local object or (tempfilename, headers) for a remote object.
    """
    ...

  def addheader(self, *args: tuple[str, str]) -> None:
    """
    Add a header to be used by the HTTP interface only e.g. u.addheader('Accept', 'sound/basic')
    """
    ...

  def cleanup(self) -> None:
    """
    Cleanup using `URLopener`. Use `request.URLopener.cleanup` from `urllib.request`.
    """
    ...

  def close(self) -> None:
    """
    Delegates to `self.cleanup()`.
    """
    ...

  def http_error(self, url: str, fp: IO[bytes], errcode: int, errmsg: str, headers: HTTPMessage, data: bytes | None=None) -> _UrlopenRet:
    """
    Handle http errors.
    """
    ...

  def http_error_default(self, url: str, fp: IO[bytes], errcode: int, errmsg: str, headers: HTTPMessage) -> _UrlopenRet:
    """
    Default error handler: close the connection and raise OSError.
    """
    ...

  def open_data(self, url: str, data: ReadableBuffer | None=None) -> addinfourl:
    """
    Decode a `data:` URL and return a readable response containing its payload.
    """
    ...

  def open_file(self, url: str) -> addinfourl:
    """
    Use local file or FTP depending on form of URL.
    """
    ...

  def open_ftp(self, url: str) -> addinfourl:
    """
    Use FTP protocol.
    """
    ...

  def open_http(self, url: str, data: ReadableBuffer | None=None) -> _UrlopenRet:
    """
    Use HTTP protocol.
    """
    ...

  def open_https(self, url: str, data: ReadableBuffer | None=None) -> _UrlopenRet:
    """
    Open HTTPS for `URLopener`. For a `URLopener` instance, call `obj.open_https(url, data)`.
    """
    ...

  def open_local_file(self, url: str) -> addinfourl:
    """
    Resolve a local file URL and return the opened response. Use a context manager to release its file descriptor.
    """
    ...

  def open_unknown_proxy(self, proxy: str, fullurl: str, data: ReadableBuffer | None=None) -> None:
    """
    Overridable interface to open unknown URL type.
    """
    ...

class FancyURLopener(URLopener):
  """
  Derived class with handlers for errors we can handle (perhaps).
  """

  def prompt_user_passwd(self, host: str, realm: str) -> tuple[str, str]:
    """
    Override this in a GUI environment!
    """
    ...

  def get_user_passwd(self, host: str, realm: str, clear_cache: int=0) -> tuple[str, str]:
    """
    Read user passwd from `FancyURLopener`.
    """
    ...

  def http_error_301(self, url: str, fp: IO[bytes], errcode: int, errmsg: str, headers: HTTPMessage, data: ReadableBuffer | None=None) -> _UrlopenRet | addinfourl | None:
    """
    Error 301 -- also relocated (permanently).
    """
    ...

  def http_error_302(self, url: str, fp: IO[bytes], errcode: int, errmsg: str, headers: HTTPMessage, data: ReadableBuffer | None=None) -> _UrlopenRet | addinfourl | None:
    """
    The same as `http_error_301`, but called for the 'found' response.
    """
    ...

  def http_error_303(self, url: str, fp: IO[bytes], errcode: int, errmsg: str, headers: HTTPMessage, data: ReadableBuffer | None=None) -> _UrlopenRet | addinfourl | None:
    """
    Error 303 -- also relocated (essentially identical to 302).
    """
    ...

  def http_error_307(self, url: str, fp: IO[bytes], errcode: int, errmsg: str, headers: HTTPMessage, data: ReadableBuffer | None=None) -> _UrlopenRet | addinfourl | None:
    """
    Error 307 -- relocated, but turn POST into error.
    """
    ...

  def http_error_308(self, url: str, fp: IO[bytes], errcode: int, errmsg: str, headers: HTTPMessage, data: ReadableBuffer | None=None) -> _UrlopenRet | addinfourl | None:
    """
    Error 308 -- relocated, but turn POST into error.
    """
    ...

  def http_error_401(self, url: str, fp: IO[bytes], errcode: int, errmsg: str, headers: HTTPMessage, data: ReadableBuffer | None=None, retry: bool=False) -> _UrlopenRet | None:
    """
    Error 401 -- authentication required. This function supports Basic authentication only.
    """
    ...

  def http_error_407(self, url: str, fp: IO[bytes], errcode: int, errmsg: str, headers: HTTPMessage, data: ReadableBuffer | None=None, retry: bool=False) -> _UrlopenRet | None:
    """
    Error 407 -- proxy authentication required. This function supports Basic authentication only.
    """
    ...

  def http_error_default(self, url: str, fp: IO[bytes], errcode: int, errmsg: str, headers: HTTPMessage) -> addinfourl:
    """
    Default error handling -- don't raise an exception.
    """
    ...

  def redirect_internal(self, url: str, fp: IO[bytes], errcode: int, errmsg: str, headers: HTTPMessage, data: ReadableBuffer | None) -> _UrlopenRet | None:
    """
    Redirect internal using `FancyURLopener`. The result is returned as `_UrlopenRet | None`.
    """
    ...

  def retry_http_basic_auth(self, url: str, realm: str, data: ReadableBuffer | None=None) -> _UrlopenRet | None:
    """
    Retry the request using the HTTP basic auth challenge. Return the handler’s response if credentials are available.
    """
    ...

  def retry_https_basic_auth(self, url: str, realm: str, data: ReadableBuffer | None=None) -> _UrlopenRet | None:
    """
    Retry the request using the HTTPS basic auth challenge. Return the handler’s response if credentials are available.
    """
    ...

  def retry_proxy_http_basic_auth(self, url: str, realm: str, data: ReadableBuffer | None=None) -> _UrlopenRet | None:
    """
    Retry the request using the proxy HTTP basic auth challenge. Return the handler’s response if credentials are available.
    """
    ...

  def retry_proxy_https_basic_auth(self, url: str, realm: str, data: ReadableBuffer | None=None) -> _UrlopenRet | None:
    """
    Retry the request using the proxy HTTPS basic auth challenge. Return the handler’s response if credentials are available.
    """
    ...

class HTTPError(URLError, addinfourl):
  """
  Use `urllib.request.HTTPError` in annotations or in `isinstance(value, urllib.request.HTTPError)` for runtime classes. Base types: `URLError, addinfourl`.
  """

  headers: Message
  """
  Read `value.headers` on a `HTTPError` instance. The annotated type is `Message`.
  """

  def headers(self, headers: Message) -> None:
    """
    Call `obj.headers(headers)` on a `HTTPError` instance. The operation returns no value.
    """
    ...

  reason: str
  """
  Read `value.reason` on a `HTTPError` instance. The annotated type is `str`.
  """

  code: int
  """
  Read `value.code` on a `HTTPError` instance. The annotated type is `int`.
  """

  msg: str
  """
  Read `value.msg` on a `HTTPError` instance. The annotated type is `str`.
  """

  hdrs: Message
  """
  Read `value.hdrs` on a `HTTPError` instance. The annotated type is `Message`.
  """

  fp: IO[bytes]
  """
  Read `value.fp` on a `HTTPError` instance. The annotated type is `IO[bytes]`.
  """
