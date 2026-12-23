"""
Removed in Python 3.12. Import `distutils.command.build_py` for build py support. Its public interface includes `build_py_2to3`.
"""

class build_py(Command):
  """
  Extends `Command` for build py. Use `initialize_options`, `finalize_options`, `run` and `get_data_files` to work with an instance.
  """

  description: str
  """
  Read `value.description` on a `build_py` instance. The annotated type is `str`.
  """

  user_options: ClassVar[list[tuple[str, str | None, str]]]
  """
  Read `value.user_options` on a `build_py` instance. Handle `None` before using the value.
  """

  boolean_options: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.command.build_py.build_py.boolean_options`.
  """

  negative_opt: ClassVar[dict[str, str]]
  """
  Class attribute. Access it on the class with `distutils.command.build_py.build_py.negative_opt`.
  """

  build_lib: Incomplete
  """
  Read `value.build_lib` on a `build_py` instance. The annotated type is `Incomplete`.
  """

  py_modules: Incomplete
  """
  Read `value.py_modules` on a `build_py` instance. The annotated type is `Incomplete`.
  """

  package: Incomplete
  """
  Read `value.package` on a `build_py` instance. The annotated type is `Incomplete`.
  """

  package_data: Incomplete
  """
  Read `value.package_data` on a `build_py` instance. The annotated type is `Incomplete`.
  """

  package_dir: Incomplete
  """
  Read `value.package_dir` on a `build_py` instance. The annotated type is `Incomplete`.
  """

  compile: int
  """
  Read `value.compile` on a `build_py` instance. The annotated type is `int`.
  """

  optimize: int
  """
  Read `value.optimize` on a `build_py` instance. The annotated type is `int`.
  """

  force: Incomplete
  """
  Read `value.force` on a `build_py` instance. The annotated type is `Incomplete`.
  """

  def initialize_options(self) -> None:
    """
    Set the initial values of this build command’s options before configuration files and command-line arguments are applied.
    """
    ...

  packages: Incomplete
  """
  Read `value.packages` on a `build_py` instance. The annotated type is `Incomplete`.
  """

  data_files: Incomplete
  """
  Read `value.data_files` on a `build_py` instance. The annotated type is `Incomplete`.
  """

  def finalize_options(self) -> None:
    """
    Validate the parsed options and fill in dependent defaults before running the build command.
    """
    ...

  def run(self) -> None:
    """
    Execute the `build_py` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...

  def get_data_files(self) -> Any:
    """
    Generate list of '(package,src_dir,build_dir,filenames)' tuples
    """
    ...

  def find_data_files(self, package, src_dir) -> Any:
    """
    Return filenames for package's data files in 'src_dir'
    """
    ...

  def build_package_data(self) -> None:
    """
    Copy data files into build directory
    """
    ...

  def get_package_dir(self, package) -> Any:
    """
    Return the directory, relative to the top of the source distribution, where package 'package' should be found (at least according to the 'package_dir' option, if any).
    """
    ...

  def check_package(self, package, package_dir) -> Any:
    """
    Validate package for `build_py`.
    """
    ...

  def check_module(self, module, module_file) -> Any:
    """
    Validate module for `build_py`.
    """
    ...

  def find_package_modules(self, package, package_dir) -> Any:
    """
    Locate package modules for `build_py`.
    """
    ...

  def find_modules(self) -> Any:
    """
    Finds individually-specified Python modules, ie. those listed by module name in 'self.py_modules'. Returns a list of tuples (package, module_base, filename): 'package' is a tuple of the path through package-space to the module; 'module_base' is the bare (no packages, no dots) module name, and 'filename' is the path to the ".py" file (relative to the distribution root) that implements the module.
    """
    ...

  def find_all_modules(self) -> Any:
    """
    Compute the list of all modules that will be built, whether they are specified one-module-at-a-time ('self.py_modules') or by whole packages ('self.packages'). Return a list of tuples (package, module, module_file), just like 'find_modules()' and 'find_package_modules()' do.
    """
    ...

  def get_source_files(self) -> Any:
    """
    Read source files from `build_py`.
    """
    ...

  def get_module_outfile(self, build_dir, package, module) -> Any:
    """
    Read module outfile from `build_py`.
    """
    ...

  def get_outputs(self, include_bytecode: bool | Literal[0, 1]=1) -> list[str]:
    """
    Read outputs from `build_py`.
    """
    ...

  def build_module(self, module, module_file, package) -> Any:
    """
    Build module for `build_py`.
    """
    ...

  def build_modules(self) -> None:
    """
    Build modules for `build_py`.
    """
    ...

  def build_packages(self) -> None:
    """
    Build packages for `build_py`.
    """
    ...

  def byte_compile(self, files) -> None:
    """
    Byte compile using `build_py`. Supply `files` to select the input.
    """
    ...

class build_py_2to3(build_py, Mixin2to3):
  """
  Extends `build_py, Mixin2to3` for build py 2to3. Use `run` and `build_module` to work with an instance.
  """

  updated_files: Incomplete
  """
  Read `value.updated_files` on a `build_py_2to3` instance. The annotated type is `Incomplete`.
  """

  def run(self) -> None:
    """
    Execute the `build_py` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...

  def build_module(self, module, module_file, package) -> Any:
    """
    Build module for `build_py_2to3`.
    """
    ...

class Mixin2to3:
  """
  Use `distutils.command.build_py.Mixin2to3` in annotations or in `isinstance(value, distutils.command.build_py.Mixin2to3)` for runtime classes.
  """

  fixer_names: Iterable[str] | None
  """
  Read `value.fixer_names` on a `Mixin2to3` instance. Handle `None` before using the value.
  """

  options: Mapping[str, Any] | None
  """
  Read `value.options` on a `Mixin2to3` instance. Handle `None` before using the value.
  """

  explicit: Container[str] | None
  """
  Read `value.explicit` on a `Mixin2to3` instance. Handle `None` before using the value.
  """

  def run_2to3(self, files: Iterable[str]) -> None:
    """
    Call `obj.run_2to3(files)` on a `Mixin2to3` instance. The operation returns no value.
    """
    ...
