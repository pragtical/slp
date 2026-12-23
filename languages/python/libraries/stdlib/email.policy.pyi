"""
This will be the home for the policy that hooks in the new code that adds all the email6 features.
"""

class EmailPolicy:
  """
  + PROVISIONAL
  """

  utf8: bool
  """
  If `False`, follow `5322`, supporting non-ASCII characters in headers by encoding them as "encoded words".  If `True`, follow
  """

  refold_source: str
  """
  If the value for a header in the `Message` object originated from a
  """

  header_factory: Callable[[str, Any], Any]
  """
  A callable that takes two arguments, `name` and `value`, where `name` is a header field name and `value` is an unfolded header field value, and returns a string subclass that represents that header.  A default `header_factory` (see `email.headerregistry`) is provided that supports custom parsing for the various address and date `5322` header field types, and the major MIME header field stypes.  Support for additional custom parsing will be added in the future.
  """

  content_manager: ContentManager
  """
  An object with at least two methods: get_content and set_content.  When the `email.message.EmailMessage.get_content` or
  """

  def header_source_parse(self, sourcelines: list[str]) -> tuple[str, str]:
    """
    + The name is parsed as everything up to the ':' and returned unmodified. The value is determined by stripping leading whitespace off the remainder of the first line joined with all subsequent lines, and stripping any trailing carriage return or linefeed characters. (This is the same as Compat32).
    """
    ...

  def header_store_parse(self, name: str, value: Any) -> tuple[str, Any]:
    """
    + The name is returned unchanged. If the input value has a 'name' attribute and it matches the name ignoring case, the value is returned unchanged. Otherwise the name and value are passed to header_factory method, and the resulting custom header object is returned as the value. In this case a ValueError is raised if the input value contains CR or LF characters.
    """
    ...

  def header_fetch_parse(self, name: str, value: str) -> Any:
    """
    + If the value has a 'name' attribute, it is returned to unmodified. Otherwise the name and the value with any linesep characters removed are passed to the header_factory method, and the resulting custom header object is returned. Any surrogateescaped bytes get turned into the Unicode unknown-character glyph.
    """
    ...

  def fold(self, name: str, value: str) -> Any:
    """
    + Header folding is controlled by the refold_source policy setting. A value is considered to be a 'source value' if and only if it does not have a 'name' attribute (having a 'name' attribute means it is a header object of some sort).
    """
    ...

  def fold_binary(self, name: str, value: str) -> bytes:
    """
    + The same as fold if cte_type is 7bit, except that the returned value is bytes.
    """
    ...

  def clone(self, *, max_line_length: int | None=..., linesep: str=..., cte_type: str=..., raise_on_defect: bool=..., mangle_from_: bool=..., message_factory: _MessageFactory[_MessageT] | None=..., verify_generated_headers: bool=..., utf8: bool=..., refold_source: str=..., header_factory: Callable[[str, str], str]=..., content_manager: ContentManager=...) -> EmailPolicy:
    """
    Return a new instance with specified attributes changed.
    """
    ...

default: EmailPolicy[EmailMessage]
"""
Access `email.policy.default` as a `EmailPolicy[EmailMessage]` value after importing `email.policy`.
"""

SMTP: EmailPolicy[EmailMessage]
"""
Reference `email.policy.SMTP` by name instead of assuming a particular numeric value. Check availability with `hasattr(email.policy, 'SMTP')` on other platforms.
"""

SMTPUTF8: EmailPolicy[EmailMessage]
"""
The same as `SMTP` except that `EmailPolicy.utf8` is `True`. Useful for serializing messages to a message store without using encoded words in the headers.  Should only be used for SMTP transmission if the sender or recipient addresses have non-ASCII characters (the
"""

HTTP: EmailPolicy[EmailMessage]
"""
Suitable for serializing headers with for use in HTTP traffic.  Like `SMTP` except that `max_line_length` is set to `None` (unlimited).
"""

strict: EmailPolicy[EmailMessage]
"""
Access `email.policy.strict` as a `EmailPolicy[EmailMessage]` value after importing `email.policy`.
"""

