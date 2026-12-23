"""
Basic message object for the email package object model.
"""

class Message:
  """
  Basic message object.
  """

  policy: Policy[Any]
  """
  Read `value.policy` on a `Message` instance. The annotated type is `Policy[Any]`.
  """

  preamble: str | None
  """
  The format of a MIME document allows for some text between the blank line following the headers, and the first multipart boundary string. Normally, this text is never visible in a MIME-aware mail reader because it falls outside the standard MIME armor.  However, when viewing the raw text of the message, or when viewing the message in a non-MIME aware reader, this text can become visible.
  """

  epilogue: str | None
  """
  The *epilogue* attribute acts the same way as the *preamble* attribute, except that it contains text that appears between the last boundary and the end of the message.
  """

  defects: list[MessageDefect]
  """
  The *defects* attribute contains a list of all the problems found when parsing this message.  See `email.errors` for a detailed description of the possible parsing defects.
  """

  def is_multipart(self) -> bool:
    """
    Return True if the message consists of multiple parts.
    """
    ...

  def set_unixfrom(self, unixfrom: str) -> None:
    """
    Set the message's envelope header to *unixfrom*, which should be a string.
    """
    ...

  def get_unixfrom(self) -> str | None:
    """
    Return the message's envelope header.  Defaults to `None` if the envelope header was never set.
    """
    ...

  def attach(self, payload: _PayloadType) -> None:
    """
    Add the given payload to the current payload.
    """
    ...

  def get_payload(self, i: int, decode: Literal[True]) -> None:
    """
    Return a reference to the payload.
    """
    ...

  def get_payload(self, i: int, decode: Literal[False]=False) -> _PayloadType | MaybeNone:
    """
    Return a reference to the payload.
    """
    ...

  def get_payload(self, i: None=None, decode: Literal[False]=False) -> _PayloadType | _MultipartPayloadType | MaybeNone:
    """
    Return a reference to the payload.
    """
    ...

  def get_payload(self, i: None=None, *, decode: Literal[True]) -> _EncodedPayloadType | MaybeNone:
    """
    Return a reference to the payload.
    """
    ...

  def get_payload(self, i: None, decode: Literal[True]) -> _EncodedPayloadType | MaybeNone:
    """
    Return a reference to the payload.
    """
    ...

  def set_payload(self, payload: _SupportsDecodeToPayload | _PayloadType | _MultipartPayloadType, charset: None=None) -> None:
    """
    Set the payload to the given value.
    """
    ...

  def set_payload(self, payload: _SupportsEncodeToPayload | _SupportsDecodeToPayload | _PayloadType | _MultipartPayloadType, charset: Charset | str) -> None:
    """
    Set the payload to the given value.
    """
    ...

  def set_charset(self, charset: _CharsetType) -> None:
    """
    Set the charset of the payload to a given character set.
    """
    ...

  def get_charset(self) -> _CharsetType:
    """
    Return the Charset instance associated with the message's payload.
    """
    ...

  def keys(self) -> list[str]:
    """
    Return a list of all the message's header field names.
    """
    ...

  def values(self) -> list[_HeaderT_co]:
    """
    Return a list of all the message's header values.
    """
    ...

  def items(self) -> list[tuple[str, _HeaderT_co]]:
    """
    Get all the message's header fields and values.
    """
    ...

  def get(self, name: str, failobj: None=None) -> _HeaderT_co | None:
    """
    Get a header value.
    """
    ...

  def get(self, name: str, failobj: _T) -> _HeaderT_co | _T:
    """
    Get a header value.
    """
    ...

  def get_all(self, name: str, failobj: None=None) -> list[_HeaderT_co] | None:
    """
    Return a list of all the values for the named field.
    """
    ...

  def get_all(self, name: str, failobj: _T) -> list[_HeaderT_co] | _T:
    """
    Return a list of all the values for the named field.
    """
    ...

  def add_header(self, _name: str, _value: str, **_params: _ParamsType) -> None:
    """
    Extended header setting.
    """
    ...

  def replace_header(self, _name: str, _value: _HeaderParamT_contra) -> None:
    """
    Replace a header.
    """
    ...

  def get_content_type(self) -> str:
    """
    Return the message's content type.
    """
    ...

  def get_content_maintype(self) -> str:
    """
    Return the message's main content type.
    """
    ...

  def get_content_subtype(self) -> str:
    """
    Returns the message's sub-content type.
    """
    ...

  def get_default_type(self) -> str:
    """
    Return the 'default' content type.
    """
    ...

  def set_default_type(self, ctype: str) -> None:
    """
    Set the 'default' content type.
    """
    ...

  def get_params(self, failobj: None=None, header: str='content-type', unquote: bool=True) -> list[tuple[str, str]] | None:
    """
    Return the message's Content-Type parameters, as a list.
    """
    ...

  def get_params(self, failobj: _T, header: str='content-type', unquote: bool=True) -> list[tuple[str, str]] | _T:
    """
    Return the message's Content-Type parameters, as a list.
    """
    ...

  def get_param(self, param: str, failobj: None=None, header: str='content-type', unquote: bool=True) -> _ParamType | None:
    """
    Return the parameter value if found in the Content-Type header.
    """
    ...

  def get_param(self, param: str, failobj: _T, header: str='content-type', unquote: bool=True) -> _ParamType | _T:
    """
    Return the parameter value if found in the Content-Type header.
    """
    ...

  def del_param(self, param: str, header: str='content-type', requote: bool=True) -> None:
    """
    Remove the given parameter completely from the Content-Type header.
    """
    ...

  def set_type(self, type: str, header: str='Content-Type', requote: bool=True) -> None:
    """
    Set the main type and subtype for the Content-Type header.
    """
    ...

  def get_filename(self, failobj: None=None) -> str | None:
    """
    Return the filename associated with the payload if present.
    """
    ...

  def get_filename(self, failobj: _T) -> str | _T:
    """
    Return the filename associated with the payload if present.
    """
    ...

  def get_boundary(self, failobj: None=None) -> str | None:
    """
    Return the boundary associated with the payload if present.
    """
    ...

  def get_boundary(self, failobj: _T) -> str | _T:
    """
    Return the boundary associated with the payload if present.
    """
    ...

  def set_boundary(self, boundary: str) -> None:
    """
    Set the boundary parameter in Content-Type to 'boundary'.
    """
    ...

  def get_content_charset(self) -> str | None:
    """
    Return the charset parameter of the Content-Type header.
    """
    ...

  def get_content_charset(self, failobj: _T) -> str | _T:
    """
    Return the charset parameter of the Content-Type header.
    """
    ...

  def get_charsets(self, failobj: None=None) -> list[str | None]:
    """
    Return a list containing the charset(s) used in this message.
    """
    ...

  def get_charsets(self, failobj: _T) -> list[str | _T]:
    """
    Return a list containing the charset(s) used in this message.
    """
    ...

  def walk(self) -> Generator[Self]:
    """
    The `walk` method is an all-purpose generator which can be used to iterate over all the parts and subparts of a message object tree, in depth-first traversal order.  You will typically use `walk` as the iterator in a `for` loop; each iteration returns the next subpart.
    """
    ...

  def get_content_disposition(self) -> str | None:
    """
    Return the message's content-disposition if it exists, or None.
    """
    ...

  def as_string(self, unixfrom: bool=False, maxheaderlen: int=0, policy: Policy[Any] | None=None) -> str:
    """
    Return the entire formatted message as a string.
    """
    ...

  def as_bytes(self, unixfrom: bool=False, policy: Policy[Any] | None=None) -> bytes:
    """
    Return the entire formatted message as a bytes object.
    """
    ...

  def set_param(self, param: str, value: str, header: str='Content-Type', requote: bool=True, charset: str | None=None, language: str='', replace: bool=False) -> None:
    """
    Set a parameter in the Content-Type header.
    """
    ...

  def set_raw(self, name: str, value: _HeaderParamT_contra) -> None:
    """
    Store name and value in the model without modification.
    """
    ...

  def raw_items(self) -> Iterator[tuple[str, _HeaderT_co]]:
    """
    Return the (name, value) header pairs without modification.
    """
    ...

