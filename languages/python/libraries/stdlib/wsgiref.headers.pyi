"""
Manage HTTP Response Headers
"""

tspecials: Pattern[str]
"""
Access `wsgiref.headers.tspecials` as a `Pattern[str]` value after importing `wsgiref.headers`.
"""

class Headers:
  """
  Manage a collection of HTTP response headers
  """

  def get_all(self, name: str) -> list[str]:
    """
    Return a list of all the values for the named field.
    """
    ...

  def get(self, name: str, default: str) -> str:
    """
    Get the first header value for 'name', or return 'default'
    """
    ...

  def get(self, name: str, default: str | None=None) -> str | None:
    """
    Get the first header value for 'name', or return 'default'
    """
    ...

  def keys(self) -> list[str]:
    """
    Return a list of all the header field names.
    """
    ...

  def values(self) -> list[str]:
    """
    Return a list of all header values.
    """
    ...

  def items(self) -> _HeaderList:
    """
    Get all the header fields and values.
    """
    ...

  def setdefault(self, name: str, value: str) -> str:
    """
    Return first matching header value for 'name', or 'value'
    """
    ...

  def add_header(self, _name: str, _value: str | None, **_params: str | None) -> None:
    """
    Extended header setting.
    """
    ...
