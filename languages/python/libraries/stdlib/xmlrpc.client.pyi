"""
An XML-RPC client interface for Python.
"""

def escape(s: str) -> str:
  """
  Escape for `client`. For a `client` instance, call `obj.escape(s)`.
  """
  ...

MAXINT: int
"""
Reference `xmlrpc.client.MAXINT` by name instead of assuming a particular numeric value. Check availability with `hasattr(xmlrpc.client, 'MAXINT')` on other platforms.
"""

MININT: int
"""
Reference `xmlrpc.client.MININT` by name instead of assuming a particular numeric value. Check availability with `hasattr(xmlrpc.client, 'MININT')` on other platforms.
"""

PARSE_ERROR: int
"""
Reference `xmlrpc.client.PARSE_ERROR` by name instead of assuming a particular numeric value. Check availability with `hasattr(xmlrpc.client, 'PARSE_ERROR')` on other platforms.
"""

SERVER_ERROR: int
"""
Reference `xmlrpc.client.SERVER_ERROR` by name instead of assuming a particular numeric value. Check availability with `hasattr(xmlrpc.client, 'SERVER_ERROR')` on other platforms.
"""

APPLICATION_ERROR: int
"""
Reference `xmlrpc.client.APPLICATION_ERROR` by name instead of assuming a particular numeric value. Check availability with `hasattr(xmlrpc.client, 'APPLICATION_ERROR')` on other platforms.
"""

SYSTEM_ERROR: int
"""
Reference `xmlrpc.client.SYSTEM_ERROR` by name instead of assuming a particular numeric value. Check availability with `hasattr(xmlrpc.client, 'SYSTEM_ERROR')` on other platforms.
"""

TRANSPORT_ERROR: int
"""
Reference `xmlrpc.client.TRANSPORT_ERROR` by name instead of assuming a particular numeric value. Check availability with `hasattr(xmlrpc.client, 'TRANSPORT_ERROR')` on other platforms.
"""

NOT_WELLFORMED_ERROR: int
"""
Reference `xmlrpc.client.NOT_WELLFORMED_ERROR` by name instead of assuming a particular numeric value. Check availability with `hasattr(xmlrpc.client, 'NOT_WELLFORMED_ERROR')` on other platforms.
"""

UNSUPPORTED_ENCODING: int
"""
Reference `xmlrpc.client.UNSUPPORTED_ENCODING` by name instead of assuming a particular numeric value. Check availability with `hasattr(xmlrpc.client, 'UNSUPPORTED_ENCODING')` on other platforms.
"""

INVALID_ENCODING_CHAR: int
"""
Reference `xmlrpc.client.INVALID_ENCODING_CHAR` by name instead of assuming a particular numeric value. Check availability with `hasattr(xmlrpc.client, 'INVALID_ENCODING_CHAR')` on other platforms.
"""

INVALID_XMLRPC: int
"""
Reference `xmlrpc.client.INVALID_XMLRPC` by name instead of assuming a particular numeric value. Check availability with `hasattr(xmlrpc.client, 'INVALID_XMLRPC')` on other platforms.
"""

METHOD_NOT_FOUND: int
"""
Reference `xmlrpc.client.METHOD_NOT_FOUND` by name instead of assuming a particular numeric value. Check availability with `hasattr(xmlrpc.client, 'METHOD_NOT_FOUND')` on other platforms.
"""

INVALID_METHOD_PARAMS: int
"""
Reference `xmlrpc.client.INVALID_METHOD_PARAMS` by name instead of assuming a particular numeric value. Check availability with `hasattr(xmlrpc.client, 'INVALID_METHOD_PARAMS')` on other platforms.
"""

INTERNAL_ERROR: int
"""
Reference `xmlrpc.client.INTERNAL_ERROR` by name instead of assuming a particular numeric value. Check availability with `hasattr(xmlrpc.client, 'INTERNAL_ERROR')` on other platforms.
"""

