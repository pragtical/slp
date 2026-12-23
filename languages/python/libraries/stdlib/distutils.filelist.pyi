"""
Removed in Python 3.12. Import `distutils.filelist` for filelist support. Its public interface includes `FileList`, `findall`, `glob_to_re` and `translate_pattern`.
"""

class FileList:
  """
  A list of files built by on exploring the filesystem and filtered by applying various patterns to what we find there.
  """

  allfiles: Iterable[str] | None
  """
  Read `value.allfiles` on a `FileList` instance. Handle `None` before using the value.
  """

  files: list[str]
  """
  Read `value.files` on a `FileList` instance. The annotated type is `list[str]`.
  """

  def set_allfiles(self, allfiles: Iterable[str]) -> None:
    """
    Set allfiles for `FileList`.
    """
    ...

  def findall(self, dir: str='.') -> None:
    """
    Findall for `FileList`. For a `FileList` instance, call `obj.findall(dir)`.
    """
    ...

  def debug_print(self, msg: str) -> None:
    """
    Print 'msg' to stdout if the global DEBUG (taken from the DISTUTILS_DEBUG environment variable) flag is true.
    """
    ...

  def append(self, item: str) -> None:
    """
    Delegates to `self.files.append(item)`.
    """
    ...

  def extend(self, items: Iterable[str]) -> None:
    """
    Delegates to `self.files.extend(items)`.
    """
    ...

  def sort(self) -> None:
    """
    Sort using `FileList`. Use `filelist.FileList.sort` from `distutils.filelist`.
    """
    ...

  def remove_duplicates(self) -> None:
    """
    Remove duplicates from `FileList`.
    """
    ...

  def process_template_line(self, line: str) -> None:
    """
    Process template line for `FileList`. For a `FileList` instance, call `obj.process_template_line(line)`.
    """
    ...

  def include_pattern(self, pattern: str, anchor: bool | Literal[0, 1]=1, prefix: str | None=None, is_regex: Literal[0, False]=0) -> bool:
    """
    Select strings (presumably filenames) from 'self.files' that match 'pattern', a Unix-style wildcard (glob) pattern. Patterns are not quite the same as implemented by the 'fnmatch' module: '*' and '?' match non-special characters, where "special" is platform- dependent: slash on Unix; colon, slash, and backslash on DOS/Windows; and colon on Mac OS.
    """
    ...

  def include_pattern(self, pattern: str | Pattern[str], *, is_regex: Literal[True, 1]) -> bool:
    """
    Select strings (presumably filenames) from 'self.files' that match 'pattern', a Unix-style wildcard (glob) pattern. Patterns are not quite the same as implemented by the 'fnmatch' module: '*' and '?' match non-special characters, where "special" is platform- dependent: slash on Unix; colon, slash, and backslash on DOS/Windows; and colon on Mac OS.
    """
    ...

  def include_pattern(self, pattern: str | Pattern[str], anchor: bool | Literal[0, 1]=1, prefix: str | None=None, is_regex: bool | Literal[0, 1]=0) -> bool:
    """
    Select strings (presumably filenames) from 'self.files' that match 'pattern', a Unix-style wildcard (glob) pattern. Patterns are not quite the same as implemented by the 'fnmatch' module: '*' and '?' match non-special characters, where "special" is platform- dependent: slash on Unix; colon, slash, and backslash on DOS/Windows; and colon on Mac OS.
    """
    ...

  def exclude_pattern(self, pattern: str, anchor: bool | Literal[0, 1]=1, prefix: str | None=None, is_regex: Literal[0, False]=0) -> bool:
    """
    Remove strings (presumably filenames) from 'files' that match 'pattern'. Other parameters are the same as for 'include_pattern()', above. The list 'self.files' is modified in place. Return True if files are found, False otherwise.
    """
    ...

  def exclude_pattern(self, pattern: str | Pattern[str], *, is_regex: Literal[True, 1]) -> bool:
    """
    Remove strings (presumably filenames) from 'files' that match 'pattern'. Other parameters are the same as for 'include_pattern()', above. The list 'self.files' is modified in place. Return True if files are found, False otherwise.
    """
    ...

  def exclude_pattern(self, pattern: str | Pattern[str], anchor: bool | Literal[0, 1]=1, prefix: str | None=None, is_regex: bool | Literal[0, 1]=0) -> bool:
    """
    Remove strings (presumably filenames) from 'files' that match 'pattern'. Other parameters are the same as for 'include_pattern()', above. The list 'self.files' is modified in place. Return True if files are found, False otherwise.
    """
    ...

def findall(dir: str='.') -> list[str]:
  """
  Find all files under 'dir' and return the list of full filenames. Unless dir is '.', return full filenames with dir prepended.
  """
  ...

def glob_to_re(pattern: str) -> str:
  """
  Translate a shell-like glob pattern to a regular expression; return a string containing the regex. Differs from 'fnmatch.translate()' in that '*' does not match "special characters" (which are platform-specific).
  """
  ...

def translate_pattern(pattern: str, anchor: bool | Literal[0, 1]=1, prefix: str | None=None, is_regex: Literal[False, 0]=0) -> Pattern[str]:
  """
  Translate a shell-like wildcard pattern to a compiled regular expression. Return the compiled regex. If 'is_regex' true, then 'pattern' is directly compiled to a regex (if it's a string) or just returned as-is (assumes it's a regex object).
  """
  ...

def translate_pattern(pattern: str | Pattern[str], *, is_regex: Literal[True, 1]) -> Pattern[str]:
  """
  Translate a shell-like wildcard pattern to a compiled regular expression. Return the compiled regex. If 'is_regex' true, then 'pattern' is directly compiled to a regex (if it's a string) or just returned as-is (assumes it's a regex object).
  """
  ...

def translate_pattern(pattern: str | Pattern[str], anchor: bool | Literal[0, 1]=1, prefix: str | None=None, is_regex: bool | Literal[0, 1]=0) -> Pattern[str]:
  """
  Translate a shell-like wildcard pattern to a compiled regular expression. Return the compiled regex. If 'is_regex' true, then 'pattern' is directly compiled to a regex (if it's a string) or just returned as-is (assumes it's a regex object).
  """
  ...
