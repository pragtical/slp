"""
XML-RPC Servers.
"""

def resolve_dotted_attribute(obj: Any, attr: str, allow_dotted_names: bool=True) -> Any:
  """
  resolve_dotted_attribute(a, 'b.c.d') => a.b.c.d
  """
  ...

def list_public_methods(obj: Any) -> list[str]:
  """
  Returns a list of attribute strings, found in the specified object, which represent callable attributes
  """
  ...

class SimpleXMLRPCDispatcher:
  """
  Mix-in class that dispatches XML-RPC requests.
  """

  funcs: dict[str, _DispatchProtocol]
  """
  Read `value.funcs` on a `SimpleXMLRPCDispatcher` instance. The annotated type is `dict[str, _DispatchProtocol]`.
  """

  instance: Any | None
  """
  Read `value.instance` on a `SimpleXMLRPCDispatcher` instance. Handle `None` before using the value.
  """

  allow_none: bool
  """
  Read `value.allow_none` on a `SimpleXMLRPCDispatcher` instance. The annotated type is `bool`.
  """

  encoding: str
  """
  Read `value.encoding` on a `SimpleXMLRPCDispatcher` instance. The annotated type is `str`.
  """

  use_builtin_types: bool
  """
  Read `value.use_builtin_types` on a `SimpleXMLRPCDispatcher` instance. The annotated type is `bool`.
  """

  def register_instance(self, instance: Any, allow_dotted_names: bool=False) -> None:
    """
    Registers an instance to respond to XML-RPC requests.
    """
    ...

  def register_function(self, function: _DispatchProtocol | None=None, name: str | None=None) -> Callable[..., Any]:
    """
    Registers a function to respond to XML-RPC requests.
    """
    ...

  def register_introspection_functions(self) -> None:
    """
    Registers the XML-RPC introspection methods in the system namespace.
    """
    ...

  def register_multicall_functions(self) -> None:
    """
    Registers the XML-RPC multicall method in the system namespace.
    """
    ...

  def system_listMethods(self) -> list[str]:
    """
    system.listMethods() => ['add', 'subtract', 'multiple']
    """
    ...

  def system_methodSignature(self, method_name: str) -> str:
    """
    system.methodSignature('add') => [double, int, int]
    """
    ...

  def system_methodHelp(self, method_name: str) -> str:
    """
    Returns a string containing documentation for the specified method.
    """
    ...

  def system_multicall(self, call_list: list[dict[str, _Marshallable]]) -> list[_Marshallable]:
    """
    system.multicall([{'methodName': 'add', 'params': [2, 2]}, ...]) => [[4], ...]
    """
    ...

class SimpleXMLRPCRequestHandler:
  """
  Simple XML-RPC request handler class.
  """

  rpc_paths: ClassVar[tuple[str, ...]]
  """
  An attribute value that must be a tuple listing valid path portions of the URL for receiving XML-RPC requests.  Requests posted to other paths will result in a 404 "no such page" HTTP error.  If this tuple is empty, all paths will be considered valid. The default value is `('/', '/RPC2')`.
  """

  encode_threshold: int
  """
  Read `value.encode_threshold` on a `SimpleXMLRPCRequestHandler` instance. The annotated type is `int`.
  """

  aepattern: Pattern[str]
  """
  Read `value.aepattern` on a `SimpleXMLRPCRequestHandler` instance. The annotated type is `Pattern[str]`.
  """

  def accept_encodings(self) -> dict[str, float]:
    """
    Accept encodings using `SimpleXMLRPCRequestHandler`. The result is returned as `dict[str, float]`.
    """
    ...

  def is_rpc_path_valid(self) -> bool:
    """
    Return whether `SimpleXMLRPCRequestHandler` is rpc path valid.
    """
    ...

  def do_POST(self) -> None:
    """
    Handles the HTTP POST request.
    """
    ...

  def decode_request_content(self, data: bytes) -> bytes | None:
    """
    Decode request content for `SimpleXMLRPCRequestHandler`. For a `SimpleXMLRPCRequestHandler` instance, call `obj.decode_request_content(data)`.
    """
    ...

  def report_404(self) -> None:
    """
    Report 404 using `SimpleXMLRPCRequestHandler`. Use `server.SimpleXMLRPCRequestHandler.report_404` from `xmlrpc.server`.
    """
    ...

