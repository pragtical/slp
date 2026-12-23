"""
Python wrapper for Expat parser.
"""

EXPAT_VERSION: str
"""
Reference `pyexpat.EXPAT_VERSION` by name instead of assuming a particular numeric value. Check availability with `hasattr(pyexpat, 'EXPAT_VERSION')` on other platforms.
"""

version_info: tuple[int, int, int]
"""
Access `pyexpat.version_info` as a `tuple[int, int, int]` value after importing `pyexpat`.
"""

native_encoding: str
"""
Access `pyexpat.native_encoding` as a `str` value after importing `pyexpat`.
"""

features: list[tuple[str, int]]
"""
Access `pyexpat.features` as a `list[tuple[str, int]]` value after importing `pyexpat`.
"""

error: ExpatError
"""
Declared as `error = ExpatError`.
"""

XML_PARAM_ENTITY_PARSING_NEVER: int
"""
Declared as `XML_PARAM_ENTITY_PARSING_NEVER = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

XML_PARAM_ENTITY_PARSING_UNLESS_STANDALONE: int
"""
Declared as `XML_PARAM_ENTITY_PARSING_UNLESS_STANDALONE = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

XML_PARAM_ENTITY_PARSING_ALWAYS: int
"""
Declared as `XML_PARAM_ENTITY_PARSING_ALWAYS = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

