"""
Removed in Python 3.12. Import `distutils.core` for core support. Its public interface includes `gen_usage` and `run_setup`.
"""

USAGE: str
"""
Reference `distutils.core.USAGE` by name instead of assuming a particular numeric value. Check availability with `hasattr(distutils.core, 'USAGE')` on other platforms.
"""

def gen_usage(script_name: StrOrBytesPath) -> str:
  """
  Build command-line usage text for the given setup script name.
  """
  ...

setup_keywords: tuple[str, ...]
"""
Access `distutils.core.setup_keywords` as a `tuple[str, ...]` value after importing `distutils.core`.
"""

extension_keywords: tuple[str, ...]
"""
Access `distutils.core.extension_keywords` as a `tuple[str, ...]` value after importing `distutils.core`.
"""

def setup(*, name: str=..., version: str=..., description: str=..., long_description: str=..., author: str=..., author_email: str=..., maintainer: str=..., maintainer_email: str=..., url: str=..., download_url: str=..., packages: list[str]=..., py_modules: list[str]=..., scripts: list[str]=..., ext_modules: list[Extension]=..., classifiers: list[str]=..., distclass: type[Distribution]=..., script_name: str=..., script_args: list[str]=..., options: Mapping[str, Incomplete]=..., license: str=..., keywords: list[str] | str=..., platforms: list[str] | str=..., cmdclass: Mapping[str, type[Command]]=..., data_files: list[tuple[str, list[str]]]=..., package_dir: Mapping[str, str]=..., obsoletes: list[str]=..., provides: list[str]=..., requires: list[str]=..., command_packages: list[str]=..., command_options: Mapping[str, Mapping[str, tuple[Incomplete, Incomplete]]]=..., package_data: Mapping[str, list[str]]=..., include_package_data: bool | Literal[0, 1]=..., libraries: list[str]=..., headers: list[str]=..., ext_package: str=..., include_dirs: list[str]=..., password: str=..., fullname: str=..., **attrs: Any) -> Distribution:
  """
  Describe a distribution and run the requested packaging commands. Removed with `distutils` in Python 3.12.
  """
  ...

def run_setup(script_name: str, script_args: list[str] | None=None, stop_after: str='run') -> Distribution:
  """
  Run a setup script in a somewhat controlled environment, and return the Distribution instance that drives things. This is useful if you need to find out the distribution meta-data (passed as keyword args from 'script' to 'setup()', or the contents of the config files or command-line.
  """
  ...

