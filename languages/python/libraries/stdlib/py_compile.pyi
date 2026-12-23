"""
Routine to "compile" a .py file to a .pyc file.
"""

class PyCompileError(Exception):
  """
  Exception raised when an error occurs while attempting to compile the file.
  """

  exc_type_name: str
  """
  Read `value.exc_type_name` on a `PyCompileError` instance. The annotated type is `str`.
  """

  exc_value: BaseException
  """
  Read `value.exc_value` on a `PyCompileError` instance. The annotated type is `BaseException`.
  """

  file: str
  """
  Read `value.file` on a `PyCompileError` instance. The annotated type is `str`.
  """

  msg: str
  """
  Read `value.msg` on a `PyCompileError` instance. The annotated type is `str`.
  """

class PycInvalidationMode:
  """
  An enumeration of possible methods the interpreter can use to determine whether a bytecode file is up to date with a source file. The `.pyc` file indicates the desired invalidation mode in its header. See
  """

  TIMESTAMP: int
  """
  Declared as `TIMESTAMP = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  CHECKED_HASH: int
  """
  Declared as `CHECKED_HASH = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

  UNCHECKED_HASH: int
  """
  Declared as `UNCHECKED_HASH = 3`. Use the symbolic name because values can differ between platforms or releases.
  """

def compile(file: AnyStr, cfile: AnyStr | None=None, dfile: AnyStr | None=None, doraise: bool=False, optimize: int=-1, invalidation_mode: PycInvalidationMode | None=None, quiet: int=0) -> AnyStr | None:
  """
  Byte-compile one Python source file to Python bytecode.
  """
  ...

def main() -> None:
  """
  Entry point for the `py_compile` command-line interface.
  """
  ...
