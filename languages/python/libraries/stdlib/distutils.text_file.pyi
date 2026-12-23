"""
Removed in Python 3.12. Import `distutils.text_file` for text file support. Its public interface includes `TextFile`.
"""

class TextFile:
  """
  Provides a file-like object that takes care of all the things you commonly want to do when processing a text file that has some line-by-line syntax: strip comments (as long as "#" is your comment character), skip blank lines, join adjacent lines by escaping the newline (ie. backslash at end of line), strip leading and/or trailing whitespace. All of these are optional and independently controllable.
  """

  def open(self, filename: str) -> None:
    """
    Open a new file named 'filename'. This overrides both the 'filename' and 'file' arguments to the constructor.
    """
    ...

  def close(self) -> None:
    """
    Close the current file and forget everything we know about it (filename, current line number).
    """
    ...

  def warn(self, msg: str, line: list[int] | tuple[int, int] | int | None=None) -> None:
    """
    Print (to stderr) a warning message tied to the current logical line in the current file. If the current logical line in the file spans multiple physical lines, the warning refers to the whole range, eg. "lines 3-5". If 'line' supplied, it overrides the current line number; it may be a list or tuple to indicate a range of physical lines, or an integer for a single physical line.
    """
    ...

  def readline(self) -> str | None:
    """
    Read and return a single logical line from the current file (or from an internal buffer if lines have previously been "unread" with 'unreadline()'). If the 'join_lines' option is true, this may involve reading multiple physical lines concatenated into a single string. Updates the current line number, so calling 'warn()' after 'readline()' emits a warning about the physical line(s) just read.
    """
    ...

  def readlines(self) -> list[str]:
    """
    Read and return the list of all logical lines remaining in the current file.
    """
    ...

  def unreadline(self, line: str) -> str:
    """
    Push 'line' (a string) onto an internal buffer that will be checked by future 'readline()' calls. Handy for implementing a parser with line-at-a-time lookahead.
    """
    ...