class Error(Exception):
  """
  Base class for client errors.
  """

class ProtocolError(Error):
  """
  Indicates an HTTP protocol error.
  """

  url: str
  """
  The URI or URL that triggered the error.
  """

  errcode: int
  """
  The error code.
  """

  errmsg: str
  """
  The error message or diagnostic string.
  """

  headers: dict[str, str]
  """
  A dict containing the headers of the HTTP/HTTPS request that triggered the error.
  """

class ResponseError(Error):
  """
  Indicates a broken response package.
  """

class Fault(Error):
  """
  Indicates an XML-RPC fault package.
  """

  faultCode: int
  """
  An int indicating the fault type.
  """

  faultString: str
  """
  A string containing a diagnostic message associated with the fault.
  """

boolean: bool
"""
Declared as `boolean = bool`.
"""

Boolean: bool
"""
Declared as `Boolean = bool`.
"""

class DateTime:
  """
  DateTime wrapper for an ISO 8601 string or time tuple or localtime integer value to generate 'dateTime.iso8601' XML-RPC value.
  """

  value: str
  """
  Read `value.value` on a `DateTime` instance. The annotated type is `str`.
  """

  def make_comparable(self, other: _DateTimeComparable) -> tuple[str, str]:
    """
    Create comparable for `DateTime`.
    """
    ...

  def timetuple(self) -> time.struct_time:
    """
    Returns `time.strptime(self.value, '%Y%m%dT%H:%M:%S')`.
    """
    ...

  def decode(self, data: Any) -> None:
    """
    Accept a string as the instance's new time value.
    """
    ...

  def encode(self, out: SupportsWrite[str]) -> None:
    """
    Write the XML-RPC encoding of this `DateTime` item to the *out* stream object.
    """
    ...

class Binary:
  """
  Wrapper for binary data.
  """

  data: bytes
  """
  The binary data encapsulated by the `Binary` instance.  The data is provided as a `bytes` object.
  """

  def decode(self, data: ReadableBuffer) -> None:
    """
    Accept a base64 `bytes` object and decode it as the instance's new data.
    """
    ...

  def encode(self, out: SupportsWrite[str]) -> None:
    """
    Write the XML-RPC base 64 encoding of this binary item to the *out* stream object.
    """
    ...

WRAPPERS: tuple[type[DateTime], type[Binary]]
"""
Reference `xmlrpc.client.WRAPPERS` by name instead of assuming a particular numeric value. Check availability with `hasattr(xmlrpc.client, 'WRAPPERS')` on other platforms.
"""

class ExpatParser:
  """
  Represents expat parser in `xmlrpc.client`. Returned by `client.getparser()` and `client.Transport.getparser()`.
  """

  def feed(self, data: str | ReadableBuffer) -> None:
    """
    Delegates to `self._parser.Parse(data, False)`.
    """
    ...

  def close(self) -> None:
    """
    Finish using `ExpatParser` and release the resources associated with this instance.
    """
    ...

