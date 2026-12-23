"""
Removed in Python 3.12. Import `distutils.ccompiler` for ccompiler support. Its public interface includes `gen_lib_options`, `gen_preprocess_options`, `get_default_compiler` and `new_compiler`.
"""

def gen_lib_options(compiler: CCompiler, library_dirs: list[str], runtime_library_dirs: list[str], libraries: list[str]) -> list[str]:
  """
  Generate linker options for searching library directories and linking with specific libraries. 'libraries' and 'library_dirs' are, respectively, lists of library names (not filenames!) and search directories. Returns a list of command-line options suitable for use with some compiler (depending on the two format strings passed in).
  """
  ...

def gen_preprocess_options(macros: list[_Macro], include_dirs: list[str]) -> list[str]:
  """
  Generate C pre-processor options (-D, -U, -I) as used by at least two types of compilers: the typical Unix compiler and Visual C++. 'macros' is the usual thing, a list of 1- or 2-tuples, where (name,) means undefine (-U) macro 'name', and (name,value) means define (-D) macro 'name' to 'value'. 'include_dirs' is just a list of directory names to be added to the header file search path (-I).
  """
  ...

def get_default_compiler(osname: str | None=None, platform: str | None=None) -> str:
  """
  Determine the default compiler to use for the given platform.
  """
  ...

def new_compiler(plat: str | None=None, compiler: str | None=None, verbose: bool | Literal[0, 1]=0, dry_run: bool | Literal[0, 1]=0, force: bool | Literal[0, 1]=0) -> CCompiler:
  """
  Generate an instance of some CCompiler subclass for the supplied platform/compiler combination. 'plat' defaults to 'os.name' (eg. 'posix', 'nt'), and 'compiler' defaults to the default compiler for that platform. Currently only 'posix' and 'nt' are supported, and the default compilers are "traditional Unix interface" (UnixCCompiler class) and Visual C++ (MSVCCompiler class).
  """
  ...

def show_compilers() -> None:
  """
  Print list of available compilers (used by the "--help-compiler" options to "build", "build_ext", "build_clib").
  """
  ...

