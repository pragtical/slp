"""
Standard "encodings" Package
"""

class CodecRegistryError(LookupError, SystemError):
  """
  Raised when a codec is invalid or incompatible.
  """

def normalize_encoding(encoding: str | bytes) -> str:
  """
  Normalize an encoding name.
  """
  ...

def search_function(encoding: str) -> CodecInfo | None:
  """
  Search for the codec module corresponding to the given encoding name *encoding*.
  """
  ...

def win32_code_page_search_function(encoding: str) -> CodecInfo | None:
  """
  Search for a Windows code page encoding *encoding* of the form `cpXXXX`.
  """
  ...

aliases: ..aliases
"""
Re-exported from `.`. Import `aliases` from this public module.
"""