class Marshaller:
  """
  Generate an XML-RPC params chunk from a Python data structure.
  """

  dispatch: dict[type[_Marshallable] | Literal['_arbitrary_instance'], Callable[[Marshaller, Any, _WriteCallback], None]]
  """
  Read `value.dispatch` on a `Marshaller` instance. Handle `None` before using the value.
  """

  memo: dict[Any, None]
  """
  Read `value.memo` on a `Marshaller` instance. Handle `None` before using the value.
  """

  data: None
  """
  Read `value.data` on a `Marshaller` instance. Handle `None` before using the value.
  """

  encoding: str | None
  """
  Read `value.encoding` on a `Marshaller` instance. Handle `None` before using the value.
  """

  allow_none: bool
  """
  Read `value.allow_none` on a `Marshaller` instance. The annotated type is `bool`.
  """

  def dumps(self, values: Fault | Iterable[_Marshallable]) -> str:
    """
    Convert *params* into an XML-RPC request, or into a response if *methodresponse* is true. *params* can be either a tuple of arguments or an instance of the `Fault` exception class. If *methodresponse* is true, only a single value can be returned, meaning that *params* must be of length 1. *encoding*, if supplied, is the encoding to use in the generated XML; the default is UTF-8.
    """
    ...

  def dump_nil(self, value: None, write: _WriteCallback) -> None:
    """
    Serialize nil data into an XML-RPC value and send the resulting XML to the supplied writer.
    """
    ...

  def dump_bool(self, value: bool, write: _WriteCallback) -> None:
    """
    Serialize bool data into an XML-RPC value and send the resulting XML to the supplied writer.
    """
    ...

  def dump_long(self, value: int, write: _WriteCallback) -> None:
    """
    Serialize long data into an XML-RPC value and send the resulting XML to the supplied writer.
    """
    ...

  def dump_int(self, value: int, write: _WriteCallback) -> None:
    """
    Serialize int data into an XML-RPC value and send the resulting XML to the supplied writer.
    """
    ...

  def dump_double(self, value: float, write: _WriteCallback) -> None:
    """
    Serialize double data into an XML-RPC value and send the resulting XML to the supplied writer.
    """
    ...

  def dump_unicode(self, value: str, write: _WriteCallback, escape: Callable[[str], str]=...) -> None:
    """
    Serialize unicode data into an XML-RPC value and send the resulting XML to the supplied writer.
    """
    ...

  def dump_bytes(self, value: ReadableBuffer, write: _WriteCallback) -> None:
    """
    Serialize bytes data into an XML-RPC value and send the resulting XML to the supplied writer.
    """
    ...

  def dump_array(self, value: Iterable[_Marshallable], write: _WriteCallback) -> None:
    """
    Serialize array data into an XML-RPC value and send the resulting XML to the supplied writer.
    """
    ...

  def dump_struct(self, value: Mapping[str, _Marshallable], write: _WriteCallback, escape: Callable[[str], str]=...) -> None:
    """
    Serialize struct data into an XML-RPC value and send the resulting XML to the supplied writer.
    """
    ...

  def dump_datetime(self, value: _XMLDate, write: _WriteCallback) -> None:
    """
    Serialize datetime data into an XML-RPC value and send the resulting XML to the supplied writer.
    """
    ...

  def dump_instance(self, value: object, write: _WriteCallback) -> None:
    """
    Serialize instance data into an XML-RPC value and send the resulting XML to the supplied writer.
    """
    ...

