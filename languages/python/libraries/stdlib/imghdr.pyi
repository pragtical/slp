"""
Removed in Python 3.13. Recognize image file formats based on their first few bytes.
"""

def what(file: StrPath | _ReadableBinary, h: None=None) -> str | None:
  """
  Tests the image data contained in the file named by *file*, and returns a string describing the image type. If optional *h* is provided, the *file* argument is ignored and *h* is assumed to contain the byte stream to test.
  """
  ...

def what(file: Any, h: bytes) -> str | None:
  """
  Tests the image data contained in the file named by *file*, and returns a string describing the image type. If optional *h* is provided, the *file* argument is ignored and *h* is assumed to contain the byte stream to test.
  """
  ...

tests: list[Callable[[bytes, BinaryIO | None], str | None]]
"""
Access `imghdr.tests` as a `list[Callable[[bytes, BinaryIO | None], str | None]]` value after importing `imghdr`.
"""
