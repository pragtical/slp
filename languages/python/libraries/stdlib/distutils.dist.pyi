"""
Removed in Python 3.12. Import `distutils.dist` for dist support. Its public interface includes `DistributionMetadata` and `Distribution`.
"""

command_re: Pattern[str]
"""
Access `distutils.dist.command_re` as a `Pattern[str]` value after importing `distutils.dist`.
"""

class DistributionMetadata:
  """
  Dummy class to hold the distribution meta-data: name, version, author, and so forth.
  """

  name: str | None
  """
  Read `value.name` on a `DistributionMetadata` instance. Handle `None` before using the value.
  """

  version: str | None
  """
  Read `value.version` on a `DistributionMetadata` instance. Handle `None` before using the value.
  """

  author: str | None
  """
  Read `value.author` on a `DistributionMetadata` instance. Handle `None` before using the value.
  """

  author_email: str | None
  """
  Read `value.author_email` on a `DistributionMetadata` instance. Handle `None` before using the value.
  """

  maintainer: str | None
  """
  Read `value.maintainer` on a `DistributionMetadata` instance. Handle `None` before using the value.
  """

  maintainer_email: str | None
  """
  Read `value.maintainer_email` on a `DistributionMetadata` instance. Handle `None` before using the value.
  """

  url: str | None
  """
  Read `value.url` on a `DistributionMetadata` instance. Handle `None` before using the value.
  """

  license: str | None
  """
  Read `value.license` on a `DistributionMetadata` instance. Handle `None` before using the value.
  """

  description: str | None
  """
  Read `value.description` on a `DistributionMetadata` instance. Handle `None` before using the value.
  """

  long_description: str | None
  """
  Read `value.long_description` on a `DistributionMetadata` instance. Handle `None` before using the value.
  """

  keywords: str | list[str] | None
  """
  Read `value.keywords` on a `DistributionMetadata` instance. Handle `None` before using the value.
  """

  platforms: str | list[str] | None
  """
  Read `value.platforms` on a `DistributionMetadata` instance. Handle `None` before using the value.
  """

  classifiers: str | list[str] | None
  """
  Read `value.classifiers` on a `DistributionMetadata` instance. Handle `None` before using the value.
  """

  download_url: str | None
  """
  Read `value.download_url` on a `DistributionMetadata` instance. Handle `None` before using the value.
  """

  provides: list[str] | None
  """
  Read `value.provides` on a `DistributionMetadata` instance. Handle `None` before using the value.
  """

  requires: list[str] | None
  """
  Read `value.requires` on a `DistributionMetadata` instance. Handle `None` before using the value.
  """

  obsoletes: list[str] | None
  """
  Read `value.obsoletes` on a `DistributionMetadata` instance. Handle `None` before using the value.
  """

  def read_pkg_file(self, file: IO[str]) -> None:
    """
    Reads the metadata values from a file object.
    """
    ...

  def write_pkg_info(self, base_dir: StrPath) -> None:
    """
    Write the PKG-INFO file into the release tree.
    """
    ...

  def write_pkg_file(self, file: SupportsWrite[str]) -> None:
    """
    Write the PKG-INFO format data to a file object.
    """
    ...

  def get_name(self) -> str:
    """
    Read the name from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_version(self) -> str:
    """
    Read the version from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_fullname(self) -> str:
    """
    Returns `'%s-%s' % (self.get_name(), self.get_version())`.
    """
    ...

  def get_author(self) -> str:
    """
    Read the author from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_author_email(self) -> str:
    """
    Read the author email from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_maintainer(self) -> str:
    """
    Read the maintainer from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_maintainer_email(self) -> str:
    """
    Read the maintainer email from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_contact(self) -> str:
    """
    Read the contact from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_contact_email(self) -> str:
    """
    Read the contact email from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_url(self) -> str:
    """
    Read the URL from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_license(self) -> str:
    """
    Read the license from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_licence(self) -> str:
    """
    Read the licence from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_description(self) -> str:
    """
    Read the description from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_long_description(self) -> str:
    """
    Read the long description from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_keywords(self) -> str | list[str]:
    """
    Read the keywords from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_platforms(self) -> str | list[str]:
    """
    Read the platforms from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_classifiers(self) -> str | list[str]:
    """
    Read the classifiers from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_download_url(self) -> str:
    """
    Read the download URL from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_requires(self) -> list[str]:
    """
    Read the requires from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def set_requires(self, value: Iterable[str]) -> None:
    """
    Set requires for `DistributionMetadata`.
    """
    ...

  def get_provides(self) -> list[str]:
    """
    Read the provides from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def set_provides(self, value: Iterable[str]) -> None:
    """
    Set provides for `DistributionMetadata`.
    """
    ...

  def get_obsoletes(self) -> list[str]:
    """
    Read the obsoletes from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def set_obsoletes(self, value: Iterable[str]) -> None:
    """
    Set obsoletes for `DistributionMetadata`.
    """
    ...