class Unmarshaller:
  """
  Unmarshal an XML-RPC response, based on incoming XML event messages (start, data, end). Call close() to get the resulting data structure.
  """

  dispatch: dict[str, Callable[[Unmarshaller, str], None]]
  """
  Read `value.dispatch` on a `Unmarshaller` instance. Handle `None` before using the value.
  """

  append: Callable[[Any], None]
  """
  Read `value.append` on a `Unmarshaller` instance. Handle `None` before using the value.
  """

  def close(self) -> tuple[_Marshallable, ...]:
    """
    Finish using `Unmarshaller` and release the resources associated with this instance.
    """
    ...

  def getmethodname(self) -> str | None:
    """
    Returns `self._methodname`.
    """
    ...

  def xml(self, encoding: str, standalone: Any) -> None:
    """
    XML for `Unmarshaller`. For a `Unmarshaller` instance, call `obj.xml(encoding, standalone)`.
    """
    ...

  def start(self, tag: str, attrs: dict[str, str]) -> None:
    """
    Begin processing with `Unmarshaller`.
    """
    ...

  def data(self, text: str) -> None:
    """
    Delegates to `self._data.append(text)`.
    """
    ...

  def end(self, tag: str) -> None:
    """
    End for `Unmarshaller`. For a `Unmarshaller` instance, call `obj.end(tag)`.
    """
    ...

  def end_dispatch(self, tag: str, data: str) -> None:
    """
    Finish decoding the XML-RPC `dispatch` element and update the unmarshaller’s result stack.
    """
    ...

  def end_nil(self, data: str) -> None:
    """
    Finish decoding the XML-RPC `nil` element and update the unmarshaller’s result stack.
    """
    ...

  def end_boolean(self, data: str) -> None:
    """
    Finish decoding the XML-RPC `boolean` element and update the unmarshaller’s result stack.
    """
    ...

  def end_int(self, data: str) -> None:
    """
    Finish decoding the XML-RPC `int` element and update the unmarshaller’s result stack.
    """
    ...

  def end_double(self, data: str) -> None:
    """
    Finish decoding the XML-RPC `double` element and update the unmarshaller’s result stack.
    """
    ...

  def end_bigdecimal(self, data: str) -> None:
    """
    Finish decoding the XML-RPC `bigdecimal` element and update the unmarshaller’s result stack.
    """
    ...

  def end_string(self, data: str) -> None:
    """
    Finish decoding the XML-RPC `string` element and update the unmarshaller’s result stack.
    """
    ...

  def end_array(self, data: str) -> None:
    """
    Finish decoding the XML-RPC `array` element and update the unmarshaller’s result stack.
    """
    ...

  def end_struct(self, data: str) -> None:
    """
    Finish decoding the XML-RPC `struct` element and update the unmarshaller’s result stack.
    """
    ...

  def end_base64(self, data: str) -> None:
    """
    Finish decoding the XML-RPC `base64` element and update the unmarshaller’s result stack.
    """
    ...

  def end_dateTime(self, data: str) -> None:
    """
    Finish decoding the XML-RPC `dateTime` element and update the unmarshaller’s result stack.
    """
    ...

  def end_value(self, data: str) -> None:
    """
    Finish decoding the XML-RPC `value` element and update the unmarshaller’s result stack.
    """
    ...

  def end_params(self, data: str) -> None:
    """
    Finish decoding the XML-RPC `params` element and update the unmarshaller’s result stack.
    """
    ...

  def end_fault(self, data: str) -> None:
    """
    Finish decoding the XML-RPC `fault` element and update the unmarshaller’s result stack.
    """
    ...

  def end_methodName(self, data: str) -> None:
    """
    Finish decoding the XML-RPC `methodName` element and update the unmarshaller’s result stack.
    """
    ...

class MultiCallIterator:
  """
  Iterates over the results of a multicall. Exceptions are raised in response to xmlrpc faults.
  """

  results: list[list[_Marshallable]]
  """
  Read `value.results` on a `MultiCallIterator` instance. The annotated type is `list[list[_Marshallable]]`.
  """

class MultiCall:
  """
  server should be a ServerProxy object.
  """

FastMarshaller: Marshaller | None
"""
Access `xmlrpc.client.FastMarshaller` as a `Marshaller | None` value after importing `xmlrpc.client`.
"""

FastParser: ExpatParser | None
"""
Access `xmlrpc.client.FastParser` as a `ExpatParser | None` value after importing `xmlrpc.client`.
"""

FastUnmarshaller: Unmarshaller | None
"""
Access `xmlrpc.client.FastUnmarshaller` as a `Unmarshaller | None` value after importing `xmlrpc.client`.
"""

def getparser(use_datetime: bool=False, use_builtin_types: bool=False) -> tuple[ExpatParser, Unmarshaller]:
  """
  Create an instance of the fastest available parser, and attach it to an unmarshalling object. Return both objects.
  """
  ...

def dumps(params: Fault | tuple[_Marshallable, ...], methodname: str | None=None, methodresponse: bool | None=None, encoding: str | None=None, allow_none: bool=False) -> str:
  """
  Convert an argument tuple or a Fault instance to an XML-RPC request (or response, if the methodresponse option is used).
  """
  ...