class SimpleXMLRPCServer(SimpleXMLRPCDispatcher):
  """
  Simple XML-RPC server.
  """

class MultiPathXMLRPCServer(SimpleXMLRPCServer):
  """
  Multipath XML-RPC Server This specialization of SimpleXMLRPCServer allows the user to create multiple Dispatcher instances and assign them to different HTTP request paths. This makes it possible to run two or more 'virtual XML-RPC servers' at the same port. Make sure that the requestHandler accepts the paths in question.
  """

  dispatchers: dict[str, SimpleXMLRPCDispatcher]
  """
  Read `value.dispatchers` on a `MultiPathXMLRPCServer` instance. The annotated type is `dict[str, SimpleXMLRPCDispatcher]`.
  """

  def add_dispatcher(self, path: str, dispatcher: SimpleXMLRPCDispatcher) -> SimpleXMLRPCDispatcher:
    """
    Register dispatcher for `MultiPathXMLRPCServer`.
    """
    ...

  def get_dispatcher(self, path: str) -> SimpleXMLRPCDispatcher:
    """
    Returns `self.dispatchers[path]`.
    """
    ...

class CGIXMLRPCRequestHandler(SimpleXMLRPCDispatcher):
  """
  Simple handler for XML-RPC data passed through CGI.
  """

  def handle_xmlrpc(self, request_text: str) -> None:
    """
    Handle a single XML-RPC request
    """
    ...

  def handle_get(self) -> None:
    """
    Handle a single HTTP GET request.
    """
    ...

  def handle_request(self, request_text: str | None=None) -> None:
    """
    Handle a single XML-RPC request passed through a CGI post method.
    """
    ...

class ServerHTMLDoc:
  """
  Class used to generate pydoc HTML document for a server
  """

  def docroutine(self, object: object, name: str, mod: str | None=None, funcs: Mapping[str, str]={}, classes: Mapping[str, str]={}, methods: Mapping[str, str]={}, cl: type | None=None) -> str:
    """
    Produce HTML documentation for a function or method object.
    """
    ...

  def docserver(self, server_name: str, package_documentation: str, methods: dict[str, str]) -> str:
    """
    Produce HTML documentation for an XML-RPC server.
    """
    ...

class XMLRPCDocGenerator:
  """
  Generates documentation for an XML-RPC server.
  """

  server_name: str
  """
  Read `value.server_name` on a `XMLRPCDocGenerator` instance. The annotated type is `str`.
  """

  server_documentation: str
  """
  Read `value.server_documentation` on a `XMLRPCDocGenerator` instance. The annotated type is `str`.
  """

  server_title: str
  """
  Read `value.server_title` on a `XMLRPCDocGenerator` instance. The annotated type is `str`.
  """

  def set_server_title(self, server_title: str) -> None:
    """
    Set the HTML title of the generated server documentation
    """
    ...

  def set_server_name(self, server_name: str) -> None:
    """
    Set the name of the generated HTML server documentation
    """
    ...

  def set_server_documentation(self, server_documentation: str) -> None:
    """
    Set the documentation string for the entire server.
    """
    ...

  def generate_html_documentation(self) -> str:
    """
    generate_html_documentation() => html documentation for the server
    """
    ...

class DocXMLRPCRequestHandler(SimpleXMLRPCRequestHandler):
  """
  XML-RPC and documentation request handler class.
  """

  def do_GET(self) -> None:
    """
    Handles the HTTP GET request.
    """
    ...

class DocXMLRPCServer(SimpleXMLRPCServer, XMLRPCDocGenerator):
  """
  XML-RPC and HTML documentation server.
  """

class DocCGIXMLRPCRequestHandler(CGIXMLRPCRequestHandler, XMLRPCDocGenerator):
  """
  Handler for XML-RPC data and documentation requests passed through CGI
  """
