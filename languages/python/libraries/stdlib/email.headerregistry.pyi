"""
Representing and manipulating email headers via custom objects.
"""

class BaseHeader(str):
  """
  Base class for message headers.
  """

  max_count: ClassVar[Literal[1] | None]
  """
  The maximum number of headers of this type that can have the same `name`.  A value of `None` means unlimited.  The `BaseHeader` value for this attribute is `None`; it is expected that specialized header classes will override this value as needed.
  """

  name: str
  """
  The name of the header (the portion of the field before the ':').  This is exactly the value passed in the
  """

  defects: tuple[MessageDefect, ...]
  """
  A tuple of `email.errors.HeaderDefect` instances reporting any RFC compliance problems found during parsing.  The email package tries to be complete about detecting compliance issues.  See the `email.errors` module for a discussion of the types of defects that may be reported.
  """

  def init(self, name: str, *, parse_tree: TokenList, defects: Iterable[MessageDefect]) -> None:
    """
    Initialize the internal state used by `BaseHeader`.
    """
    ...

  def fold(self, *, policy: Policy) -> str:
    """
    Fold header according to policy.
    """
    ...

class UnstructuredHeader:
  """
  An "unstructured" header is the default type of header in `5322`. Any header that does not have a specified syntax is treated as unstructured.  The classic example of an unstructured header is the
  """

  max_count: ClassVar[Literal[1] | None]
  """
  Read `value.max_count` on a `UnstructuredHeader` instance. Handle `None` before using the value.
  """

  def value_parser(self, value: str) -> UnstructuredTokenList:
    """
    unstructured = (*([FWS] vchar) *WSP) / obs-unstruct obs-unstruct = *((*LF *CR *(obs-utext) *LF *CR)) / FWS) obs-utext = %d0 / obs-NO-WS-CTL / LF / CR
    """
    ...

  def parse(self, value: str, kwds: dict[str, Any]) -> None:
    """
    Process input using the syntax recognized by `UnstructuredHeader`.
    """
    ...

class UniqueUnstructuredHeader(UnstructuredHeader):
  """
  Represents a header that may appear only once per message. Access the decoded value through the message header registry.
  """

  max_count: ClassVar[Literal[1]]
  """
  Class attribute. Access it on the class with `email.headerregistry.UniqueUnstructuredHeader.max_count`.
  """

class DateHeader:
  """
  Header whose value consists of a single timestamp.
  """

  max_count: ClassVar[Literal[1] | None]
  """
  Read `value.max_count` on a `DateHeader` instance. Handle `None` before using the value.
  """

  def init(self, name: str, *, parse_tree: TokenList, defects: Iterable[MessageDefect], datetime: _datetime) -> None:
    """
    Initialize the internal state used by `DateHeader`.
    """
    ...

  datetime: _datetime | None
  """
  If the header value can be recognized as a valid date of one form or another, this attribute will contain a `datetime.datetime` instance representing that date.  If the timezone of the input date is specified as `-0000` (indicating it is in UTC but contains no information about the source timezone), then `.datetime` will be a naive `datetime.datetime`.
  """

  def value_parser(self, value: str) -> UnstructuredTokenList:
    """
    unstructured = (*([FWS] vchar) *WSP) / obs-unstruct obs-unstruct = *((*LF *CR *(obs-utext) *LF *CR)) / FWS) obs-utext = %d0 / obs-NO-WS-CTL / LF / CR
    """
    ...

  def parse(self, value: str | _datetime, kwds: dict[str, Any]) -> None:
    """
    Process input using the syntax recognized by `DateHeader`.
    """
    ...

class UniqueDateHeader(DateHeader):
  """
  Header whose value consists of a single timestamp.
  """

  max_count: ClassVar[Literal[1]]
  """
  Class attribute. Access it on the class with `email.headerregistry.UniqueDateHeader.max_count`.
  """