def loads(data: str | ReadableBuffer, use_datetime: bool=False, use_builtin_types: bool=False) -> tuple[tuple[_Marshallable, ...], str | None]:
  """
  Convert an XML-RPC packet to unmarshalled data plus a method name (None if not present).
  """
  ...

def gzip_encode(data: ReadableBuffer) -> bytes:
  """
  Encode data using the gzip content encoding as described in RFC 1952
  """
  ...

def gzip_decode(data: ReadableBuffer, max_decode: int=20971520) -> bytes:
  """
  Decode data using the gzip content encoding as described in RFC 1952
  """
  ...

class GzipDecodedResponse:
  """
  a file-like object to decode a response encoded with the gzip method, as described in RFC 1952.
  """

  io: BytesIO
  """
  Read `value.io` on a `GzipDecodedResponse` instance. The annotated type is `BytesIO`.
  """

class Transport:
  """
  Handles an HTTP transaction to an XML-RPC server.
  """

  user_agent: str
  """
  Read `value.user_agent` on a `Transport` instance. The annotated type is `str`.
  """

  accept_gzip_encoding: bool
  """
  Read `value.accept_gzip_encoding` on a `Transport` instance. The annotated type is `bool`.
  """

  encode_threshold: int | None
  """
  Read `value.encode_threshold` on a `Transport` instance. Handle `None` before using the value.
  """

  def request(self, host: _HostType, handler: str, request_body: SizedBuffer, verbose: bool=False) -> tuple[_Marshallable, ...]:
    """
    Request for `Transport`. For a `Transport` instance, call `obj.request(host, handler, request_body, verbose)`.
    """
    ...

  def single_request(self, host: _HostType, handler: str, request_body: SizedBuffer, verbose: bool=False) -> tuple[_Marshallable, ...]:
    """
    Perform one XML-RPC exchange and decode the response. The outer transport handles retries.
    """
    ...

  def getparser(self) -> tuple[ExpatParser, Unmarshaller]:
    """
    Returns `getparser(use_datetime=self._use_datetime, use_builtin_types=self._use_builtin_types)`.
    """
    ...

  def get_host_info(self, host: _HostType) -> tuple[str, list[tuple[str, str]], dict[str, str]]:
    """
    Read host info from `Transport`.
    """
    ...

  def make_connection(self, host: _HostType) -> http.client.HTTPConnection:
    """
    Create connection for `Transport`.
    """
    ...

  def close(self) -> None:
    """
    Finish using `Transport` and release the resources associated with this instance.
    """
    ...

  def send_request(self, host: _HostType, handler: str, request_body: SizedBuffer, debug: bool) -> http.client.HTTPConnection:
    """
    Send request for `Transport`. For a `Transport` instance, call `obj.send_request(host, handler, request_body, debug)`.
    """
    ...

  def send_headers(self, connection: http.client.HTTPConnection, headers: list[tuple[str, str]]) -> None:
    """
    Write the configured request headers to the open HTTP connection before sending the XML-RPC body.
    """
    ...

  def send_content(self, connection: http.client.HTTPConnection, request_body: SizedBuffer) -> None:
    """
    Send the encoded XML-RPC request body and its content length over the current connection.
    """
    ...

  def parse_response(self, response: http.client.HTTPResponse) -> tuple[_Marshallable, ...]:
    """
    Parse response for `Transport`.
    """
    ...

class SafeTransport(Transport):
  """
  Handles an HTTPS transaction to an XML-RPC server.
  """

  def make_connection(self, host: _HostType) -> http.client.HTTPSConnection:
    """
    Create connection for `SafeTransport`.
    """
    ...

class ServerProxy:
  """
  uri is the connection point on the server, given as scheme://host/target.
  """

Server: ServerProxy
"""
Declared as `Server = ServerProxy`.
"""