class XMLParserType:
  """
  The type of the return values from the `ParserCreate` function.
  """

  def Parse(self, data: str | ReadableBuffer, isfinal: bool=False, /) -> int:
    """
    Parse XML data.
    """
    ...

  def ParseFile(self, file: SupportsRead[bytes], /) -> int:
    """
    Parse XML data from a binary file-like object.
    """
    ...

  def SetBase(self, base: str, /) -> None:
    """
    Set the base URL for the parser.
    """
    ...

  def GetBase(self) -> str | None:
    """
    Return base URL string for the parser.
    """
    ...

  def GetInputContext(self) -> bytes | None:
    """
    Return the input which generated the current event as bytes.
    """
    ...

  def ExternalEntityParserCreate(self, context: str | None, encoding: str=..., /) -> XMLParserType:
    """
    Create a parser for parsing an external entity based on the information passed to the ExternalEntityRefHandler.
    """
    ...

  def SetParamEntityParsing(self, flag: int, /) -> int:
    """
    Controls parsing of parameter entities (including the external DTD subset).
    """
    ...

  def UseForeignDTD(self, flag: bool=True, /) -> None:
    """
    Allows the application to provide an artificial external subset if one is not specified as part of the document instance.
    """
    ...

  def GetReparseDeferralEnabled(self) -> bool:
    """
    Retrieve reparse deferral enabled status; always returns false with Expat <2.6.0.
    """
    ...

  def SetReparseDeferralEnabled(self, enabled: bool, /) -> None:
    """
    Enable/Disable reparse deferral; enabled by default with Expat >=2.6.0.
    """
    ...

  def SetAllocTrackerActivationThreshold(self, threshold: int, /) -> None:
    """
    Sets the number of allocated bytes of dynamic memory needed to activate protection against disproportionate use of RAM.
    """
    ...

  def SetAllocTrackerMaximumAmplification(self, max_factor: float, /) -> None:
    """
    Sets the maximum amplification factor between direct input and bytes of dynamic memory allocated.
    """
    ...

  def SetBillionLaughsAttackProtectionActivationThreshold(self, threshold: int, /) -> None:
    """
    Sets the number of output bytes needed to activate protection against billion laughs attacks.
    """
    ...

  def SetBillionLaughsAttackProtectionMaximumAmplification(self, max_factor: float, /) -> None:
    """
    Sets the maximum tolerated amplification factor for protection against billion laughs attacks.
    """
    ...

  intern: dict[str, str]
  """
  The dictionary used to intern the names of elements and attributes. It is either the dictionary passed as the *intern* argument of `ParserCreate`, or a new dictionary created for this parser.
  """

  buffer_size: int
  """
  Read `value.buffer_size` on a `XMLParserType` instance. The annotated type is `int`.
  """

  buffer_text: bool
  """
  Read `value.buffer_text` on a `XMLParserType` instance. The annotated type is `bool`.
  """

  buffer_used: int
  """
  Read `value.buffer_used` on a `XMLParserType` instance. The annotated type is `int`.
  """

  namespace_prefixes: bool
  """
  Read `value.namespace_prefixes` on a `XMLParserType` instance. The annotated type is `bool`.
  """

  ordered_attributes: bool
  """
  Read `value.ordered_attributes` on a `XMLParserType` instance. The annotated type is `bool`.
  """

  specified_attributes: bool
  """
  Read `value.specified_attributes` on a `XMLParserType` instance. The annotated type is `bool`.
  """

  ErrorByteIndex: int
  """
  Read `value.ErrorByteIndex` on a `XMLParserType` instance. The annotated type is `int`.
  """

  ErrorCode: int
  """
  Read `value.ErrorCode` on a `XMLParserType` instance. The annotated type is `int`.
  """

  ErrorColumnNumber: int
  """
  Read `value.ErrorColumnNumber` on a `XMLParserType` instance. The annotated type is `int`.
  """

  ErrorLineNumber: int
  """
  Read `value.ErrorLineNumber` on a `XMLParserType` instance. The annotated type is `int`.
  """

  CurrentByteIndex: int
  """
  Read `value.CurrentByteIndex` on a `XMLParserType` instance. The annotated type is `int`.
  """

  CurrentColumnNumber: int
  """
  Read `value.CurrentColumnNumber` on a `XMLParserType` instance. The annotated type is `int`.
  """

  CurrentLineNumber: int
  """
  Read `value.CurrentLineNumber` on a `XMLParserType` instance. The annotated type is `int`.
  """

  XmlDeclHandler: Callable[[str, str | None, int], Any] | None
  """
  Read `value.XmlDeclHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  StartDoctypeDeclHandler: Callable[[str, str | None, str | None, bool], Any] | None
  """
  Read `value.StartDoctypeDeclHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  EndDoctypeDeclHandler: Callable[[], Any] | None
  """
  Read `value.EndDoctypeDeclHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  ElementDeclHandler: Callable[[str, _Model], Any] | None
  """
  Read `value.ElementDeclHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  AttlistDeclHandler: Callable[[str, str, str, str | None, bool], Any] | None
  """
  Read `value.AttlistDeclHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  StartElementHandler: (Callable[[str, dict[str, str]], Any] | Callable[[str, list[str]], Any] | Callable[[str, dict[str, str], list[str]], Any] | None)
  """
  Read `value.StartElementHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  EndElementHandler: Callable[[str], Any] | None
  """
  Read `value.EndElementHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  ProcessingInstructionHandler: Callable[[str, str], Any] | None
  """
  Read `value.ProcessingInstructionHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  CharacterDataHandler: Callable[[str], Any] | None
  """
  Read `value.CharacterDataHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  UnparsedEntityDeclHandler: Callable[[str, str | None, str, str | None, str], Any] | None
  """
  Read `value.UnparsedEntityDeclHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  EntityDeclHandler: Callable[[str, bool, str | None, str | None, str, str | None, str | None], Any] | None
  """
  Read `value.EntityDeclHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  NotationDeclHandler: Callable[[str, str | None, str, str | None], Any] | None
  """
  Read `value.NotationDeclHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  StartNamespaceDeclHandler: Callable[[str, str], Any] | None
  """
  Read `value.StartNamespaceDeclHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  EndNamespaceDeclHandler: Callable[[str], Any] | None
  """
  Read `value.EndNamespaceDeclHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  CommentHandler: Callable[[str], Any] | None
  """
  Read `value.CommentHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  StartCdataSectionHandler: Callable[[], Any] | None
  """
  Read `value.StartCdataSectionHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  EndCdataSectionHandler: Callable[[], Any] | None
  """
  Read `value.EndCdataSectionHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  DefaultHandler: Callable[[str], Any] | None
  """
  Read `value.DefaultHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  DefaultHandlerExpand: Callable[[str], Any] | None
  """
  Read `value.DefaultHandlerExpand` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  NotStandaloneHandler: Callable[[], int] | None
  """
  Read `value.NotStandaloneHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  ExternalEntityRefHandler: Callable[[str, str | None, str | None, str | None], int] | None
  """
  Read `value.ExternalEntityRefHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

  SkippedEntityHandler: Callable[[str, bool], Any] | None
  """
  Read `value.SkippedEntityHandler` on a `XMLParserType` instance. Handle `None` before using the value.
  """

def ErrorString(code: int, /) -> str:
  """
  Returns string error for given number.
  """
  ...

def ParserCreate(encoding: str | None=None, namespace_separator: str | None=None, intern: dict[str, Any] | None=None) -> XMLParserType:
  """
  Return a new XML parser object.
  """
  ...

expat_CAPI: CapsuleType
"""
Access `pyexpat.expat_CAPI` as a `CapsuleType` value after importing `pyexpat`.
"""

errors: pyexpat.errors
"""
Re-exported from `pyexpat`. Import `errors` from this public module.
"""

model: pyexpat.model
"""
Re-exported from `pyexpat`. Import `model` from this public module.
"""

class ExpatError(Exception):
  """
  Use `pyexpat.ExpatError` in annotations or in `isinstance(value, pyexpat.ExpatError)` for runtime classes. Base types: `Exception`.
  """

  code: int
  """
  Read `value.code` on a `ExpatError` instance. The annotated type is `int`.
  """

  lineno: int
  """
  Read `value.lineno` on a `ExpatError` instance. The annotated type is `int`.
  """

  offset: int
  """
  Read `value.offset` on a `ExpatError` instance. The annotated type is `int`.
  """