class CCompiler:
  """
  Abstract base class to define the interface that must be implemented by real compiler classes. Also has some utility methods used by several compiler classes.
  """

  dry_run: bool
  """
  Read `value.dry_run` on a `CCompiler` instance. The annotated type is `bool`.
  """

  force: bool
  """
  Read `value.force` on a `CCompiler` instance. The annotated type is `bool`.
  """

  verbose: bool
  """
  Read `value.verbose` on a `CCompiler` instance. The annotated type is `bool`.
  """

  output_dir: str | None
  """
  Read `value.output_dir` on a `CCompiler` instance. Handle `None` before using the value.
  """

  macros: list[_Macro]
  """
  Read `value.macros` on a `CCompiler` instance. The annotated type is `list[_Macro]`.
  """

  include_dirs: list[str]
  """
  Read `value.include_dirs` on a `CCompiler` instance. The annotated type is `list[str]`.
  """

  libraries: list[str]
  """
  Read `value.libraries` on a `CCompiler` instance. The annotated type is `list[str]`.
  """

  library_dirs: list[str]
  """
  Read `value.library_dirs` on a `CCompiler` instance. The annotated type is `list[str]`.
  """

  runtime_library_dirs: list[str]
  """
  Read `value.runtime_library_dirs` on a `CCompiler` instance. The annotated type is `list[str]`.
  """

  objects: list[str]
  """
  Read `value.objects` on a `CCompiler` instance. The annotated type is `list[str]`.
  """

  def add_include_dir(self, dir: str) -> None:
    """
    Add 'dir' to the list of directories that will be searched for header files. The compiler is instructed to search directories in the order in which they are supplied by successive calls to 'add_include_dir()'.
    """
    ...

  def set_include_dirs(self, dirs: list[str]) -> None:
    """
    Set the list of directories that will be searched to 'dirs' (a list of strings). Overrides any preceding calls to 'add_include_dir()'; subsequence calls to 'add_include_dir()' add to the list passed to 'set_include_dirs()'. This does not affect any list of standard include directories that the compiler may search by default.
    """
    ...

  def add_library(self, libname: str) -> None:
    """
    Add 'libname' to the list of libraries that will be included in all links driven by this compiler object. Note that 'libname' should *not* be the name of a file containing a library, but the name of the library itself: the actual filename will be inferred by the linker, the compiler, or the compiler class (depending on the platform).
    """
    ...

  def set_libraries(self, libnames: list[str]) -> None:
    """
    Set the list of libraries to be included in all links driven by this compiler object to 'libnames' (a list of strings). This does not affect any standard system libraries that the linker may include by default.
    """
    ...

  def add_library_dir(self, dir: str) -> None:
    """
    Add 'dir' to the list of directories that will be searched for libraries specified to 'add_library()' and 'set_libraries()'. The linker will be instructed to search for libraries in the order they are supplied to 'add_library_dir()' and/or 'set_library_dirs()'.
    """
    ...

  def set_library_dirs(self, dirs: list[str]) -> None:
    """
    Set the list of library search directories to 'dirs' (a list of strings). This does not affect any standard library search path that the linker may search by default.
    """
    ...

  def add_runtime_library_dir(self, dir: str) -> None:
    """
    Add 'dir' to the list of directories that will be searched for shared libraries at runtime.
    """
    ...

  def set_runtime_library_dirs(self, dirs: list[str]) -> None:
    """
    Set the list of directories to search for shared libraries at runtime to 'dirs' (a list of strings). This does not affect any standard search path that the runtime linker may search by default.
    """
    ...

  def define_macro(self, name: str, value: str | None=None) -> None:
    """
    Define a preprocessor macro for all compilations driven by this compiler object. The optional parameter 'value' should be a string; if it is not supplied, then the macro will be defined without an explicit value and the exact outcome depends on the compiler used (XXX true? does ANSI say anything about this?)
    """
    ...

  def undefine_macro(self, name: str) -> None:
    """
    Undefine a preprocessor macro for all compilations driven by this compiler object. If the same macro is defined by 'define_macro()' and undefined by 'undefine_macro()' the last call takes precedence (including multiple redefinitions or undefinitions). If the macro is redefined/undefined on a per-compilation basis (ie. in the call to 'compile()'), then that takes precedence.
    """
    ...

  def add_link_object(self, object: str) -> None:
    """
    Add 'object' to the list of object files (or analogues, such as explicitly named library files or the output of "resource compilers") to be included in every link driven by this compiler object.
    """
    ...

  def set_link_objects(self, objects: list[str]) -> None:
    """
    Set the list of object files (or analogues) to be included in every link to 'objects'. This does not affect any standard object files that the linker may include by default (such as system libraries).
    """
    ...

  def detect_language(self, sources: str | list[str]) -> str | None:
    """
    Detect the language of a given file, or list of files. Uses language_map, and language_order to do the job.
    """
    ...

  def find_library_file(self, dirs: list[str], lib: str, debug: bool | Literal[0, 1]=0) -> str | None:
    """
    Search the specified list of directories for a static or shared library file 'lib' and return the full path to that file. If 'debug' true, look for a debugging version (if that makes sense on the current platform). Return None if 'lib' wasn't found in any of the specified directories.
    """
    ...

  def has_function(self, funcname: str, includes: list[str] | None=None, include_dirs: list[str] | None=None, libraries: list[str] | None=None, library_dirs: list[str] | None=None) -> bool:
    """
    Return a boolean indicating whether funcname is supported on the current platform. The optional arguments can be used to augment the compilation environment.
    """
    ...

  def library_dir_option(self, dir: str) -> str:
    """
    Return the compiler option to add 'dir' to the list of directories searched for libraries.
    """
    ...

  def library_option(self, lib: str) -> str:
    """
    Return the compiler option to add 'lib' to the list of libraries linked into the shared library or executable.
    """
    ...

  def runtime_library_dir_option(self, dir: str) -> str:
    """
    Return the compiler option to add 'dir' to the list of directories searched for runtime libraries.
    """
    ...

  def set_executables(self, **args: str) -> None:
    """
    Define the executables (and options for them) that will be run to perform the various stages of compilation. The exact set of executables that may be specified here depends on the compiler class (via the 'executables' class attribute), but most will have: compiler the C/C++ compiler linker_so linker used to create shared objects and libraries linker_exe linker used to create binary executables archiver static library creator
    """
    ...

  def compile(self, sources: Sequence[StrPath], output_dir: str | None=None, macros: list[_Macro] | None=None, include_dirs: list[str] | None=None, debug: bool | Literal[0, 1]=0, extra_preargs: list[str] | None=None, extra_postargs: list[str] | None=None, depends: list[str] | None=None) -> list[str]:
    """
    Compile one or more source files.
    """
    ...

  def create_static_lib(self, objects: list[str], output_libname: str, output_dir: str | None=None, debug: bool | Literal[0, 1]=0, target_lang: str | None=None) -> None:
    """
    Link a bunch of stuff together to create a static library file. The "bunch of stuff" consists of the list of object files supplied as 'objects', the extra object files supplied to 'add_link_object()' and/or 'set_link_objects()', the libraries supplied to 'add_library()' and/or 'set_libraries()', and the libraries supplied as 'libraries' (if any).
    """
    ...

  def link(self, target_desc: str, objects: list[str], output_filename: str, output_dir: str | None=None, libraries: list[str] | None=None, library_dirs: list[str] | None=None, runtime_library_dirs: list[str] | None=None, export_symbols: list[str] | None=None, debug: bool | Literal[0, 1]=0, extra_preargs: list[str] | None=None, extra_postargs: list[str] | None=None, build_temp: str | None=None, target_lang: str | None=None) -> None:
    """
    Link a bunch of stuff together to create an executable or shared library file.
    """
    ...

  def link_executable(self, objects: list[str], output_progname: str, output_dir: str | None=None, libraries: list[str] | None=None, library_dirs: list[str] | None=None, runtime_library_dirs: list[str] | None=None, debug: bool | Literal[0, 1]=0, extra_preargs: list[str] | None=None, extra_postargs: list[str] | None=None, target_lang: str | None=None) -> None:
    """
    Link compiled object files with the supplied libraries to produce the selected target for the active compiler.
    """
    ...

  def link_shared_lib(self, objects: list[str], output_libname: str, output_dir: str | None=None, libraries: list[str] | None=None, library_dirs: list[str] | None=None, runtime_library_dirs: list[str] | None=None, export_symbols: list[str] | None=None, debug: bool | Literal[0, 1]=0, extra_preargs: list[str] | None=None, extra_postargs: list[str] | None=None, build_temp: str | None=None, target_lang: str | None=None) -> None:
    """
    Link compiled object files with the supplied libraries to produce the selected target for the active compiler.
    """
    ...

  def link_shared_object(self, objects: list[str], output_filename: str, output_dir: str | None=None, libraries: list[str] | None=None, library_dirs: list[str] | None=None, runtime_library_dirs: list[str] | None=None, export_symbols: list[str] | None=None, debug: bool | Literal[0, 1]=0, extra_preargs: list[str] | None=None, extra_postargs: list[str] | None=None, build_temp: str | None=None, target_lang: str | None=None) -> None:
    """
    Link compiled object files with the supplied libraries to produce the selected target for the active compiler.
    """
    ...

  def preprocess(self, source: str, output_file: str | None=None, macros: list[_Macro] | None=None, include_dirs: list[str] | None=None, extra_preargs: list[str] | None=None, extra_postargs: list[str] | None=None) -> None:
    """
    Preprocess a single C/C++ source file, named in 'source'. Output will be written to file named 'output_file', or stdout if 'output_file' not supplied. 'macros' is a list of macro definitions as for 'compile()', which will augment the macros set with 'define_macro()' and 'undefine_macro()'. 'include_dirs' is a list of directory names that will be added to the default list.
    """
    ...

  def executable_filename(self, basename: str, strip_dir: Literal[0, False]=0, output_dir: StrPath='') -> str:
    """
    Derive output filenames using the current compiler’s naming conventions, suffixes and destination directory.
    """
    ...

  def executable_filename(self, basename: StrPath, strip_dir: Literal[1, True], output_dir: StrPath='') -> str:
    """
    Derive output filenames using the current compiler’s naming conventions, suffixes and destination directory.
    """
    ...

  def library_filename(self, libname: str, lib_type: str='static', strip_dir: bool | Literal[0, 1]=0, output_dir: StrPath='') -> str:
    """
    Derive output filenames using the current compiler’s naming conventions, suffixes and destination directory.
    """
    ...

  def object_filenames(self, source_filenames: Iterable[StrPath], strip_dir: bool | Literal[0, 1]=0, output_dir: StrPath | None='') -> list[str]:
    """
    Derive output filenames using the current compiler’s naming conventions, suffixes and destination directory.
    """
    ...

  def shared_object_filename(self, basename: str, strip_dir: Literal[0, False]=0, output_dir: StrPath='') -> str:
    """
    Derive output filenames using the current compiler’s naming conventions, suffixes and destination directory.
    """
    ...

  def shared_object_filename(self, basename: StrPath, strip_dir: Literal[1, True], output_dir: StrPath='') -> str:
    """
    Derive output filenames using the current compiler’s naming conventions, suffixes and destination directory.
    """
    ...

  def execute(self, func: Callable[[Unpack[_Ts]], Unused], args: tuple[Unpack[_Ts]], msg: str | None=None, level: int=1) -> None:
    """
    Delegates to `execute(func, args, msg, self.dry_run)`.
    """
    ...

  def spawn(self, cmd: Iterable[str]) -> None:
    """
    Delegates to `spawn(cmd, dry_run=self.dry_run)`.
    """
    ...

  def mkpath(self, name: str, mode: int=511) -> None:
    """
    Delegates to `mkpath(name, mode, dry_run=self.dry_run)`.
    """
    ...

  def move_file(self, src: StrPath, dst: _StrPathT) -> _StrPathT | str:
    """
    Returns `move_file(src, dst, dry_run=self.dry_run)`.
    """
    ...

  def move_file(self, src: BytesPath, dst: _BytesPathT) -> _BytesPathT | bytes:
    """
    Returns `move_file(src, dst, dry_run=self.dry_run)`.
    """
    ...

  def announce(self, msg: str, level: int=1) -> None:
    """
    Delegates to `log.debug(msg)`.
    """
    ...

  def warn(self, msg: str) -> None:
    """
    Delegates to `sys.stderr.write('warning: %s\\n' % msg)`.
    """
    ...

  def debug_print(self, msg: str) -> None:
    """
    Debug print for `CCompiler`. For a `CCompiler` instance, call `obj.debug_print(msg)`.
    """
    ...