class AddressHeader:
  """
  Address headers are one of the most complex structured header types. The `AddressHeader` class provides a generic interface to any address header.
  """

  max_count: ClassVar[Literal[1] | None]
  """
  Read `value.max_count` on a `AddressHeader` instance. Handle `None` before using the value.
  """

  def init(self, name: str, *, parse_tree: TokenList, defects: Iterable[MessageDefect], groups: Iterable[Group]) -> None:
    """
    Initialize the internal state used by `AddressHeader`.
    """
    ...

  groups: tuple[Group, ...]
  """
  A tuple of `.Group` objects encoding the addresses and groups found in the header value.  Addresses that are not part of a group are represented in this list as single-address `Groups` whose `.Group.display_name` is `None`.
  """

  addresses: tuple[Address, ...]
  """
  A tuple of `.Address` objects encoding all of the individual addresses from the header value.  If the header value contains any groups, the individual addresses from the group are included in the list at the point where the group occurs in the value (that is, the list of addresses is "flattened" into a one dimensional list).
  """

  def value_parser(self, value: str) -> AddressList:
    """
    Value parser for `AddressHeader`. For a `AddressHeader` instance, call `obj.value_parser(value)`.
    """
    ...

  def parse(self, value: str, kwds: dict[str, Any]) -> None:
    """
    Process input using the syntax recognized by `AddressHeader`.
    """
    ...

class UniqueAddressHeader(AddressHeader):
  """
  Represents a header that may appear only once per message. Address fields expose the parsed mailbox and display name.
  """

  max_count: ClassVar[Literal[1]]
  """
  Class attribute. Access it on the class with `email.headerregistry.UniqueAddressHeader.max_count`.
  """

class SingleAddressHeader(AddressHeader):
  """
  Represents a parsed message header. Address fields expose the parsed mailbox and display name.
  """

  address: Address
  """
  The single address encoded by the header value.  If the header value actually contains more than one address (which would be a violation of the RFC under the default `email.policy`), accessing this attribute will result in a `ValueError`.
  """

class UniqueSingleAddressHeader(SingleAddressHeader):
  """
  Represents a header that may appear only once per message. Address fields expose the parsed mailbox and display name.
  """

  max_count: ClassVar[Literal[1]]
  """
  Class attribute. Access it on the class with `email.headerregistry.UniqueSingleAddressHeader.max_count`.
  """

class MIMEVersionHeader:
  """
  Represents a parsed message header. Access the decoded value through the message header registry.
  """

  max_count: ClassVar[Literal[1]]
  """
  Class attribute. Access it on the class with `email.headerregistry.MIMEVersionHeader.max_count`.
  """

  def init(self, name: str, *, parse_tree: TokenList, defects: Iterable[MessageDefect], version: str | None, major: int | None, minor: int | None) -> None:
    """
    Initialize the internal state used by `MIMEVersionHeader`.
    """
    ...

  version: str | None
  """
  The version number as a string, with any whitespace and/or comments removed.
  """

  major: int | None
  """
  The major version number as an integer
  """

  minor: int | None
  """
  The minor version number as an integer
  """

  def value_parser(self, value: str) -> MIMEVersion:
    """
    Value parser for `MIMEVersionHeader`. For a `MIMEVersionHeader` instance, call `obj.value_parser(value)`.
    """
    ...

  def parse(self, value: str, kwds: dict[str, Any]) -> None:
    """
    Process input using the syntax recognized by `MIMEVersionHeader`.
    """
    ...

class ParameterizedMIMEHeader:
  """
  MIME headers all start with the prefix 'Content-'.  Each specific header has a certain value, described under the class for that header.  Some can also take a list of supplemental parameters, which have a common format. This class serves as a base for all the MIME headers that take parameters.
  """

  max_count: ClassVar[Literal[1]]
  """
  Class attribute. Access it on the class with `email.headerregistry.ParameterizedMIMEHeader.max_count`.
  """

  def init(self, name: str, *, parse_tree: TokenList, defects: Iterable[MessageDefect], params: Mapping[str, Any]) -> None:
    """
    Initialize the internal state used by `ParameterizedMIMEHeader`.
    """
    ...

  params: types.MappingProxyType[str, Any]
  """
  A dictionary mapping parameter names to parameter values.
  """

  def parse(self, value: str, kwds: dict[str, Any]) -> None:
    """
    Process input using the syntax recognized by `ParameterizedMIMEHeader`.
    """
    ...

class ContentTypeHeader(ParameterizedMIMEHeader):
  """
  A `ParameterizedMIMEHeader` class that handles the
  """

  content_type: str
  """
  The content type string, in the form `maintype/subtype`.
  """

  maintype: str
  """
  Returns `self._maintype`.
  """

  subtype: str
  """
  Returns `self._subtype`.
  """

  def value_parser(self, value: str) -> ContentType:
    """
    Value parser for `ContentTypeHeader`. For a `ContentTypeHeader` instance, call `obj.value_parser(value)`.
    """
    ...

