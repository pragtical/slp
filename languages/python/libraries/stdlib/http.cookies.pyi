"""
Here's a sample session to show how to use this module. At the moment, this is the only documentation.
"""

class CookieError(Exception):
  """
  Common base class for all non-exit exceptions.
  """

class Morsel:
  """
  A class to hold ONE (key, value) pair.
  """

  value: str | MaybeNone
  """
  The value of the cookie.
  """

  coded_value: _T | MaybeNone
  """
  The encoded value of the cookie --- this is what should be sent.
  """

  key: str | MaybeNone
  """
  The name of the cookie.
  """

  def set(self, key: str, val: str, coded_val: _T) -> None:
    """
    Set the *key*, *value* and *coded_value* attributes.
    """
    ...

  def setdefault(self, key: str, val: str | None=None) -> str:
    """
    Insert key with a value of default if key is not in the dictionary.
    """
    ...

  def update(self, values: Iterable[tuple[str, str]] | SupportsKeysAndGetItem[str, str]) -> None:
    """
    Update the values in the Morsel dictionary with the values in the dictionary *values*.  Raise an error if any of the keys in the *values* dict is not a valid `2109` attribute.
    """
    ...

  def isReservedKey(self, K: str) -> bool:
    """
    Whether *K* is a member of the set of keys of a `Morsel`.
    """
    ...

  def output(self, attrs: Container[str] | None=None, header: str='Set-Cookie:') -> str:
    """
    Return a string representation of the Morsel, suitable to be sent as an HTTP header. By default, all the attributes are included, unless *attrs* is given, in which case it should be a list of attributes to use. *header* is by default `"Set-Cookie:"`.
    """
    ...

  def js_output(self, attrs: Container[str] | None=None) -> str:
    """
    Return an embeddable JavaScript snippet, which, if run on a browser which supports JavaScript, will act the same as if the HTTP header was sent.
    """
    ...

  def OutputString(self, attrs: Container[str] | None=None) -> str:
    """
    Return a string representing the Morsel, without any surrounding HTTP or JavaScript.
    """
    ...

class BaseCookie:
  """
  A container class for a set of Morsels.
  """

  def value_decode(self, val: str) -> tuple[_T, str]:
    """
    real_value, coded_value = value_decode(STRING) Called prior to setting a cookie's value from the network representation. The VALUE is the value read from HTTP header. Override this function to modify the behavior of cookies.
    """
    ...

  def value_encode(self, val: _T) -> tuple[str, str]:
    """
    real_value, coded_value = value_encode(VALUE) Called prior to setting a cookie's value from the dictionary representation. The VALUE is the value being assigned. Override this function to modify the behavior of cookies.
    """
    ...

  def output(self, attrs: Container[str] | None=None, header: str='Set-Cookie:', sep: str='\r\n') -> str:
    """
    Return a string suitable for HTTP.
    """
    ...

  def js_output(self, attrs: Container[str] | None=None) -> str:
    """
    Return a string suitable for JavaScript.
    """
    ...

  def load(self, rawdata: str | SupportsItems[str, str | Morsel[Any]]) -> None:
    """
    Load cookies from a string (presumably HTTP_COOKIE) or from a dictionary. Loading cookies from a dictionary 'd' is equivalent to calling: map(Cookie.__setitem__, d.keys(), d.values())
    """
    ...

class SimpleCookie:
  """
  SimpleCookie supports strings as cookie values. When setting the value using the dictionary assignment notation, SimpleCookie calls the builtin str() to convert the value to a string. Values received from HTTP are kept as strings.
  """
