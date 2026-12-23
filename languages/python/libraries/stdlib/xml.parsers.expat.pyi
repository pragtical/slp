"""
Interface to the Expat non-validating XML parser.
"""

class ExpatError(Exception):
  """
  The exception raised when Expat reports an error.  See section
  """

  code: int
  """
  Expat's internal error number for the specific error.  The
  """

  lineno: int
  """
  Line number on which the error was detected.  The first line is numbered `1`.
  """

  offset: int
  """
  Character offset into the line where the error occurred.  The first column is numbered `0`.
  """