class Compat32:
  """
  This concrete `Policy` is the backward compatibility policy.  It replicates the behavior of the email package in Python 3.2.  The
  """

  def header_source_parse(self, sourcelines: list[str]) -> tuple[str, str]:
    """
    The name is parsed as everything up to the '`:`' and returned unmodified.  The value is determined by stripping leading whitespace off the remainder of the first line, joining all subsequent lines together, and stripping any trailing carriage return or linefeed characters.
    """
    ...

  def header_store_parse(self, name: str, value: str) -> tuple[str, str]:
    """
    The name and value are returned unmodified.
    """
    ...

  def header_fetch_parse(self, name: str, value: str) -> str | Header:
    """
    If the value contains binary data, it is converted into a
    """
    ...

  def fold(self, name: str, value: str) -> str:
    """
    Headers are folded using the `email.header.Header` folding algorithm, which preserves existing line breaks in the value, and wraps each resulting line to the `max_line_length`.  Non-ASCII binary data are CTE encoded using the `unknown-8bit` charset.
    """
    ...

  def fold_binary(self, name: str, value: str) -> bytes:
    """
    Headers are folded using the `email.header.Header` folding algorithm, which preserves existing line breaks in the value, and wraps each resulting line to the `max_line_length`.  If `cte_type` is `7bit`, non-ascii binary data is CTE encoded using the `unknown-8bit` charset.  Otherwise the original source header is used, with its existing line breaks and any (RFC invalid) binary data it may contain.
    """
    ...

class Policy:
  """
  This is the `abstract base class` for all policy classes.  It provides default implementations for a couple of trivial methods, as well as the implementation of the immutability property, the `clone` method, and the constructor semantics.
  """

  def handle_defect(self, obj: Message[Any, Any], defect: MessageDefect) -> None:
    """
    Handle a *defect* found on *obj*.  When the email package calls this method, *defect* will always be a subclass of
    """
    ...

  def register_defect(self, obj: Message[Any, Any], defect: MessageDefect) -> None:
    """
    Register a *defect* on *obj*.  In the email package, *defect* will always be a subclass of `email.errors.MessageDefect`.
    """
    ...

  def header_max_count(self, name: str) -> int | None:
    """
    Return the maximum allowed number of headers named *name*.
    """
    ...

  def header_source_parse(self, sourcelines: list[str]) -> tuple[str, str]:
    """
    The email package calls this method with a list of strings, each string ending with the line separation characters found in the source being parsed.  The first line includes the field header name and separator. All whitespace in the source is preserved.  The method should return the `(name, value)` tuple that is to be stored in the `Message` to represent the parsed header.
    """
    ...

  def header_store_parse(self, name: str, value: str) -> tuple[str, str]:
    """
    The email package calls this method with the name and value provided by the application program when the application program is modifying a `Message` programmatically (as opposed to a `Message` created by a parser).  The method should return the `(name, value)` tuple that is to be stored in the `Message` to represent the header.
    """
    ...

  def header_fetch_parse(self, name: str, value: str) -> str:
    """
    The email package calls this method with the *name* and *value* currently stored in the `Message` when that header is requested by the application program, and whatever the method returns is what is passed back to the application as the value of the header being retrieved. Note that there may be more than one header with the same name stored in the `Message`; the method is passed the specific name and value of the header destined to be returned to the application.
    """
    ...

  def fold(self, name: str, value: str) -> str:
    """
    The email package calls this method with the *name* and *value* currently stored in the `Message` for a given header.  The method should return a string that represents that header "folded" correctly (according to the policy settings) by composing the *name* with the *value* and inserting
    """
    ...

  def fold_binary(self, name: str, value: str) -> bytes:
    """
    The same as `fold`, except that the returned value should be a bytes object rather than a string.
    """
    ...

compat32: Compat32[Message[str, str]]
"""
An instance of `Compat32`, providing  backward compatibility with the behavior of the email package in Python 3.2.
"""
