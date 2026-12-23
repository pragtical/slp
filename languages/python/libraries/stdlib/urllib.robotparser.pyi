"""
robotparser.py
"""

class RequestRate(NamedTuple):
  """
  Extends `NamedTuple` for request rate. Returned by `robotparser.RobotFileParser.request_rate()`.
  """

  requests: int
  """
  Read `value.requests` on a `RequestRate` instance. The annotated type is `int`.
  """

  seconds: int
  """
  Read `value.seconds` on a `RequestRate` instance. The annotated type is `int`.
  """

class RobotFileParser:
  """
  This class provides a set of methods to read, parse and answer questions about a single robots.txt file.
  """

  def set_url(self, url: str) -> None:
    """
    Sets the URL referring to a robots.txt file.
    """
    ...

  def read(self) -> None:
    """
    Reads the robots.txt URL and feeds it to the parser.
    """
    ...

  def parse(self, lines: Iterable[str]) -> None:
    """
    Parse the input lines from a robots.txt file.
    """
    ...

  def can_fetch(self, useragent: str, url: str) -> bool:
    """
    using the parsed robots.txt decide if useragent can fetch url
    """
    ...

  def mtime(self) -> int:
    """
    Returns the time the robots.txt file was last fetched.
    """
    ...

  def modified(self) -> None:
    """
    Sets the time the robots.txt file was last fetched to the current time.
    """
    ...

  def crawl_delay(self, useragent: str) -> str | None:
    """
    Returns the value of the `Crawl-delay` parameter from `robots.txt` for the *useragent* in question.  If there is no such parameter or it doesn't apply to the *useragent* specified or the `robots.txt` entry for this parameter has invalid syntax, return `None`.
    """
    ...

  def request_rate(self, useragent: str) -> RequestRate | None:
    """
    Returns the contents of the `Request-rate` parameter from `robots.txt` as a `named tuple` `RequestRate(requests, seconds)`. If there is no such parameter or it doesn't apply to the *useragent* specified or the `robots.txt` entry for this parameter has invalid syntax, return `None`.
    """
    ...

  def site_maps(self) -> list[str] | None:
    """
    Returns the contents of the `Sitemap` parameter from `robots.txt` in the form of a `list`. If there is no such parameter or the `robots.txt` entry for this parameter has invalid syntax, return `None`.
    """
    ...