class Command:
  """
  Use `distutils.core.Command` in annotations or in `isinstance(value, distutils.core.Command)` for runtime classes.
  """

  dry_run: bool | Literal[0, 1]
  """
  Read `value.dry_run` on a `Command` instance. The annotated type is `bool | Literal[0, 1]`.
  """

  distribution: Distribution
  """
  Read `value.distribution` on a `Command` instance. The annotated type is `Distribution`.
  """

  sub_commands: ClassVar[list[tuple[str, Callable[[Any], bool] | None]]]
  """
  Read `value.sub_commands` on a `Command` instance. Handle `None` before using the value.
  """

  def initialize_options(self) -> None:
    """
    Call `obj.initialize_options()` on a `Command` instance. The operation returns no value.
    """
    ...

  def finalize_options(self) -> None:
    """
    Call `obj.finalize_options()` on a `Command` instance. The operation returns no value.
    """
    ...

  def run(self) -> None:
    """
    Call `obj.run()` on a `Command` instance. The operation returns no value.
    """
    ...

  def announce(self, msg: str, level: int=1) -> None:
    """
    Call `obj.announce(msg, level)` on a `Command` instance. The operation returns no value.
    """
    ...

  def debug_print(self, msg: str) -> None:
    """
    Call `obj.debug_print(msg)` on a `Command` instance. The operation returns no value.
    """
    ...

  def ensure_string(self, option: str, default: str | None=None) -> None:
    """
    Call `obj.ensure_string(option, default)` on a `Command` instance. The operation returns no value.
    """
    ...

  def ensure_string_list(self, option: str) -> None:
    """
    Call `obj.ensure_string_list(option)` on a `Command` instance. The operation returns no value.
    """
    ...

  def ensure_filename(self, option: str) -> None:
    """
    Call `obj.ensure_filename(option)` on a `Command` instance. The operation returns no value.
    """
    ...

  def ensure_dirname(self, option: str) -> None:
    """
    Call `obj.ensure_dirname(option)` on a `Command` instance. The operation returns no value.
    """
    ...

  def get_command_name(self) -> str:
    """
    Call `obj.get_command_name()` on a `Command` instance. The annotated result is `str`.
    """
    ...

  def set_undefined_options(self, src_cmd: str, *option_pairs: tuple[str, str]) -> None:
    """
    Call `obj.set_undefined_options(src_cmd)` on a `Command` instance. The operation returns no value.
    """
    ...

  def get_finalized_command(self, command: Literal['bdist'], create: bool | Literal[0, 1]=1) -> bdist:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `bdist`.
    """
    ...

  def get_finalized_command(self, command: Literal['bdist_dumb'], create: bool | Literal[0, 1]=1) -> bdist_dumb:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `bdist_dumb`.
    """
    ...

  def get_finalized_command(self, command: Literal['bdist_rpm'], create: bool | Literal[0, 1]=1) -> bdist_rpm:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `bdist_rpm`.
    """
    ...

  def get_finalized_command(self, command: Literal['build'], create: bool | Literal[0, 1]=1) -> build:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `build`.
    """
    ...

  def get_finalized_command(self, command: Literal['build_clib'], create: bool | Literal[0, 1]=1) -> build_clib:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `build_clib`.
    """
    ...

  def get_finalized_command(self, command: Literal['build_ext'], create: bool | Literal[0, 1]=1) -> build_ext:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `build_ext`.
    """
    ...

  def get_finalized_command(self, command: Literal['build_py'], create: bool | Literal[0, 1]=1) -> build_py:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `build_py`.
    """
    ...

  def get_finalized_command(self, command: Literal['build_scripts'], create: bool | Literal[0, 1]=1) -> build_scripts:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `build_scripts`.
    """
    ...

  def get_finalized_command(self, command: Literal['check'], create: bool | Literal[0, 1]=1) -> check:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `check`.
    """
    ...

  def get_finalized_command(self, command: Literal['clean'], create: bool | Literal[0, 1]=1) -> clean:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `clean`.
    """
    ...

  def get_finalized_command(self, command: Literal['config'], create: bool | Literal[0, 1]=1) -> config:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `config`.
    """
    ...

  def get_finalized_command(self, command: Literal['install'], create: bool | Literal[0, 1]=1) -> install:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `install`.
    """
    ...

  def get_finalized_command(self, command: Literal['install_data'], create: bool | Literal[0, 1]=1) -> install_data:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `install_data`.
    """
    ...

  def get_finalized_command(self, command: Literal['install_egg_info'], create: bool | Literal[0, 1]=1) -> install_egg_info:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `install_egg_info`.
    """
    ...

  def get_finalized_command(self, command: Literal['install_headers'], create: bool | Literal[0, 1]=1) -> install_headers:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `install_headers`.
    """
    ...

  def get_finalized_command(self, command: Literal['install_lib'], create: bool | Literal[0, 1]=1) -> install_lib:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `install_lib`.
    """
    ...

  def get_finalized_command(self, command: Literal['install_scripts'], create: bool | Literal[0, 1]=1) -> install_scripts:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `install_scripts`.
    """
    ...

  def get_finalized_command(self, command: Literal['register'], create: bool | Literal[0, 1]=1) -> register:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `register`.
    """
    ...

  def get_finalized_command(self, command: Literal['sdist'], create: bool | Literal[0, 1]=1) -> sdist:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `sdist`.
    """
    ...

  def get_finalized_command(self, command: Literal['upload'], create: bool | Literal[0, 1]=1) -> upload:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `upload`.
    """
    ...

  def get_finalized_command(self, command: str, create: bool | Literal[0, 1]=1) -> Command:
    """
    Call `obj.get_finalized_command(command, create)` on a `Command` instance. The annotated result is `Command`.
    """
    ...

  def reinitialize_command(self, command: Literal['bdist'], reinit_subcommands: bool | Literal[0, 1]=0) -> bdist:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `bdist`.
    """
    ...

  def reinitialize_command(self, command: Literal['bdist_dumb'], reinit_subcommands: bool | Literal[0, 1]=0) -> bdist_dumb:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `bdist_dumb`.
    """
    ...

  def reinitialize_command(self, command: Literal['bdist_rpm'], reinit_subcommands: bool | Literal[0, 1]=0) -> bdist_rpm:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `bdist_rpm`.
    """
    ...

  def reinitialize_command(self, command: Literal['build'], reinit_subcommands: bool | Literal[0, 1]=0) -> build:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `build`.
    """
    ...

  def reinitialize_command(self, command: Literal['build_clib'], reinit_subcommands: bool | Literal[0, 1]=0) -> build_clib:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `build_clib`.
    """
    ...

  def reinitialize_command(self, command: Literal['build_ext'], reinit_subcommands: bool | Literal[0, 1]=0) -> build_ext:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `build_ext`.
    """
    ...

  def reinitialize_command(self, command: Literal['build_py'], reinit_subcommands: bool | Literal[0, 1]=0) -> build_py:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `build_py`.
    """
    ...

  def reinitialize_command(self, command: Literal['build_scripts'], reinit_subcommands: bool | Literal[0, 1]=0) -> build_scripts:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `build_scripts`.
    """
    ...

  def reinitialize_command(self, command: Literal['check'], reinit_subcommands: bool | Literal[0, 1]=0) -> check:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `check`.
    """
    ...

  def reinitialize_command(self, command: Literal['clean'], reinit_subcommands: bool | Literal[0, 1]=0) -> clean:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `clean`.
    """
    ...

  def reinitialize_command(self, command: Literal['config'], reinit_subcommands: bool | Literal[0, 1]=0) -> config:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `config`.
    """
    ...

  def reinitialize_command(self, command: Literal['install'], reinit_subcommands: bool | Literal[0, 1]=0) -> install:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `install`.
    """
    ...

  def reinitialize_command(self, command: Literal['install_data'], reinit_subcommands: bool | Literal[0, 1]=0) -> install_data:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `install_data`.
    """
    ...

  def reinitialize_command(self, command: Literal['install_egg_info'], reinit_subcommands: bool | Literal[0, 1]=0) -> install_egg_info:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `install_egg_info`.
    """
    ...

  def reinitialize_command(self, command: Literal['install_headers'], reinit_subcommands: bool | Literal[0, 1]=0) -> install_headers:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `install_headers`.
    """
    ...

  def reinitialize_command(self, command: Literal['install_lib'], reinit_subcommands: bool | Literal[0, 1]=0) -> install_lib:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `install_lib`.
    """
    ...

  def reinitialize_command(self, command: Literal['install_scripts'], reinit_subcommands: bool | Literal[0, 1]=0) -> install_scripts:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `install_scripts`.
    """
    ...

  def reinitialize_command(self, command: Literal['register'], reinit_subcommands: bool | Literal[0, 1]=0) -> register:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `register`.
    """
    ...

  def reinitialize_command(self, command: Literal['sdist'], reinit_subcommands: bool | Literal[0, 1]=0) -> sdist:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `sdist`.
    """
    ...

  def reinitialize_command(self, command: Literal['upload'], reinit_subcommands: bool | Literal[0, 1]=0) -> upload:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `upload`.
    """
    ...

  def reinitialize_command(self, command: str, reinit_subcommands: bool | Literal[0, 1]=0) -> Command:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `Command`.
    """
    ...

  def reinitialize_command(self, command: _CommandT, reinit_subcommands: bool | Literal[0, 1]=0) -> _CommandT:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Command` instance. The annotated result is `_CommandT`.
    """
    ...

  def run_command(self, command: str) -> None:
    """
    Call `obj.run_command(command)` on a `Command` instance. The operation returns no value.
    """
    ...

  def get_sub_commands(self) -> list[str]:
    """
    Call `obj.get_sub_commands()` on a `Command` instance. The annotated result is `list[str]`.
    """
    ...

  def warn(self, msg: str) -> None:
    """
    Call `obj.warn(msg)` on a `Command` instance. The operation returns no value.
    """
    ...

  def execute(self, func: Callable[[Unpack[_Ts]], Unused], args: tuple[Unpack[_Ts]], msg: str | None=None, level: int=1) -> None:
    """
    Call `obj.execute(func, args, msg, level)` on a `Command` instance. The operation returns no value.
    """
    ...

  def mkpath(self, name: str, mode: int=511) -> None:
    """
    Call `obj.mkpath(name, mode)` on a `Command` instance. The operation returns no value.
    """
    ...

  def copy_file(self, infile: StrPath, outfile: _StrPathT, preserve_mode: bool | Literal[0, 1]=1, preserve_times: bool | Literal[0, 1]=1, link: str | None=None, level: Unused=1) -> tuple[_StrPathT | str, bool]:
    """
    Call `obj.copy_file(infile, outfile, preserve_mode, preserve_times, link, level)` on a `Command` instance. The annotated result is `tuple[_StrPathT | str, bool]`.
    """
    ...

  def copy_file(self, infile: BytesPath, outfile: _BytesPathT, preserve_mode: bool | Literal[0, 1]=1, preserve_times: bool | Literal[0, 1]=1, link: str | None=None, level: Unused=1) -> tuple[_BytesPathT | bytes, bool]:
    """
    Call `obj.copy_file(infile, outfile, preserve_mode, preserve_times, link, level)` on a `Command` instance. The annotated result is `tuple[_BytesPathT | bytes, bool]`.
    """
    ...

  def copy_tree(self, infile: StrPath, outfile: str, preserve_mode: bool | Literal[0, 1]=1, preserve_times: bool | Literal[0, 1]=1, preserve_symlinks: bool | Literal[0, 1]=0, level: Unused=1) -> list[str]:
    """
    Call `obj.copy_tree(infile, outfile, preserve_mode, preserve_times, preserve_symlinks, level)` on a `Command` instance. The annotated result is `list[str]`.
    """
    ...

  def move_file(self, src: StrPath, dst: _StrPathT, level: Unused=1) -> _StrPathT | str:
    """
    Call `obj.move_file(src, dst, level)` on a `Command` instance. The annotated result is `_StrPathT | str`.
    """
    ...

  def move_file(self, src: BytesPath, dst: _BytesPathT, level: Unused=1) -> _BytesPathT | bytes:
    """
    Call `obj.move_file(src, dst, level)` on a `Command` instance. The annotated result is `_BytesPathT | bytes`.
    """
    ...

  def spawn(self, cmd: Iterable[str], search_path: bool | Literal[0, 1]=1, level: Unused=1) -> None:
    """
    Call `obj.spawn(cmd, search_path, level)` on a `Command` instance. The operation returns no value.
    """
    ...

  def make_archive(self, base_name: str, format: str, root_dir: StrOrBytesPath | None=None, base_dir: str | None=None, owner: str | None=None, group: str | None=None) -> str:
    """
    Call `obj.make_archive(base_name, format, root_dir, base_dir, owner, group)` on a `Command` instance. The annotated result is `str`.
    """
    ...

  def make_archive(self, base_name: StrPath, format: str, root_dir: StrOrBytesPath, base_dir: str | None=None, owner: str | None=None, group: str | None=None) -> str:
    """
    Call `obj.make_archive(base_name, format, root_dir, base_dir, owner, group)` on a `Command` instance. The annotated result is `str`.
    """
    ...

  def make_file(self, infiles: str | list[str] | tuple[str, ...], outfile: StrOrBytesPath, func: Callable[[Unpack[_Ts]], Unused], args: tuple[Unpack[_Ts]], exec_msg: str | None=None, skip_msg: str | None=None, level: Unused=1) -> None:
    """
    Call `obj.make_file(infiles, outfile, func, args, exec_msg, skip_msg, level)` on a `Command` instance. The operation returns no value.
    """
    ...

  def ensure_finalized(self) -> None:
    """
    Call `obj.ensure_finalized()` on a `Command` instance. The operation returns no value.
    """
    ...

  def dump_options(self, header=None, indent: str='') -> None:
    """
    Call `obj.dump_options(indent)` on a `Command` instance. The operation returns no value.
    """
    ...

