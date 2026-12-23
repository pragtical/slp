"""
Removed in Python 3.12. Import `distutils.file_util` for file util support. Its public interface includes `copy_file`, `move_file` and `write_file`.
"""

def copy_file(src: StrPath, dst: _StrPathT, preserve_mode: bool | Literal[0, 1]=1, preserve_times: bool | Literal[0, 1]=1, update: bool | Literal[0, 1]=0, link: str | None=None, verbose: bool | Literal[0, 1]=1, dry_run: bool | Literal[0, 1]=0) -> tuple[_StrPathT | str, bool]:
  """
  Copy a file 'src' to 'dst'. If 'dst' is a directory, then 'src' is copied there with the same name; otherwise, it must be a filename. (If the file exists, it will be ruthlessly clobbered.) If 'preserve_mode' is true (the default), the file's mode (type and permission bits, or whatever is analogous on the current platform) is copied.
  """
  ...

def copy_file(src: BytesPath, dst: _BytesPathT, preserve_mode: bool | Literal[0, 1]=1, preserve_times: bool | Literal[0, 1]=1, update: bool | Literal[0, 1]=0, link: str | None=None, verbose: bool | Literal[0, 1]=1, dry_run: bool | Literal[0, 1]=0) -> tuple[_BytesPathT | bytes, bool]:
  """
  Copy a file 'src' to 'dst'. If 'dst' is a directory, then 'src' is copied there with the same name; otherwise, it must be a filename. (If the file exists, it will be ruthlessly clobbered.) If 'preserve_mode' is true (the default), the file's mode (type and permission bits, or whatever is analogous on the current platform) is copied.
  """
  ...

def move_file(src: StrPath, dst: _StrPathT, verbose: bool | Literal[0, 1]=1, dry_run: bool | Literal[0, 1]=0) -> _StrPathT | str:
  """
  Move a file 'src' to 'dst'. If 'dst' is a directory, the file will be moved into it with the same name; otherwise, 'src' is just renamed to 'dst'. Return the new full name of the file.
  """
  ...

def move_file(src: BytesPath, dst: _BytesPathT, verbose: bool | Literal[0, 1]=1, dry_run: bool | Literal[0, 1]=0) -> _BytesPathT | bytes:
  """
  Move a file 'src' to 'dst'. If 'dst' is a directory, the file will be moved into it with the same name; otherwise, 'src' is just renamed to 'dst'. Return the new full name of the file.
  """
  ...

def write_file(filename: StrOrBytesPath, contents: Iterable[str]) -> None:
  """
  Create a file with the specified name and write 'contents' (a sequence of strings without line terminators) to it.
  """
  ...
