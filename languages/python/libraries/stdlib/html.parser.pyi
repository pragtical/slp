"""
A parser for HTML and XHTML.
"""

class HTMLParser(ParserBase):
  """
  Find tags and other markup and call handler functions.
  """

  CDATA_CONTENT_ELEMENTS: tuple[str, ...]
  """
  Read `value.CDATA_CONTENT_ELEMENTS` on a `HTMLParser` instance. The annotated type is `tuple[str, ...]`.
  """

  RCDATA_CONTENT_ELEMENTS: tuple[str, ...]
  """
  Read `value.RCDATA_CONTENT_ELEMENTS` on a `HTMLParser` instance. The annotated type is `tuple[str, ...]`.
  """

  def feed(self, data: str) -> None:
    """
    Feed data to the parser.
    """
    ...

  def close(self) -> None:
    """
    Handle any buffered data.
    """
    ...

  def get_starttag_text(self) -> str | None:
    """
    Return full source of start tag: '<...>'.
    """
    ...

  def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
    """
    This method is called to handle the start tag of an element (e.g. `<div id="main">`).
    """
    ...

  def handle_endtag(self, tag: str) -> None:
    """
    This method is called to handle the end tag of an element (e.g. `</div>`).
    """
    ...

  def handle_startendtag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
    """
    Similar to handle_starttag`, but called when the parser encounters an XHTML-style empty tag (``).  This method may be overridden by subclasses which require this particular lexical information; the default implementation simply calls `handle_starttag` and `handle_endtag`.
    """
    ...

  def handle_data(self, data: str) -> None:
    """
    This method is called to process arbitrary data (e.g. text nodes and the content of elements like `script` and `style`).
    """
    ...

  def handle_entityref(self, name: str) -> None:
    """
    This method is called to process a named character reference of the form `&name;` (e.g. `&gt;`), where *name* is a general entity reference (e.g. `'gt'`). This method is only called if *convert_charrefs* is false.
    """
    ...

  def handle_charref(self, name: str) -> None:
    """
    This method is called to process decimal and hexadecimal numeric character references of the form `&#{NNN};` and `&#x{NNN};`.  For example, the decimal equivalent for `&gt;` is `&#62;`, whereas the hexadecimal is `&#x3E;`; in this case the method will receive `'62'` or `'x3E'`. This method is only called if *convert_charrefs* is false.
    """
    ...

  def handle_comment(self, data: str) -> None:
    """
    This method is called when a comment is encountered (e.g. `<!--comment-->`).
    """
    ...

  def handle_decl(self, decl: str) -> None:
    """
    This method is called to handle an HTML doctype declaration (e.g. `<!DOCTYPE html>`).
    """
    ...

  def handle_pi(self, data: str) -> None:
    """
    Method called when a processing instruction is encountered.  The *data* parameter will contain the entire processing instruction. For example, for the processing instruction `<?proc color='red'>`, this method would be called as `handle_pi("proc color='red'")`.  It is intended to be overridden by a derived class; the base class implementation does nothing.
    """
    ...

  def check_for_whole_start_tag(self, i: int) -> int:
    """
    Validate for whole start tag for `HTMLParser`.
    """
    ...

  def clear_cdata_mode(self) -> None:
    """
    Clear cdata mode using `HTMLParser`. Use `parser.HTMLParser.clear_cdata_mode` from `html.parser`.
    """
    ...

  def goahead(self, end: bool) -> None:
    """
    Goahead for `HTMLParser`. For a `HTMLParser` instance, call `obj.goahead(end)`.
    """
    ...

  def parse_bogus_comment(self, i: int, report: bool=True) -> int:
    """
    Parse bogus comment for `HTMLParser`.
    """
    ...

  def parse_endtag(self, i: int) -> int:
    """
    Parse endtag for `HTMLParser`.
    """
    ...

  def parse_html_declaration(self, i: int) -> int:
    """
    Parse HTML declaration for `HTMLParser`.
    """
    ...

  def parse_pi(self, i: int) -> int:
    """
    Parse pi for `HTMLParser`.
    """
    ...

  def parse_starttag(self, i: int) -> int:
    """
    Parse starttag for `HTMLParser`.
    """
    ...

  def set_cdata_mode(self, elem: str, *, escapable: bool=False) -> None:
    """
    Set cdata mode for `HTMLParser`.
    """
    ...

  rawdata: str
  """
  Read `value.rawdata` on a `HTMLParser` instance. The annotated type is `str`.
  """

  cdata_elem: str | None
  """
  Read `value.cdata_elem` on a `HTMLParser` instance. Handle `None` before using the value.
  """

  convert_charrefs: bool
  """
  Read `value.convert_charrefs` on a `HTMLParser` instance. The annotated type is `bool`.
  """

  interesting: Pattern[str]
  """
  Read `value.interesting` on a `HTMLParser` instance. The annotated type is `Pattern[str]`.
  """

  lasttag: str
  """
  Read `value.lasttag` on a `HTMLParser` instance. The annotated type is `str`.
  """