class Distribution:
  """
  Use `distutils.core.Distribution` in annotations or in `isinstance(value, distutils.core.Distribution)` for runtime classes.
  """

  cmdclass: dict[str, type[Command]]
  """
  Read `value.cmdclass` on a `Distribution` instance. The annotated type is `dict[str, type[Command]]`.
  """

  metadata: DistributionMetadata
  """
  Read `value.metadata` on a `Distribution` instance. The annotated type is `DistributionMetadata`.
  """

  def get_option_dict(self, command: str) -> dict[str, tuple[str, str]]:
    """
    Call `obj.get_option_dict(command)` on a `Distribution` instance. The annotated result is `dict[str, tuple[str, str]]`.
    """
    ...

  def parse_config_files(self, filenames: Iterable[str] | None=None) -> None:
    """
    Call `obj.parse_config_files(filenames)` on a `Distribution` instance. The operation returns no value.
    """
    ...

  global_options: ClassVar[_OptionsList]
  """
  Class attribute. Access it on the class with `distutils.core.Distribution.global_options`.
  """

  common_usage: ClassVar[str]
  """
  Class attribute. Access it on the class with `distutils.core.Distribution.common_usage`.
  """

  display_options: ClassVar[_OptionsList]
  """
  Class attribute. Access it on the class with `distutils.core.Distribution.display_options`.
  """

  display_option_names: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.core.Distribution.display_option_names`.
  """

  negative_opt: ClassVar[dict[str, str]]
  """
  Class attribute. Access it on the class with `distutils.core.Distribution.negative_opt`.
  """

  verbose: bool | Literal[0, 1]
  """
  Read `value.verbose` on a `Distribution` instance. The annotated type is `bool | Literal[0, 1]`.
  """

  dry_run: bool | Literal[0, 1]
  """
  Read `value.dry_run` on a `Distribution` instance. The annotated type is `bool | Literal[0, 1]`.
  """

  help: bool | Literal[0, 1]
  """
  Read `value.help` on a `Distribution` instance. The annotated type is `bool | Literal[0, 1]`.
  """

  command_packages: list[str] | None
  """
  Read `value.command_packages` on a `Distribution` instance. Handle `None` before using the value.
  """

  script_name: str | None
  """
  Read `value.script_name` on a `Distribution` instance. Handle `None` before using the value.
  """

  script_args: list[str] | None
  """
  Read `value.script_args` on a `Distribution` instance. Handle `None` before using the value.
  """

  command_options: dict[str, dict[str, tuple[str, str]]]
  """
  Read `value.command_options` on a `Distribution` instance. The annotated type is `dict[str, dict[str, tuple[str, str]]]`.
  """

  dist_files: list[tuple[str, str, str]]
  """
  Read `value.dist_files` on a `Distribution` instance. The annotated type is `list[tuple[str, str, str]]`.
  """

  packages: Incomplete
  """
  Read `value.packages` on a `Distribution` instance. The annotated type is `Incomplete`.
  """

  package_data: dict[str, list[str]]
  """
  Read `value.package_data` on a `Distribution` instance. The annotated type is `dict[str, list[str]]`.
  """

  package_dir: Incomplete
  """
  Read `value.package_dir` on a `Distribution` instance. The annotated type is `Incomplete`.
  """

  py_modules: Incomplete
  """
  Read `value.py_modules` on a `Distribution` instance. The annotated type is `Incomplete`.
  """

  libraries: Incomplete
  """
  Read `value.libraries` on a `Distribution` instance. The annotated type is `Incomplete`.
  """

  headers: Incomplete
  """
  Read `value.headers` on a `Distribution` instance. The annotated type is `Incomplete`.
  """

  ext_modules: Incomplete
  """
  Read `value.ext_modules` on a `Distribution` instance. The annotated type is `Incomplete`.
  """

  ext_package: Incomplete
  """
  Read `value.ext_package` on a `Distribution` instance. The annotated type is `Incomplete`.
  """

  include_dirs: Incomplete
  """
  Read `value.include_dirs` on a `Distribution` instance. The annotated type is `Incomplete`.
  """

  extra_path: Incomplete
  """
  Read `value.extra_path` on a `Distribution` instance. The annotated type is `Incomplete`.
  """

  scripts: Incomplete
  """
  Read `value.scripts` on a `Distribution` instance. The annotated type is `Incomplete`.
  """

  data_files: Incomplete
  """
  Read `value.data_files` on a `Distribution` instance. The annotated type is `Incomplete`.
  """

  password: str
  """
  Read `value.password` on a `Distribution` instance. The annotated type is `str`.
  """

  command_obj: Incomplete
  """
  Read `value.command_obj` on a `Distribution` instance. The annotated type is `Incomplete`.
  """

  have_run: Incomplete
  """
  Read `value.have_run` on a `Distribution` instance. The annotated type is `Incomplete`.
  """

  want_user_cfg: bool
  """
  Read `value.want_user_cfg` on a `Distribution` instance. The annotated type is `bool`.
  """

  def dump_option_dicts(self, header=None, commands=None, indent: str='') -> None:
    """
    Call `obj.dump_option_dicts(indent)` on a `Distribution` instance. The operation returns no value.
    """
    ...

  def find_config_files(self) -> Any:
    """
    Call `obj.find_config_files()` on a `Distribution` instance. The annotated result is `Any`.
    """
    ...

  commands: Incomplete
  """
  Read `value.commands` on a `Distribution` instance. The annotated type is `Incomplete`.
  """

  def parse_command_line(self) -> Any:
    """
    Call `obj.parse_command_line()` on a `Distribution` instance. The annotated result is `Any`.
    """
    ...

  def finalize_options(self) -> None:
    """
    Call `obj.finalize_options()` on a `Distribution` instance. The operation returns no value.
    """
    ...

  def handle_display_options(self, option_order) -> Any:
    """
    Call `obj.handle_display_options()` on a `Distribution` instance. The annotated result is `Any`.
    """
    ...

  def print_command_list(self, commands, header, max_length) -> None:
    """
    Call `obj.print_command_list()` on a `Distribution` instance. The operation returns no value.
    """
    ...

  def print_commands(self) -> None:
    """
    Call `obj.print_commands()` on a `Distribution` instance. The operation returns no value.
    """
    ...

  def get_command_list(self) -> Any:
    """
    Call `obj.get_command_list()` on a `Distribution` instance. The annotated result is `Any`.
    """
    ...

  def get_command_packages(self) -> Any:
    """
    Call `obj.get_command_packages()` on a `Distribution` instance. The annotated result is `Any`.
    """
    ...

  def get_command_obj(self, command: Literal['bdist'], create: Literal[1, True]=1) -> bdist:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `bdist`.
    """
    ...

  def get_command_obj(self, command: Literal['bdist_dumb'], create: Literal[1, True]=1) -> bdist_dumb:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `bdist_dumb`.
    """
    ...

  def get_command_obj(self, command: Literal['bdist_rpm'], create: Literal[1, True]=1) -> bdist_rpm:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `bdist_rpm`.
    """
    ...

  def get_command_obj(self, command: Literal['build'], create: Literal[1, True]=1) -> build:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `build`.
    """
    ...

  def get_command_obj(self, command: Literal['build_clib'], create: Literal[1, True]=1) -> build_clib:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `build_clib`.
    """
    ...

  def get_command_obj(self, command: Literal['build_ext'], create: Literal[1, True]=1) -> build_ext:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `build_ext`.
    """
    ...

  def get_command_obj(self, command: Literal['build_py'], create: Literal[1, True]=1) -> build_py:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `build_py`.
    """
    ...

  def get_command_obj(self, command: Literal['build_scripts'], create: Literal[1, True]=1) -> build_scripts:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `build_scripts`.
    """
    ...

  def get_command_obj(self, command: Literal['check'], create: Literal[1, True]=1) -> check:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `check`.
    """
    ...

  def get_command_obj(self, command: Literal['clean'], create: Literal[1, True]=1) -> clean:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `clean`.
    """
    ...

  def get_command_obj(self, command: Literal['config'], create: Literal[1, True]=1) -> config:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `config`.
    """
    ...

  def get_command_obj(self, command: Literal['install'], create: Literal[1, True]=1) -> install:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `install`.
    """
    ...

  def get_command_obj(self, command: Literal['install_data'], create: Literal[1, True]=1) -> install_data:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `install_data`.
    """
    ...

  def get_command_obj(self, command: Literal['install_egg_info'], create: Literal[1, True]=1) -> install_egg_info:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `install_egg_info`.
    """
    ...

  def get_command_obj(self, command: Literal['install_headers'], create: Literal[1, True]=1) -> install_headers:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `install_headers`.
    """
    ...

  def get_command_obj(self, command: Literal['install_lib'], create: Literal[1, True]=1) -> install_lib:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `install_lib`.
    """
    ...

  def get_command_obj(self, command: Literal['install_scripts'], create: Literal[1, True]=1) -> install_scripts:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `install_scripts`.
    """
    ...

  def get_command_obj(self, command: Literal['register'], create: Literal[1, True]=1) -> register:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `register`.
    """
    ...

  def get_command_obj(self, command: Literal['sdist'], create: Literal[1, True]=1) -> sdist:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `sdist`.
    """
    ...

  def get_command_obj(self, command: Literal['upload'], create: Literal[1, True]=1) -> upload:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `upload`.
    """
    ...

  def get_command_obj(self, command: str, create: Literal[1, True]=1) -> Command:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. The annotated result is `Command`.
    """
    ...

  def get_command_obj(self, command: str, create: Literal[0, False]) -> Command | None:
    """
    Call `obj.get_command_obj(command, create)` on a `Distribution` instance. Check for `None` before using the result.
    """
    ...

  def get_command_class(self, command: Literal['bdist']) -> type[bdist]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[bdist]`.
    """
    ...

  def get_command_class(self, command: Literal['bdist_dumb']) -> type[bdist_dumb]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[bdist_dumb]`.
    """
    ...

  def get_command_class(self, command: Literal['bdist_rpm']) -> type[bdist_rpm]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[bdist_rpm]`.
    """
    ...

  def get_command_class(self, command: Literal['build']) -> type[build]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[build]`.
    """
    ...

  def get_command_class(self, command: Literal['build_clib']) -> type[build_clib]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[build_clib]`.
    """
    ...

  def get_command_class(self, command: Literal['build_ext']) -> type[build_ext]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[build_ext]`.
    """
    ...

  def get_command_class(self, command: Literal['build_py']) -> type[build_py]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[build_py]`.
    """
    ...

  def get_command_class(self, command: Literal['build_scripts']) -> type[build_scripts]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[build_scripts]`.
    """
    ...

  def get_command_class(self, command: Literal['check']) -> type[check]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[check]`.
    """
    ...

  def get_command_class(self, command: Literal['clean']) -> type[clean]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[clean]`.
    """
    ...

  def get_command_class(self, command: Literal['config']) -> type[config]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[config]`.
    """
    ...

  def get_command_class(self, command: Literal['install']) -> type[install]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[install]`.
    """
    ...

  def get_command_class(self, command: Literal['install_data']) -> type[install_data]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[install_data]`.
    """
    ...

  def get_command_class(self, command: Literal['install_egg_info']) -> type[install_egg_info]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[install_egg_info]`.
    """
    ...

  def get_command_class(self, command: Literal['install_headers']) -> type[install_headers]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[install_headers]`.
    """
    ...

  def get_command_class(self, command: Literal['install_lib']) -> type[install_lib]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[install_lib]`.
    """
    ...

  def get_command_class(self, command: Literal['install_scripts']) -> type[install_scripts]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[install_scripts]`.
    """
    ...

  def get_command_class(self, command: Literal['register']) -> type[register]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[register]`.
    """
    ...

  def get_command_class(self, command: Literal['sdist']) -> type[sdist]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[sdist]`.
    """
    ...

  def get_command_class(self, command: Literal['upload']) -> type[upload]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[upload]`.
    """
    ...

  def get_command_class(self, command: str) -> type[Command]:
    """
    Call `obj.get_command_class(command)` on a `Distribution` instance. The annotated result is `type[Command]`.
    """
    ...

  def reinitialize_command(self, command: Literal['bdist'], reinit_subcommands: bool=False) -> bdist:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `bdist`.
    """
    ...

  def reinitialize_command(self, command: Literal['bdist_dumb'], reinit_subcommands: bool=False) -> bdist_dumb:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `bdist_dumb`.
    """
    ...

  def reinitialize_command(self, command: Literal['bdist_rpm'], reinit_subcommands: bool=False) -> bdist_rpm:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `bdist_rpm`.
    """
    ...

  def reinitialize_command(self, command: Literal['build'], reinit_subcommands: bool=False) -> build:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `build`.
    """
    ...

  def reinitialize_command(self, command: Literal['build_clib'], reinit_subcommands: bool=False) -> build_clib:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `build_clib`.
    """
    ...

  def reinitialize_command(self, command: Literal['build_ext'], reinit_subcommands: bool=False) -> build_ext:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `build_ext`.
    """
    ...

  def reinitialize_command(self, command: Literal['build_py'], reinit_subcommands: bool=False) -> build_py:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `build_py`.
    """
    ...

  def reinitialize_command(self, command: Literal['build_scripts'], reinit_subcommands: bool=False) -> build_scripts:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `build_scripts`.
    """
    ...

  def reinitialize_command(self, command: Literal['check'], reinit_subcommands: bool=False) -> check:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `check`.
    """
    ...

  def reinitialize_command(self, command: Literal['clean'], reinit_subcommands: bool=False) -> clean:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `clean`.
    """
    ...

  def reinitialize_command(self, command: Literal['config'], reinit_subcommands: bool=False) -> config:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `config`.
    """
    ...

  def reinitialize_command(self, command: Literal['install'], reinit_subcommands: bool=False) -> install:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `install`.
    """
    ...

  def reinitialize_command(self, command: Literal['install_data'], reinit_subcommands: bool=False) -> install_data:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `install_data`.
    """
    ...

  def reinitialize_command(self, command: Literal['install_egg_info'], reinit_subcommands: bool=False) -> install_egg_info:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `install_egg_info`.
    """
    ...

  def reinitialize_command(self, command: Literal['install_headers'], reinit_subcommands: bool=False) -> install_headers:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `install_headers`.
    """
    ...

  def reinitialize_command(self, command: Literal['install_lib'], reinit_subcommands: bool=False) -> install_lib:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `install_lib`.
    """
    ...

  def reinitialize_command(self, command: Literal['install_scripts'], reinit_subcommands: bool=False) -> install_scripts:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `install_scripts`.
    """
    ...

  def reinitialize_command(self, command: Literal['register'], reinit_subcommands: bool=False) -> register:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `register`.
    """
    ...

  def reinitialize_command(self, command: Literal['sdist'], reinit_subcommands: bool=False) -> sdist:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `sdist`.
    """
    ...

  def reinitialize_command(self, command: Literal['upload'], reinit_subcommands: bool=False) -> upload:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `upload`.
    """
    ...

  def reinitialize_command(self, command: str, reinit_subcommands: bool=False) -> Command:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `Command`.
    """
    ...

  def reinitialize_command(self, command: _CommandT, reinit_subcommands: bool=False) -> _CommandT:
    """
    Call `obj.reinitialize_command(command, reinit_subcommands)` on a `Distribution` instance. The annotated result is `_CommandT`.
    """
    ...

  def announce(self, msg, level: int=2) -> None:
    """
    Call `obj.announce(level)` on a `Distribution` instance. The operation returns no value.
    """
    ...

  def run_commands(self) -> None:
    """
    Call `obj.run_commands()` on a `Distribution` instance. The operation returns no value.
    """
    ...

  def run_command(self, command: str) -> None:
    """
    Call `obj.run_command(command)` on a `Distribution` instance. The operation returns no value.
    """
    ...

  def has_pure_modules(self) -> bool:
    """
    Call `obj.has_pure_modules()` on a `Distribution` instance. The annotated result is `bool`.
    """
    ...

  def has_ext_modules(self) -> bool:
    """
    Call `obj.has_ext_modules()` on a `Distribution` instance. The annotated result is `bool`.
    """
    ...

  def has_c_libraries(self) -> bool:
    """
    Call `obj.has_c_libraries()` on a `Distribution` instance. The annotated result is `bool`.
    """
    ...

  def has_modules(self) -> bool:
    """
    Call `obj.has_modules()` on a `Distribution` instance. The annotated result is `bool`.
    """
    ...

  def has_headers(self) -> bool:
    """
    Call `obj.has_headers()` on a `Distribution` instance. The annotated result is `bool`.
    """
    ...

  def has_scripts(self) -> bool:
    """
    Call `obj.has_scripts()` on a `Distribution` instance. The annotated result is `bool`.
    """
    ...

  def has_data_files(self) -> bool:
    """
    Call `obj.has_data_files()` on a `Distribution` instance. The annotated result is `bool`.
    """
    ...

  def is_pure(self) -> bool:
    """
    Call `obj.is_pure()` on a `Distribution` instance. The annotated result is `bool`.
    """
    ...

  def get_name(self) -> str:
    """
    Call `obj.get_name()` on a `Distribution` instance. The annotated result is `str`.
    """
    ...

  def get_version(self) -> str:
    """
    Call `obj.get_version()` on a `Distribution` instance. The annotated result is `str`.
    """
    ...

  def get_fullname(self) -> str:
    """
    Call `obj.get_fullname()` on a `Distribution` instance. The annotated result is `str`.
    """
    ...

  def get_author(self) -> str:
    """
    Call `obj.get_author()` on a `Distribution` instance. The annotated result is `str`.
    """
    ...

  def get_author_email(self) -> str:
    """
    Call `obj.get_author_email()` on a `Distribution` instance. The annotated result is `str`.
    """
    ...

  def get_maintainer(self) -> str:
    """
    Call `obj.get_maintainer()` on a `Distribution` instance. The annotated result is `str`.
    """
    ...

  def get_maintainer_email(self) -> str:
    """
    Call `obj.get_maintainer_email()` on a `Distribution` instance. The annotated result is `str`.
    """
    ...

  def get_contact(self) -> str:
    """
    Call `obj.get_contact()` on a `Distribution` instance. The annotated result is `str`.
    """
    ...

  def get_contact_email(self) -> str:
    """
    Call `obj.get_contact_email()` on a `Distribution` instance. The annotated result is `str`.
    """
    ...

  def get_url(self) -> str:
    """
    Call `obj.get_url()` on a `Distribution` instance. The annotated result is `str`.
    """
    ...

  def get_license(self) -> str:
    """
    Call `obj.get_license()` on a `Distribution` instance. The annotated result is `str`.
    """
    ...

  def get_licence(self) -> str:
    """
    Call `obj.get_licence()` on a `Distribution` instance. The annotated result is `str`.
    """
    ...

  def get_description(self) -> str:
    """
    Call `obj.get_description()` on a `Distribution` instance. The annotated result is `str`.
    """
    ...

  def get_long_description(self) -> str:
    """
    Call `obj.get_long_description()` on a `Distribution` instance. The annotated result is `str`.
    """
    ...

  def get_keywords(self) -> str | list[str]:
    """
    Call `obj.get_keywords()` on a `Distribution` instance. The annotated result is `str | list[str]`.
    """
    ...

  def get_platforms(self) -> str | list[str]:
    """
    Call `obj.get_platforms()` on a `Distribution` instance. The annotated result is `str | list[str]`.
    """
    ...

  def get_classifiers(self) -> str | list[str]:
    """
    Call `obj.get_classifiers()` on a `Distribution` instance. The annotated result is `str | list[str]`.
    """
    ...

  def get_download_url(self) -> str:
    """
    Call `obj.get_download_url()` on a `Distribution` instance. The annotated result is `str`.
    """
    ...

  def get_requires(self) -> list[str]:
    """
    Call `obj.get_requires()` on a `Distribution` instance. The annotated result is `list[str]`.
    """
    ...

  def get_provides(self) -> list[str]:
    """
    Call `obj.get_provides()` on a `Distribution` instance. The annotated result is `list[str]`.
    """
    ...

  def get_obsoletes(self) -> list[str]:
    """
    Call `obj.get_obsoletes()` on a `Distribution` instance. The annotated result is `list[str]`.
    """
    ...

  help_commands: bool | Literal[0]
  """
  Read `value.help_commands` on a `Distribution` instance. The annotated type is `bool | Literal[0]`.
  """

  name: str | Literal[0]
  """
  Read `value.name` on a `Distribution` instance. The annotated type is `str | Literal[0]`.
  """

  version: str | Literal[0]
  """
  Read `value.version` on a `Distribution` instance. The annotated type is `str | Literal[0]`.
  """

  fullname: str | Literal[0]
  """
  Read `value.fullname` on a `Distribution` instance. The annotated type is `str | Literal[0]`.
  """

  author: str | Literal[0]
  """
  Read `value.author` on a `Distribution` instance. The annotated type is `str | Literal[0]`.
  """

  author_email: str | Literal[0]
  """
  Read `value.author_email` on a `Distribution` instance. The annotated type is `str | Literal[0]`.
  """

  maintainer: str | Literal[0]
  """
  Read `value.maintainer` on a `Distribution` instance. The annotated type is `str | Literal[0]`.
  """

  maintainer_email: str | Literal[0]
  """
  Read `value.maintainer_email` on a `Distribution` instance. The annotated type is `str | Literal[0]`.
  """

  contact: str | Literal[0]
  """
  Read `value.contact` on a `Distribution` instance. The annotated type is `str | Literal[0]`.
  """

  contact_email: str | Literal[0]
  """
  Read `value.contact_email` on a `Distribution` instance. The annotated type is `str | Literal[0]`.
  """

  url: str | Literal[0]
  """
  Read `value.url` on a `Distribution` instance. The annotated type is `str | Literal[0]`.
  """

  license: str | Literal[0]
  """
  Read `value.license` on a `Distribution` instance. The annotated type is `str | Literal[0]`.
  """

  licence: str | Literal[0]
  """
  Read `value.licence` on a `Distribution` instance. The annotated type is `str | Literal[0]`.
  """

  description: str | Literal[0]
  """
  Read `value.description` on a `Distribution` instance. The annotated type is `str | Literal[0]`.
  """

  long_description: str | Literal[0]
  """
  Read `value.long_description` on a `Distribution` instance. The annotated type is `str | Literal[0]`.
  """

  platforms: str | list[str] | Literal[0]
  """
  Read `value.platforms` on a `Distribution` instance. The annotated type is `str | list[str] | Literal[0]`.
  """

  classifiers: str | list[str] | Literal[0]
  """
  Read `value.classifiers` on a `Distribution` instance. The annotated type is `str | list[str] | Literal[0]`.
  """

  keywords: str | list[str] | Literal[0]
  """
  Read `value.keywords` on a `Distribution` instance. The annotated type is `str | list[str] | Literal[0]`.
  """

  provides: list[str] | Literal[0]
  """
  Read `value.provides` on a `Distribution` instance. The annotated type is `list[str] | Literal[0]`.
  """

  requires: list[str] | Literal[0]
  """
  Read `value.requires` on a `Distribution` instance. The annotated type is `list[str] | Literal[0]`.
  """

  obsoletes: list[str] | Literal[0]
  """
  Read `value.obsoletes` on a `Distribution` instance. The annotated type is `list[str] | Literal[0]`.
  """

class Extension:
  """
  Use `distutils.core.Extension` in annotations or in `isinstance(value, distutils.core.Extension)` for runtime classes.
  """

  name: str
  """
  Read `value.name` on a `Extension` instance. The annotated type is `str`.
  """

  sources: list[str]
  """
  Read `value.sources` on a `Extension` instance. The annotated type is `list[str]`.
  """

  include_dirs: list[str]
  """
  Read `value.include_dirs` on a `Extension` instance. The annotated type is `list[str]`.
  """

  define_macros: list[tuple[str, str | None]]
  """
  Read `value.define_macros` on a `Extension` instance. Handle `None` before using the value.
  """

  undef_macros: list[str]
  """
  Read `value.undef_macros` on a `Extension` instance. The annotated type is `list[str]`.
  """

  library_dirs: list[str]
  """
  Read `value.library_dirs` on a `Extension` instance. The annotated type is `list[str]`.
  """

  libraries: list[str]
  """
  Read `value.libraries` on a `Extension` instance. The annotated type is `list[str]`.
  """

  runtime_library_dirs: list[str]
  """
  Read `value.runtime_library_dirs` on a `Extension` instance. The annotated type is `list[str]`.
  """

  extra_objects: list[str]
  """
  Read `value.extra_objects` on a `Extension` instance. The annotated type is `list[str]`.
  """

  extra_compile_args: list[str]
  """
  Read `value.extra_compile_args` on a `Extension` instance. The annotated type is `list[str]`.
  """

  extra_link_args: list[str]
  """
  Read `value.extra_link_args` on a `Extension` instance. The annotated type is `list[str]`.
  """

  export_symbols: list[str]
  """
  Read `value.export_symbols` on a `Extension` instance. The annotated type is `list[str]`.
  """

  swig_opts: list[str]
  """
  Read `value.swig_opts` on a `Extension` instance. The annotated type is `list[str]`.
  """

  depends: list[str]
  """
  Read `value.depends` on a `Extension` instance. The annotated type is `list[str]`.
  """

  language: str | None
  """
  Read `value.language` on a `Extension` instance. Handle `None` before using the value.
  """

  optional: bool | None
  """
  Read `value.optional` on a `Extension` instance. Handle `None` before using the value.
  """