class MIMEPart:
  """
  This class represents a subpart of a MIME message.  It is identical to
  """

  def get_body(self, preferencelist: Sequence[str]=('related', 'html', 'plain')) -> MIMEPart[_HeaderRegistryT_co, _HeaderRegistryParamT_contra] | None:
    """
    Return best candidate mime part for display as 'body' of message.
    """
    ...

  def attach(self, payload: Self) -> None:
    """
    Add the given payload to the current payload.
    """
    ...

  def iter_attachments(self) -> Iterator[Self]:
    """
    Return an iterator over the non-main parts of a multipart.
    """
    ...

  def iter_parts(self) -> Iterator[MIMEPart[_HeaderRegistryT_co, _HeaderRegistryParamT_contra]]:
    """
    Return an iterator over all immediate subparts of a multipart.
    """
    ...

  def get_content(self, *args: Any, content_manager: ContentManager | None=None, **kw: Any) -> Any:
    """
    Call the `email.contentmanager.ContentManager.get_content` method of the *content_manager*, passing self as the message object, and passing along any other arguments or keywords as additional arguments. If *content_manager* is not specified, use the `content_manager` specified by the current `email.policy`.
    """
    ...

  def set_content(self, *args: Any, content_manager: ContentManager | None=None, **kw: Any) -> None:
    """
    Call the `email.contentmanager.ContentManager.set_content` method of the *content_manager*, passing self as the message object, and passing along any other arguments or keywords as additional arguments. If *content_manager* is not specified, use the `content_manager` specified by the current `email.policy`.
    """
    ...

  def make_related(self, boundary: str | None=None) -> None:
    """
    Delegates to `self._make_multipart('related', ('alternative', 'mixed'), boundary)`.
    """
    ...

  def make_alternative(self, boundary: str | None=None) -> None:
    """
    Delegates to `self._make_multipart('alternative', ('mixed',), boundary)`.
    """
    ...

  def make_mixed(self, boundary: str | None=None) -> None:
    """
    Delegates to `self._make_multipart('mixed', (), boundary)`.
    """
    ...

  def add_related(self, *args: Any, content_manager: ContentManager | None=..., **kw: Any) -> None:
    """
    Delegates to `self._add_multipart('related', *args, _disp='inline', **kw)`.
    """
    ...

  def add_alternative(self, *args: Any, content_manager: ContentManager | None=..., **kw: Any) -> None:
    """
    Delegates to `self._add_multipart('alternative', *args, **kw)`.
    """
    ...

  def add_attachment(self, *args: Any, content_manager: ContentManager | None=..., **kw: Any) -> None:
    """
    Delegates to `self._add_multipart('mixed', *args, _disp='attachment', **kw)`.
    """
    ...

  def clear(self) -> None:
    """
    Remove the payload and all of the headers.
    """
    ...

  def clear_content(self) -> None:
    """
    Remove the payload and all of the `!Content-` headers, leaving all other headers intact and in their original order.
    """
    ...

  def as_string(self, unixfrom: bool=False, maxheaderlen: int | None=None, policy: Policy[Any] | None=None) -> str:
    """
    Return the entire formatted message as a string.
    """
    ...

  def is_attachment(self) -> bool:
    """
    Return `True` if there is a `Content-Disposition` header and its (case insensitive) value is `attachment`, `False` otherwise.
    """
    ...

class EmailMessage:
  """
  If *policy* is specified use the rules it specifies to update and serialize the representation of the message.  If *policy* is not set, use the
  """
