"""
BaseHTTPServer that implements the Python WSGI protocol (PEP 3333)
"""

server_version: str
"""
Access `wsgiref.simple_server.server_version` as a `str` value after importing `wsgiref.simple_server`.
"""

sys_version: str
"""
Access `wsgiref.simple_server.sys_version` as a `str` value after importing `wsgiref.simple_server`.
"""

software_version: str
"""
Access `wsgiref.simple_server.software_version` as a `str` value after importing `wsgiref.simple_server`.
"""

class ServerHandler(SimpleHandler):
  """
  Extends `SimpleHandler` for server handler. Refer to it as `wsgiref.simple_server.ServerHandler` in annotations and type checks.
  """

  server_software: str
  """
  Read `value.server_software` on a `ServerHandler` instance. The annotated type is `str`.
  """

class WSGIServer(HTTPServer):
  """
  BaseHTTPServer that implements the Python WSGI protocol
  """

  application: WSGIApplication | None
  """
  Read `value.application` on a `WSGIServer` instance. Handle `None` before using the value.
  """

  base_environ: WSGIEnvironment
  """
  Read `value.base_environ` on a `WSGIServer` instance. The annotated type is `WSGIEnvironment`.
  """

  def setup_environ(self) -> None:
    """
    Setup environ using `WSGIServer`. Use `simple_server.WSGIServer.setup_environ` from `wsgiref.simple_server`.
    """
    ...

  def get_app(self) -> WSGIApplication | None:
    """
    Returns the currently set application callable.
    """
    ...

  def set_app(self, application: WSGIApplication | None) -> None:
    """
    Sets the callable *application* as the WSGI application that will receive requests.
    """
    ...

class WSGIRequestHandler(BaseHTTPRequestHandler):
  """
  Create an HTTP handler for the given *request* (i.e. a socket), *client_address* (a `(host,port)` tuple), and *server* (`WSGIServer` instance).
  """

  server_version: str
  """
  Read `value.server_version` on a `WSGIRequestHandler` instance. The annotated type is `str`.
  """

  def get_environ(self) -> WSGIEnvironment:
    """
    Return a `wsgiref.types.WSGIEnvironment` dictionary for a request.  The default implementation copies the contents of the `WSGIServer` object's
    """
    ...

  def get_stderr(self) -> ErrorStream:
    """
    Return the object that should be used as the `wsgi.errors` stream. The default implementation just returns `sys.stderr`.
    """
    ...

def demo_app(environ: WSGIEnvironment, start_response: StartResponse) -> list[bytes]:
  """
  This function is a small but complete WSGI application that returns a text page containing the message "Hello world!" and a list of the key/value pairs provided in the *environ* parameter.  It's useful for verifying that a WSGI server (such as `!wsgiref.simple_server`) is able to run a simple WSGI application correctly.
  """
  ...

def make_server(host: str, port: int, app: WSGIApplication, *, handler_class: type[WSGIRequestHandler]=...) -> WSGIServer:
  """
  Create a new WSGI server listening on `host` and `port` for `app`
  """
  ...

def make_server(host: str, port: int, app: WSGIApplication, server_class: type[_S], handler_class: type[WSGIRequestHandler]=...) -> _S:
  """
  Create a new WSGI server listening on `host` and `port` for `app`
  """
  ...