class ContentDispositionHeader(ParameterizedMIMEHeader):
  """
  A `ParameterizedMIMEHeader` class that handles the
  """

  content_disposition: str | None
  """
  `inline` and `attachment` are the only valid values in common use.
  """

  def value_parser(self, value: str) -> ContentDisposition:
    """
    Value parser for `ContentDispositionHeader`. For a `ContentDispositionHeader` instance, call `obj.value_parser(value)`.
    """
    ...

class ContentTransferEncodingHeader:
  """
  Handles the `Content-Transfer-Encoding` header.
  """

  max_count: ClassVar[Literal[1]]
  """
  Class attribute. Access it on the class with `email.headerregistry.ContentTransferEncodingHeader.max_count`.
  """

  def init(self, name: str, *, parse_tree: TokenList, defects: Iterable[MessageDefect]) -> None:
    """
    Initialize the internal state used by `ContentTransferEncodingHeader`.
    """
    ...

  cte: str
  """
  Valid values are `7bit`, `8bit`, `base64`, and `quoted-printable`.  See `2045` for more information.
  """

  def parse(self, value: str, kwds: dict[str, Any]) -> None:
    """
    Process input using the syntax recognized by `ContentTransferEncodingHeader`.
    """
    ...

  def value_parser(self, value: str) -> ContentTransferEncoding:
    """
    Value parser for `ContentTransferEncodingHeader`. For a `ContentTransferEncodingHeader` instance, call `obj.value_parser(value)`.
    """
    ...

class MessageIDHeader:
  """
  Represents a parsed message header. Access the decoded value through the message header registry.
  """

  max_count: ClassVar[Literal[1]]
  """
  Class attribute. Access it on the class with `email.headerregistry.MessageIDHeader.max_count`.
  """

  def parse(self, value: str, kwds: dict[str, Any]) -> None:
    """
    Process input using the syntax recognized by `MessageIDHeader`.
    """
    ...

  def value_parser(self, value: str) -> MessageID:
    """
    message-id = "Message-ID:" msg-id CRLF
    """
    ...

class ReferencesHeader:
  """
  Represents a parsed message header. Access the decoded value through the message header registry.
  """

  max_count: ClassVar[Literal[1]]
  """
  Class attribute. Access it on the class with `email.headerregistry.ReferencesHeader.max_count`.
  """

  def parse(self, value: str, kwds: dict[str, Any]) -> None:
    """
    Process input using the syntax recognized by `ReferencesHeader`.
    """
    ...

  def value_parser(self, value: str) -> MessageIDList:
    """
    in-reply-to = "In-Reply-To:" 1*msg-id CRLF references = "References:" 1*msg-id CRLF
    """
    ...

class HeaderRegistry:
  """
  A header_factory and header registry.
  """

  registry: dict[str, type[_HeaderParser]]
  """
  Read `value.registry` on a `HeaderRegistry` instance. The annotated type is `dict[str, type[_HeaderParser]]`.
  """

  base_class: type[BaseHeader]
  """
  Read `value.base_class` on a `HeaderRegistry` instance. The annotated type is `type[BaseHeader]`.
  """

  default_class: type[_HeaderParser]
  """
  Read `value.default_class` on a `HeaderRegistry` instance. The annotated type is `type[_HeaderParser]`.
  """

  def map_to_type(self, name: str, cls: type[BaseHeader]) -> None:
    """
    Register cls as the specialized class for handling "name" headers.
    """
    ...

class Address:
  """
  The class used to represent an email address. The general form of an address is.
  """

  display_name: str
  """
  The display name portion of the address, if any, with all quoting removed.  If the address does not have a display name, this attribute will be an empty string.
  """

  username: str
  """
  The `username` portion of the address, with all quoting removed.
  """

  domain: str
  """
  The `domain` portion of the address.
  """

  addr_spec: str
  """
  The `username@domain` portion of the address, correctly quoted for use as a bare address (the second form shown above).  This attribute is not mutable.
  """

class Group:
  """
  The class used to represent an address group. The general form of an address group is.
  """

  display_name: str | None
  """
  The `display_name` of the group.  If it is `None` and there is exactly one `Address` in `addresses`, then the `Group` represents a single address that is not in a group.
  """

  addresses: tuple[Address, ...]
  """
  A possibly empty tuple of `.Address` objects representing the addresses in the group.
  """
