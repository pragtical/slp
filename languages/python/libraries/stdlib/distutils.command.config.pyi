"""
Removed in Python 3.12. Import `distutils.command.config` for config support. Its public interface includes `dump_file`.
"""

LANG_EXT: dict[str, str]
"""
Reference `distutils.command.config.LANG_EXT` by name instead of assuming a particular numeric value. Check availability with `hasattr(distutils.command.config, 'LANG_EXT')` on other platforms.
"""

class config(Command):
  """
  Query configuration options or change the supplied settings on the current object.
  """

  description: str
  """
  Read `value.description` on a `config` instance. The annotated type is `str`.
  """

  user_options: ClassVar[list[tuple[str, str | None, str]]]
  """
  Read `value.user_options` on a `config` instance. Handle `None` before using the value.
  """

  compiler: str | CCompiler
  """
  Read `value.compiler` on a `config` instance. The annotated type is `str | CCompiler`.
  """

  cc: str | None
  """
  Read `value.cc` on a `config` instance. Handle `None` before using the value.
  """

  include_dirs: Sequence[str] | None
  """
  Read `value.include_dirs` on a `config` instance. Handle `None` before using the value.
  """

  libraries: Sequence[str] | None
  """
  Read `value.libraries` on a `config` instance. Handle `None` before using the value.
  """

  library_dirs: Sequence[str] | None
  """
  Read `value.library_dirs` on a `config` instance. Handle `None` before using the value.
  """

  noisy: int
  """
  Read `value.noisy` on a `config` instance. The annotated type is `int`.
  """

  dump_source: int
  """
  Read `value.dump_source` on a `config` instance. The annotated type is `int`.
  """

  temp_files: Sequence[str]
  """
  Read `value.temp_files` on a `config` instance. The annotated type is `Sequence[str]`.
  """

  def initialize_options(self) -> None:
    """
    Set the initial values of this build command’s options before configuration files and command-line arguments are applied.
    """
    ...

  def finalize_options(self) -> None:
    """
    Validate the parsed options and fill in dependent defaults before running the build command.
    """
    ...

  def run(self) -> None:
    """
    Execute the `config` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...

  def try_cpp(self, body: str | None=None, headers: Sequence[str] | None=None, include_dirs: Sequence[str] | None=None, lang: str='c') -> bool:
    """
    Construct a source file from 'body' (a string containing lines of C/C++ code) and 'headers' (a list of header files to include) and run it through the preprocessor. Return true if the preprocessor succeeded, false if there were any errors. ('body' probably isn't of much use, but what the heck.)
    """
    ...

  def search_cpp(self, pattern: Pattern[str] | str, body: str | None=None, headers: Sequence[str] | None=None, include_dirs: Sequence[str] | None=None, lang: str='c') -> bool:
    """
    Construct a source file (just like 'try_cpp()'), run it through the preprocessor, and return true if any line of the output matches 'pattern'. 'pattern' should either be a compiled regex object or a string containing a regex. If both 'body' and 'headers' are None, preprocesses an empty file -- which can be useful to determine the symbols the preprocessor and compiler set by default.
    """
    ...

  def try_compile(self, body: str, headers: Sequence[str] | None=None, include_dirs: Sequence[str] | None=None, lang: str='c') -> bool:
    """
    Try to compile a source file built from 'body' and 'headers'. Return true on success, false otherwise.
    """
    ...

  def try_link(self, body: str, headers: Sequence[str] | None=None, include_dirs: Sequence[str] | None=None, libraries: Sequence[str] | None=None, library_dirs: Sequence[str] | None=None, lang: str='c') -> bool:
    """
    Try to compile and link a source file, built from 'body' and 'headers', to executable form. Return true on success, false otherwise.
    """
    ...

  def try_run(self, body: str, headers: Sequence[str] | None=None, include_dirs: Sequence[str] | None=None, libraries: Sequence[str] | None=None, library_dirs: Sequence[str] | None=None, lang: str='c') -> bool:
    """
    Try to compile, link to an executable, and run a program built from 'body' and 'headers'. Return true on success, false otherwise.
    """
    ...

  def check_func(self, func: str, headers: Sequence[str] | None=None, include_dirs: Sequence[str] | None=None, libraries: Sequence[str] | None=None, library_dirs: Sequence[str] | None=None, decl: bool | Literal[0, 1]=0, call: bool | Literal[0, 1]=0) -> bool:
    """
    Determine if function 'func' is available by constructing a source file that refers to 'func', and compiles and links it. If everything succeeds, returns true; otherwise returns false.
    """
    ...

  def check_lib(self, library: str, library_dirs: Sequence[str] | None=None, headers: Sequence[str] | None=None, include_dirs: Sequence[str] | None=None, other_libraries: list[str]=[]) -> bool:
    """
    Determine if 'library' is available to be linked against, without actually checking that any particular symbols are provided by it. 'headers' will be used in constructing the source file to be compiled, but the only effect of this is to check if all the header files listed are available. Any libraries listed in 'other_libraries' will be included in the link, in case 'library' has symbols that depend on other libraries.
    """
    ...

  def check_header(self, header: str, include_dirs: Sequence[str] | None=None, library_dirs: Sequence[str] | None=None, lang: str='c') -> bool:
    """
    Determine if the system header file named by 'header_file' exists and can be found by the preprocessor; return true if so, false otherwise.
    """
    ...

def dump_file(filename: StrOrBytesPath, head=None) -> None:
  """
  Dumps a file content into log.info.
  """
  ...
