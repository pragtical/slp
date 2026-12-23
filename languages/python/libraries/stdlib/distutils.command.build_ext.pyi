"""
Removed in Python 3.12. Import `distutils.command.build_ext` for build ext support. Its public interface includes `show_compilers`.
"""

extension_name_re: Incomplete
"""
Access `distutils.command.build_ext.extension_name_re` as a `Incomplete` value after importing `distutils.command.build_ext`.
"""

def show_compilers() -> None:
  """
  Display compilers for `build_ext`.
  """
  ...

class build_ext(Command):
  """
  Extends `Command` for build ext. Use `initialize_options`, `finalize_options`, `run` and `check_extensions_list` to work with an instance.
  """

  description: str
  """
  Read `value.description` on a `build_ext` instance. The annotated type is `str`.
  """

  sep_by: Incomplete
  """
  Read `value.sep_by` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  user_options: ClassVar[list[tuple[str, str | None, str]]]
  """
  Read `value.user_options` on a `build_ext` instance. Handle `None` before using the value.
  """

  boolean_options: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.command.build_ext.build_ext.boolean_options`.
  """

  help_options: ClassVar[list[tuple[str, str | None, str, Callable[[], Unused]]]]
  """
  Read `value.help_options` on a `build_ext` instance. Handle `None` before using the value.
  """

  extensions: Incomplete
  """
  Read `value.extensions` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  build_lib: Incomplete
  """
  Read `value.build_lib` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  plat_name: Incomplete
  """
  Read `value.plat_name` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  build_temp: Incomplete
  """
  Read `value.build_temp` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  inplace: int
  """
  Read `value.inplace` on a `build_ext` instance. The annotated type is `int`.
  """

  package: Incomplete
  """
  Read `value.package` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  include_dirs: Incomplete
  """
  Read `value.include_dirs` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  define: Incomplete
  """
  Read `value.define` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  undef: Incomplete
  """
  Read `value.undef` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  libraries: Incomplete
  """
  Read `value.libraries` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  library_dirs: Incomplete
  """
  Read `value.library_dirs` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  rpath: Incomplete
  """
  Read `value.rpath` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  link_objects: Incomplete
  """
  Read `value.link_objects` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  debug: Incomplete
  """
  Read `value.debug` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  force: Incomplete
  """
  Read `value.force` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  compiler: Incomplete
  """
  Read `value.compiler` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  swig: Incomplete
  """
  Read `value.swig` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  swig_cpp: Incomplete
  """
  Read `value.swig_cpp` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  swig_opts: Incomplete
  """
  Read `value.swig_opts` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  user: Incomplete
  """
  Read `value.user` on a `build_ext` instance. The annotated type is `Incomplete`.
  """

  parallel: Incomplete
  """
  Read `value.parallel` on a `build_ext` instance. The annotated type is `Incomplete`.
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
    Execute the `build_ext` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...

  def check_extensions_list(self, extensions) -> None:
    """
    Ensure that the list of extensions (presumably provided as a command option 'extensions') is valid, i.e. it is a list of Extension objects. We also support the old-style list of 2-tuples, where the tuples are (ext_name, build_info), which are converted to Extension instances here.
    """
    ...

  def get_source_files(self) -> Any:
    """
    Read source files from `build_ext`.
    """
    ...

  def get_outputs(self) -> Any:
    """
    Read outputs from `build_ext`.
    """
    ...

  def build_extensions(self) -> None:
    """
    Build extensions for `build_ext`.
    """
    ...

  def build_extension(self, ext) -> None:
    """
    Build extension for `build_ext`.
    """
    ...

  def swig_sources(self, sources, extension) -> Any:
    """
    Walk the list of source files in 'sources', looking for SWIG interface (.i) files. Run SWIG on all that are found, and return a modified 'sources' list with SWIG source files replaced by the generated C (or C++) files.
    """
    ...

  def find_swig(self) -> Any:
    """
    Return the name of the SWIG executable. On Unix, this is just "swig" -- it should be in the PATH. Tries a bit harder on Windows.
    """
    ...

  def get_ext_fullpath(self, ext_name: str) -> str:
    """
    Returns the path of the filename for a given extension.
    """
    ...

  def get_ext_fullname(self, ext_name: str) -> str:
    """
    Returns the fullname of a given extension name.
    """
    ...

  def get_ext_filename(self, ext_name: str) -> str:
    """
    Convert the name of an extension (eg. "foo.bar") into the name of the file from which it will be loaded (eg. "foo/bar.so", or "foo\\bar.pyd").
    """
    ...

  def get_export_symbols(self, ext) -> Any:
    """
    Return the list of symbols that a shared extension has to export. This either uses 'ext.export_symbols' or, if it's not provided, "PyInit_" + module_name. Only relevant on Windows, where the .pyd file (DLL) must export the module "PyInit_" function.
    """
    ...

  def get_libraries(self, ext) -> Any:
    """
    Return the list of libraries to link against when building a shared extension. On most platforms, this is just 'ext.libraries'; on Windows, we add the Python library (eg. python20.dll).
    """
    ...
