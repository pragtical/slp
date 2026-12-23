"""
Miscellaneous utilities.
"""

def quote(str: str) -> str:
  """
  Return a new string with backslashes in *str* replaced by two backslashes, and double quotes replaced by backslash-double quote.
  """
  ...

def unquote(str: str) -> str:
  """
  Remove quotes from a string.
  """
  ...

def parseaddr(addr: str | list[str], *, strict: bool=True) -> tuple[str, str]:
  """
  Parse addr into its constituent realname and email address parts.
  """
  ...

def formataddr(pair: tuple[str | None, str], charset: str | Charset='utf-8') -> str:
  """
  The inverse of parseaddr(), this takes a 2-tuple of the form (realname, email_address) and returns the string value suitable for an RFC 2822 From, To or Cc header.
  """
  ...

def getaddresses(fieldvalues: Iterable[str], *, strict: bool=True) -> list[tuple[str, str]]:
  """
  Return a list of (REALNAME, EMAIL) or ('','') for each fieldvalue.
  """
  ...

def parsedate(data: None) -> None:
  """
  Attempts to parse a date according to the rules in `2822#section-3.3`. However, some mailers don't follow that format as specified, so `parsedate` tries to guess correctly in such cases.  *date* is a string containing an `2822` date, such as `"Mon, 20 Nov 1995 19:12:08 -0500"`.  If it succeeds in parsing the date, `parsedate` returns a 9-tuple that can be passed directly to
  """
  ...

def parsedate(data: str) -> tuple[int, int, int, int, int, int, int, int, int] | None:
  """
  Attempts to parse a date according to the rules in `2822#section-3.3`. However, some mailers don't follow that format as specified, so `parsedate` tries to guess correctly in such cases.  *date* is a string containing an `2822` date, such as `"Mon, 20 Nov 1995 19:12:08 -0500"`.  If it succeeds in parsing the date, `parsedate` returns a 9-tuple that can be passed directly to
  """
  ...

def parsedate_tz(data: None) -> None:
  """
  Performs the same function as `parsedate`, but returns either `None` or a 10-tuple; the first 9 elements make up a tuple that can be passed directly to
  """
  ...

def parsedate_tz(data: str) -> _PDTZ | None:
  """
  Performs the same function as `parsedate`, but returns either `None` or a 10-tuple; the first 9 elements make up a tuple that can be passed directly to
  """
  ...

def parsedate_to_datetime(data: str) -> datetime.datetime:
  """
  The inverse of `format_datetime`.  Performs the same function as
  """
  ...

def mktime_tz(data: _PDTZ) -> int:
  """
  Turn a 10-tuple as returned by `parsedate_tz` into a UTC timestamp (seconds since the Epoch).  If the timezone item in the tuple is `None`, assume local time.
  """
  ...

def formatdate(timeval: float | None=None, localtime: bool=False, usegmt: bool=False) -> str:
  """
  Fri, 09 Nov 2001 01:08:47 -0000
  """
  ...

def format_datetime(dt: datetime.datetime, usegmt: bool=False) -> str:
  """
  Turn a datetime into a date string as specified in RFC 2822.
  """
  ...

def localtime(dt: datetime.datetime | None=None) -> datetime.datetime:
  """
  Return local time as an aware datetime object.
  """
  ...

def localtime(dt: datetime.datetime | None=None) -> datetime.datetime:
  """
  Return local time as an aware datetime object.
  """
  ...

def localtime(dt: datetime.datetime | None=None, isdst: Unused=None) -> datetime.datetime:
  """
  Return local time as an aware datetime object.
  """
  ...

def localtime(dt: datetime.datetime | None=None, isdst: int=-1) -> datetime.datetime:
  """
  Return local time as an aware datetime object.
  """
  ...

def make_msgid(idstring: str | None=None, domain: str | None=None) -> str:
  """
  <142480216486.20800.16526388040877946887@nightshade.la.mastaler.com>
  """
  ...

def decode_rfc2231(s: str) -> tuple[str | None, str | None, str]:
  """
  Decode string according to RFC 2231
  """
  ...

def encode_rfc2231(s: str, charset: str | None=None, language: str | None=None) -> str:
  """
  Encode string according to RFC 2231.
  """
  ...

def collapse_rfc2231_value(value: _ParamType, errors: str='replace', fallback_charset: str='us-ascii') -> str:
  """
  When a header parameter is encoded in `2231` format,
  """
  ...

def decode_params(params: list[tuple[str, str]]) -> list[tuple[str, _ParamType]]:
  """
  Decode parameters list according to RFC 2231.
  """
  ...