class Distribution:
  """
  The core of the Distutils. Most of the work hiding behind 'setup' is really done within a Distribution instance, which farms the work out to the Distutils commands specified on the command line.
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
    Get the option dictionary for a given command. If that command's option dictionary hasn't been created yet, then create it and return the new dictionary; otherwise, return the existing option dictionary.
    """
    ...

  def parse_config_files(self, filenames: Iterable[str] | None=None) -> None:
    """
    Parse config files for `Distribution`.
    """
    ...

  global_options: ClassVar[_OptionsList]
  """
  Class attribute. Access it on the class with `distutils.dist.Distribution.global_options`.
  """

  common_usage: ClassVar[str]
  """
  Class attribute. Access it on the class with `distutils.dist.Distribution.common_usage`.
  """

  display_options: ClassVar[_OptionsList]
  """
  Class attribute. Access it on the class with `distutils.dist.Distribution.display_options`.
  """

  display_option_names: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.dist.Distribution.display_option_names`.
  """

  negative_opt: ClassVar[dict[str, str]]
  """
  Class attribute. Access it on the class with `distutils.dist.Distribution.negative_opt`.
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
    Serialize option dicts for `Distribution`.
    """
    ...

  def find_config_files(self) -> Any:
    """
    Find as many configuration files as should be processed for this platform, and return a list of filenames in the order in which they should be parsed. The filenames returned are guaranteed to exist (modulo nasty race conditions).
    """
    ...

  commands: Incomplete
  """
  Read `value.commands` on a `Distribution` instance. The annotated type is `Incomplete`.
  """

  def parse_command_line(self) -> Any:
    """
    Parse the setup script's command line, taken from the 'script_args' instance attribute (which defaults to 'sys.argv[1:]' -- see 'setup()' in core.py). This list is first processed for "global options" -- options that set attributes of the Distribution instance. Then, it is alternately scanned for Distutils commands and options for that command. Each new command terminates the options for the previous command.
    """
    ...

  def finalize_options(self) -> None:
    """
    Set final values for all the options on the Distribution instance, analogous to the .finalize_options() method of Command objects.
    """
    ...

  def handle_display_options(self, option_order) -> Any:
    """
    If there were any non-global "display-only" options (--help-commands or the metadata display options) on the command line, display the requested info and return true; else return false.
    """
    ...

  def print_command_list(self, commands, header, max_length) -> None:
    """
    Print a subset of the list of all commands -- used by 'print_commands()'.
    """
    ...

  def print_commands(self) -> None:
    """
    Print out a help message listing all available commands with a description of each. The list is divided into "standard commands" (listed in distutils.command.__all__) and "extra commands" (mentioned in self.cmdclass, but not a standard command). The descriptions come from the command class attribute 'description'.
    """
    ...

  def get_command_list(self) -> Any:
    """
    Get a list of (command, description) tuples. The list is divided into "standard commands" (listed in distutils.command.__all__) and "extra commands" (mentioned in self.cmdclass, but not a standard command). The descriptions come from the command class attribute 'description'.
    """
    ...

  def get_command_packages(self) -> Any:
    """
    Return a list of packages from which commands are loaded.
    """
    ...

  def get_command_obj(self, command: Literal['bdist'], create: Literal[1, True]=1) -> bdist:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: Literal['bdist_dumb'], create: Literal[1, True]=1) -> bdist_dumb:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: Literal['bdist_rpm'], create: Literal[1, True]=1) -> bdist_rpm:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: Literal['build'], create: Literal[1, True]=1) -> build:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: Literal['build_clib'], create: Literal[1, True]=1) -> build_clib:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: Literal['build_ext'], create: Literal[1, True]=1) -> build_ext:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: Literal['build_py'], create: Literal[1, True]=1) -> build_py:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: Literal['build_scripts'], create: Literal[1, True]=1) -> build_scripts:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: Literal['check'], create: Literal[1, True]=1) -> check:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: Literal['clean'], create: Literal[1, True]=1) -> clean:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: Literal['config'], create: Literal[1, True]=1) -> config:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: Literal['install'], create: Literal[1, True]=1) -> install:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: Literal['install_data'], create: Literal[1, True]=1) -> install_data:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: Literal['install_egg_info'], create: Literal[1, True]=1) -> install_egg_info:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: Literal['install_headers'], create: Literal[1, True]=1) -> install_headers:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: Literal['install_lib'], create: Literal[1, True]=1) -> install_lib:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: Literal['install_scripts'], create: Literal[1, True]=1) -> install_scripts:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: Literal['register'], create: Literal[1, True]=1) -> register:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: Literal['sdist'], create: Literal[1, True]=1) -> sdist:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: Literal['upload'], create: Literal[1, True]=1) -> upload:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: str, create: Literal[1, True]=1) -> Command:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_obj(self, command: str, create: Literal[0, False]) -> Command | None:
    """
    Return the command object for 'command'. Normally this object is cached on a previous call to 'get_command_obj()'; if no command object for 'command' is in the cache, then we either create and return it (if 'create' is true) or return None.
    """
    ...

  def get_command_class(self, command: Literal['bdist']) -> type[bdist]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: Literal['bdist_dumb']) -> type[bdist_dumb]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: Literal['bdist_rpm']) -> type[bdist_rpm]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: Literal['build']) -> type[build]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: Literal['build_clib']) -> type[build_clib]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: Literal['build_ext']) -> type[build_ext]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: Literal['build_py']) -> type[build_py]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: Literal['build_scripts']) -> type[build_scripts]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: Literal['check']) -> type[check]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: Literal['clean']) -> type[clean]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: Literal['config']) -> type[config]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: Literal['install']) -> type[install]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: Literal['install_data']) -> type[install_data]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: Literal['install_egg_info']) -> type[install_egg_info]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: Literal['install_headers']) -> type[install_headers]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: Literal['install_lib']) -> type[install_lib]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: Literal['install_scripts']) -> type[install_scripts]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: Literal['register']) -> type[register]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: Literal['sdist']) -> type[sdist]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: Literal['upload']) -> type[upload]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def get_command_class(self, command: str) -> type[Command]:
    """
    Return the class that implements the Distutils command named by 'command'. First we check the 'cmdclass' dictionary; if the command is mentioned there, we fetch the class object from the dictionary and return it. Otherwise we load the command module ("distutils.command." + command) and fetch the command class from the module. The loaded class is also stored in 'cmdclass' to speed future calls to 'get_command_class()'.
    """
    ...

  def reinitialize_command(self, command: Literal['bdist'], reinit_subcommands: bool=False) -> bdist:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: Literal['bdist_dumb'], reinit_subcommands: bool=False) -> bdist_dumb:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: Literal['bdist_rpm'], reinit_subcommands: bool=False) -> bdist_rpm:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: Literal['build'], reinit_subcommands: bool=False) -> build:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: Literal['build_clib'], reinit_subcommands: bool=False) -> build_clib:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: Literal['build_ext'], reinit_subcommands: bool=False) -> build_ext:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: Literal['build_py'], reinit_subcommands: bool=False) -> build_py:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: Literal['build_scripts'], reinit_subcommands: bool=False) -> build_scripts:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: Literal['check'], reinit_subcommands: bool=False) -> check:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: Literal['clean'], reinit_subcommands: bool=False) -> clean:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: Literal['config'], reinit_subcommands: bool=False) -> config:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: Literal['install'], reinit_subcommands: bool=False) -> install:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: Literal['install_data'], reinit_subcommands: bool=False) -> install_data:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: Literal['install_egg_info'], reinit_subcommands: bool=False) -> install_egg_info:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: Literal['install_headers'], reinit_subcommands: bool=False) -> install_headers:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: Literal['install_lib'], reinit_subcommands: bool=False) -> install_lib:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: Literal['install_scripts'], reinit_subcommands: bool=False) -> install_scripts:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: Literal['register'], reinit_subcommands: bool=False) -> register:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: Literal['sdist'], reinit_subcommands: bool=False) -> sdist:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: Literal['upload'], reinit_subcommands: bool=False) -> upload:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: str, reinit_subcommands: bool=False) -> Command:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def reinitialize_command(self, command: _CommandT, reinit_subcommands: bool=False) -> _CommandT:
    """
    Reinitializes a command to the state it was in when first returned by 'get_command_obj()': ie., initialized but not yet finalized. This provides the opportunity to sneak option values in programmatically, overriding or supplementing user-supplied values from the config files and command line. You'll have to re-finalize the command object (by calling 'finalize_options()' or 'ensure_finalized()') before using it for real.
    """
    ...

  def announce(self, msg, level: int=2) -> None:
    """
    Delegates to `log.log(level, msg)`.
    """
    ...

  def run_commands(self) -> None:
    """
    Run each command that was seen on the setup script command line. Uses the list of commands found and cache of command objects created by 'get_command_obj()'.
    """
    ...

  def run_command(self, command: str) -> None:
    """
    Do whatever it takes to run a command (including nothing at all, if the command has already been run). Specifically: if we have already created and run the command named by 'command', return silently without doing anything. If the command named by 'command' doesn't even have a command object yet, create one. Then invoke 'run()' on that command object (or an existing one).
    """
    ...

  def has_pure_modules(self) -> bool:
    """
    Returns `len(self.packages or self.py_modules or []) > 0`.
    """
    ...

  def has_ext_modules(self) -> bool:
    """
    Return whether `Distribution` has ext modules.
    """
    ...

  def has_c_libraries(self) -> bool:
    """
    Return whether `Distribution` has c libraries.
    """
    ...

  def has_modules(self) -> bool:
    """
    Return whether `Distribution` has modules.
    """
    ...

  def has_headers(self) -> bool:
    """
    Return whether `Distribution` has headers.
    """
    ...

  def has_scripts(self) -> bool:
    """
    Return whether `Distribution` has scripts.
    """
    ...

  def has_data_files(self) -> bool:
    """
    Return whether `Distribution` has data files.
    """
    ...

  def is_pure(self) -> bool:
    """
    Return whether `Distribution` is pure.
    """
    ...

  def get_name(self) -> str:
    """
    Read the name from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_version(self) -> str:
    """
    Read the version from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_fullname(self) -> str:
    """
    Read the fullname from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_author(self) -> str:
    """
    Read the author from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_author_email(self) -> str:
    """
    Read the author email from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_maintainer(self) -> str:
    """
    Read the maintainer from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_maintainer_email(self) -> str:
    """
    Read the maintainer email from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_contact(self) -> str:
    """
    Read the contact from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_contact_email(self) -> str:
    """
    Read the contact email from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_url(self) -> str:
    """
    Read the URL from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_license(self) -> str:
    """
    Read the license from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_licence(self) -> str:
    """
    Read the licence from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_description(self) -> str:
    """
    Read the description from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_long_description(self) -> str:
    """
    Read the long description from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_keywords(self) -> str | list[str]:
    """
    Read the keywords from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_platforms(self) -> str | list[str]:
    """
    Read the platforms from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_classifiers(self) -> str | list[str]:
    """
    Read the classifiers from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_download_url(self) -> str:
    """
    Read the download URL from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_requires(self) -> list[str]:
    """
    Read the requires from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_provides(self) -> list[str]:
    """
    Read the provides from the distribution metadata used to build `PKG-INFO`.
    """
    ...

  def get_obsoletes(self) -> list[str]:
    """
    Read the obsoletes from the distribution metadata used to build `PKG-INFO`.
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
