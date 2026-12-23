"""
This module provides access to some objects used or maintained by the interpreter and to functions that interact strongly with the interpreter.
"""

abiflags: str
"""
On POSIX systems where Python was built with the standard `configure` script, this contains the ABI flags as specified by `3149`.
"""

abi_info: _AbiInfo
"""
Access `sys.abi_info` as a `_AbiInfo` value after importing `sys`.
"""

argv: list[str]
"""
The list of command line arguments passed to a Python script. `argv[0]` is the script name (it is operating system dependent whether this is a full pathname or not).  If the command was executed using the `-c` command line option to the interpreter, `argv[0]` is set to the string `'-c'`.  If no script name was passed to the Python interpreter, `argv[0]` is the empty string.
"""

base_exec_prefix: str
"""
Equivalent to `exec_prefix`, but referring to the base Python installation.
"""

base_prefix: str
"""
Equivalent to `prefix`, but referring to the base Python installation.
"""

byteorder: Literal['little', 'big']
"""
An indicator of the native byte order.  This will have the value `'big'` on big-endian (most-significant byte first) platforms, and `'little'` on little-endian (least-significant byte first) platforms.
"""

builtin_module_names: Sequence[str]
"""
A tuple of strings containing the names of all modules that are compiled into this Python interpreter.  (This information is not available in any other way --- `modules.keys()` only lists the imported modules.)
"""

copyright: str
"""
A string containing the copyright pertaining to the Python interpreter.
"""

dllhandle: int
"""
Integer specifying the handle of the Python DLL.
"""

dont_write_bytecode: bool
"""
If this is true, Python won't try to write `.pyc` files on the import of source modules.  This value is initially set to `True` or `False` depending on the `-B` command line option and the
"""

displayhook: Callable[[object], Any]
"""
If *value* is not `None`, this function prints `repr(value)` to `sys.stdout`, and saves *value* in `builtins._`. If `repr(value)` is not encodable to `sys.stdout.encoding` with `sys.stdout.errors` error handler (which is probably `'strict'`), encode it to `sys.stdout.encoding` with `'backslashreplace'` error handler.
"""

excepthook: Callable[[type[BaseException], BaseException, TracebackType | None], Any]
"""
This function prints out a given traceback and exception to `sys.stderr`.
"""

exec_prefix: str
"""
A string giving the site-specific directory prefix where the platform-dependent Python files are installed; by default, this is also `'/usr/local'`.  This can be set at build time with the `--exec-prefix` argument to the
"""

executable: str
"""
A string giving the absolute path of the executable binary for the Python interpreter, on systems where this makes sense. If Python is unable to retrieve the real path to its executable, `sys.executable` will be an empty string or `None`.
"""

float_repr_style: Literal['short', 'legacy']
"""
A string indicating how the `repr` function behaves for floats.  If the string has value `'short'` then for a finite float `x`, `repr(x)` aims to produce a short string with the property that `float(repr(x)) == x`.  This is the usual behaviour in Python 3.1 and later.  Otherwise, `float_repr_style` has value `'legacy'` and `repr(x)` behaves in the same way as it did in versions of Python prior to 3.1.
"""

hexversion: int
"""
Access `sys.hexversion` as a `int` value after importing `sys`.
"""

last_type: type[BaseException] | None
"""
These three variables are deprecated; use `sys.last_exc` instead. They hold the legacy representation of `sys.last_exc`, as returned from `exc_info` above.
"""

last_value: BaseException | None
"""
Access `sys.last_value` as a `BaseException | None` value after importing `sys`.
"""

last_traceback: TracebackType | None
"""
Access `sys.last_traceback` as a `TracebackType | None` value after importing `sys`.
"""

last_exc: BaseException
"""
This variable is not always defined; it is set to the exception instance when an exception is not handled and the interpreter prints an error message and a stack traceback.  Its intended use is to allow an interactive user to import a debugger module and engage in post-mortem debugging without having to re-execute the command that caused the error.  (Typical use is `import pdb; pdb.pm()` to enter the post-mortem debugger; see `pdb` module for more information.)
"""

maxsize: int
"""
An integer giving the maximum value a variable of type `Py_ssize_t` can take.  It's usually `2**31 - 1` on a 32-bit platform and `2**63 - 1` on a 64-bit platform.
"""

maxunicode: int
"""
An integer giving the value of the largest Unicode code point, i.e. `1114111` (`0x10FFFF` in hexadecimal).
"""

meta_path: list[MetaPathFinderProtocol]
"""
A list of `meta path finder` objects that have their
"""

modules: dict[str, ModuleType]
"""
This is a dictionary that maps module names to modules which have already been loaded.  This can be manipulated to force reloading of modules and other tricks. However, replacing the dictionary will not necessarily work as expected and deleting essential items from the dictionary may cause Python to fail.
"""

lazy_modules: set[str]
"""
Access `sys.lazy_modules` as a `set[str]` value after importing `sys`.
"""

orig_argv: list[str]
"""
The list of the original command line arguments passed to the Python executable.
"""

path: list[str]
"""
Access `sys.path` as a `list[str]` value after importing `sys`.
"""

path_hooks: list[Callable[[str], PathEntryFinderProtocol]]
"""
A list of callables that take a path argument to try to create a
"""

path_importer_cache: dict[str, PathEntryFinderProtocol | None]
"""
A dictionary acting as a cache for `finder` objects. The keys are paths that have been passed to `sys.path_hooks` and the values are the finders that are found. If a path is a valid file system path but no finder is found on `sys.path_hooks` then `None` is stored.
"""

platform: LiteralString
"""
Access `sys.platform` as a `LiteralString` value after importing `sys`.
"""

platlibdir: str
"""
Name of the platform-specific library directory. It is used to build the path of standard library and the paths of installed extension modules.
"""

prefix: str
"""
A string giving the site-specific directory prefix where the platform independent Python files are installed; on Unix, the default is
"""

pycache_prefix: str | None
"""
If this is set (not `None`), Python will write bytecode-cache `.pyc` files to (and read them from) a parallel directory tree rooted at this directory, rather than from `__pycache__` directories in the source code tree. Any `__pycache__` directories in the source code tree will be ignored and new `.pyc` files written within the pycache prefix. Thus if you use
"""

ps1: object
"""
Access `sys.ps1` as a `object` value after importing `sys`.
"""

ps2: object
"""
Access `sys.ps2` as a `object` value after importing `sys`.
"""

stdin: TextIO | MaybeNone
"""
Access `sys.stdin` as a `TextIO | MaybeNone` value after importing `sys`.
"""

stdout: TextIO | MaybeNone
"""
Access `sys.stdout` as a `TextIO | MaybeNone` value after importing `sys`.
"""

stderr: TextIO | MaybeNone
"""
Access `sys.stderr` as a `TextIO | MaybeNone` value after importing `sys`.
"""

stdlib_module_names: frozenset[str]
"""
A frozenset of strings containing the names of standard library modules.
"""

tracebacklimit: int | None
"""
When this variable is set to an integer value, it determines the maximum number of levels of traceback information printed when an unhandled exception occurs. The default is `1000`.  When set to `0` or less, all traceback information is suppressed and only the exception type and value are printed.
"""

version: str
"""
A string containing the version number of the Python interpreter plus additional information on the build number and compiler used.  This string is displayed when the interactive interpreter is started.  Do not extract version information out of it, rather, use `version_info` and the functions provided by the
"""

api_version: int
"""
The C API version, equivalent to the C macro `PYTHON_API_VERSION`. Defined for backwards compatibility.
"""

warnoptions: Any
"""
This is an implementation detail of the warnings framework; do not modify this value.  Refer to the `warnings` module for more information on the warnings framework.
"""

winver: str
"""
The version number used to form registry keys on Windows platforms. This is stored as string resource 1000 in the Python DLL.  The value is normally the major and minor versions of the running Python interpreter.  It is provided in the `!sys` module for informational purposes; modifying this value has no effect on the registry keys used by Python.
"""

flags: _flags
"""
The `named tuple` *flags* exposes the status of command line flags.  Flags should only be accessed only by name and not by index.  The attributes are read only.
"""

float_info: _float_info
"""
A `named tuple` holding information about the float type. It contains low level information about the precision and internal representation.  The values correspond to the various floating-point constants defined in the standard header file `float.h` for the 'C' programming language; see section 5.2.4.2.2 of the 1999 ISO/IEC C standard [C99]_, 'Characteristics of floating types', for details.
"""

hash_info: _hash_info
"""
A `named tuple` giving parameters of the numeric hash implementation.  For more details about hashing of numeric types, see
"""

implementation: _implementation
"""
An object containing information about the implementation of the currently running Python interpreter.  The following attributes are required to exist in all Python implementations.
"""

int_info: _int_info
"""
A `named tuple` that holds information about Python's internal representation of integers.  The attributes are read only.
"""

thread_info: _thread_info
"""
A `named tuple` holding information about the thread implementation.
"""

version_info: _version_info
"""
A tuple containing the five components of the version number: *major*, *minor*, *micro*, *releaselevel*, and *serial*.  All values except *releaselevel* are integers; the release level is `'alpha'`, `'beta'`, `'candidate'`, or `'final'`.  The `version_info` value corresponding to the Python version 2.0 is `(2, 0, 0, 'final', 0)`.  The components can also be accessed by name, so `sys.version_info[0]` is equivalent to `sys.version_info.major` and so on.
"""

def call_tracing(func: Callable[..., _T], args: Any, /) -> _T:
  """
  Call func(*args), while tracing is enabled.
  """
  ...

def exc_info() -> OptExcInfo:
  """
  Return current exception information: (type, value, traceback).
  """
  ...

def exception() -> BaseException | None:
  """
  Return the current exception.
  """
  ...

def exit(status: _ExitCode=None, /) -> NoReturn:
  """
  Exit the interpreter by raising SystemExit(status).
  """
  ...

def getandroidapilevel() -> int:
  """
  Return the build-time API level of Android as an integer. This represents the minimum version of Android this build of Python can run on. For runtime version information, see `platform.android_ver`.
  """
  ...

def getallocatedblocks() -> int:
  """
  Return the number of memory blocks currently allocated.
  """
  ...

def getdefaultencoding() -> Literal['utf-8']:
  """
  Return the current default encoding used by the Unicode implementation.
  """
  ...

def getdlopenflags() -> int:
  """
  Return the current value of the flags that are used for dlopen calls.
  """
  ...

def getfilesystemencoding() -> LiteralString:
  """
  Return the encoding used to convert Unicode filenames to OS filenames.
  """
  ...

def getfilesystemencodeerrors() -> LiteralString:
  """
  Return the error mode used Unicode to OS filename conversion.
  """
  ...

def get_lazy_imports() -> _LazyImportMode:
  """
  Read lazy imports from `sys`.
  """
  ...

def get_lazy_imports_filter() -> _LazyImportFilter | None:
  """
  Read lazy imports filter from `sys`.
  """
  ...

def getrefcount(object: Any, /) -> int:
  """
  Return the reference count of object.
  """
  ...

def getrecursionlimit() -> int:
  """
  Return the current value of the recursion limit.
  """
  ...

def getsizeof(obj: object, default: int=...) -> int:
  """
  Return the size of object in bytes.
  """
  ...

def getswitchinterval() -> float:
  """
  Return the current thread switch interval; see sys.setswitchinterval().
  """
  ...

def getprofile() -> ProfileFunction | None:
  """
  Return the profiling function set with sys.setprofile.
  """
  ...

def setprofile(function: ProfileFunction | None, /) -> None:
  """
  Set the profiling function.
  """
  ...

def gettrace() -> TraceFunction | None:
  """
  Return the global debug tracing function set with sys.settrace.
  """
  ...

def settrace(function: TraceFunction | None, /) -> None:
  """
  Set the global debug tracing function.
  """
  ...

def getwindowsversion() -> _WinVersion:
  """
  Return a named tuple describing the Windows version currently running.  The named elements are *major*, *minor*, *build*, *platform*, *service_pack*, *service_pack_minor*, *service_pack_major*, *suite_mask*, *product_type* and *platform_version*. *service_pack* contains a string, *platform_version* a 3-tuple and all other values are integers. The components can also be accessed by name, so `sys.getwindowsversion()[0]` is equivalent to `sys.getwindowsversion().major`.
  """
  ...

def intern(string: LiteralString, /) -> LiteralString:
  """
  ``Intern'' the given string.
  """
  ...

def intern(string: str, /) -> str:
  """
  ``Intern'' the given string.
  """
  ...

def is_finalizing() -> bool:
  """
  Return True if Python is exiting.
  """
  ...

def breakpointhook(*args: Any, **kwargs: Any) -> Any:
  """
  This hook function is called by built-in breakpoint().
  """
  ...

def setdlopenflags(flags: int, /) -> None:
  """
  Set the flags used by the interpreter for dlopen calls.
  """
  ...

def setrecursionlimit(limit: int, /) -> None:
  """
  Set the maximum depth of the Python interpreter stack to n.
  """
  ...

def setswitchinterval(interval: float, /) -> None:
  """
  Set the ideal thread switching delay inside the Python interpreter.
  """
  ...

def gettotalrefcount() -> int:
  """
  Gettotalrefcount using `sys`. The result is returned as `int`.
  """
  ...

class UnraisableHookArgs(Protocol):
  """
  Extends `Protocol` for unraisable hook args. Refer to it as `sys.UnraisableHookArgs` in annotations and type checks.
  """

  exc_type: type[BaseException]
  """
  Read `value.exc_type` on a `UnraisableHookArgs` instance. The annotated type is `type[BaseException]`.
  """

  exc_value: BaseException | None
  """
  Read `value.exc_value` on a `UnraisableHookArgs` instance. Handle `None` before using the value.
  """

  exc_traceback: TracebackType | None
  """
  Read `value.exc_traceback` on a `UnraisableHookArgs` instance. Handle `None` before using the value.
  """

  err_msg: str | None
  """
  Read `value.err_msg` on a `UnraisableHookArgs` instance. Handle `None` before using the value.
  """

  object: _object
  """
  Read `value.object` on a `UnraisableHookArgs` instance. The annotated type is `_object`.
  """

unraisablehook: Callable[[UnraisableHookArgs], Any]
"""
Handle an unraisable exception.
"""

def addaudithook(hook: Callable[[str, tuple[Any, ...]], Any]) -> None:
  """
  Adds a new audit hook callback.
  """
  ...

def audit(event: str, /, *args: Any) -> None:
  """
  Passes the event to any audit hooks that are attached.
  """
  ...

def get_asyncgen_hooks() -> _asyncgen_hooks:
  """
  Return the installed asynchronous generators hooks.
  """
  ...

def set_asyncgen_hooks(firstiter: _AsyncgenHook=..., finalizer: _AsyncgenHook=...) -> None:
  """
  Set a finalizer for async generators objects.
  """
  ...

def get_coroutine_origin_tracking_depth() -> int:
  """
  Check status of origin tracking for coroutine objects in this thread.
  """
  ...

def set_coroutine_origin_tracking_depth(depth: int) -> None:
  """
  Enable or disable origin tracking for coroutine objects in this thread.
  """
  ...

def set_int_max_str_digits(maxdigits: int) -> None:
  """
  Set the maximum string digits limit for non-binary int<->str conversions.
  """
  ...

def get_int_max_str_digits() -> int:
  """
  Return the maximum string digits limit for non-binary int<->str conversions.
  """
  ...

def set_lazy_imports(mode: _LazyImportMode) -> None:
  """
  Set lazy imports for `sys`.
  """
  ...

def set_lazy_imports_filter(filter: _LazyImportFilter | None) -> None:
  """
  Set lazy imports filter for `sys`.
  """
  ...

def getunicodeinternedsize(*, _only_immortal: bool=False) -> int:
  """
  Return the number of elements of the unicode interned dictionary
  """
  ...

def getunicodeinternedsize() -> int:
  """
  Return the number of elements of the unicode interned dictionary
  """
  ...

def deactivate_stack_trampoline() -> None:
  """
  Deactivate the current stack profiler trampoline backend.
  """
  ...

def is_stack_trampoline_active() -> bool:
  """
  Return *True* if a stack profiler trampoline is active.
  """
  ...

def activate_stack_trampoline(backend: str, /) -> None:
  """
  Activate stack profiler trampoline *backend*.
  """
  ...

def activate_stack_trampoline(backend: str, /) -> NoReturn:
  """
  Activate stack profiler trampoline *backend*.
  """
  ...

monitoring: _monitoring
"""
Declared as `monitoring = _monitoring`.
"""

def is_remote_debug_enabled() -> bool:
  """
  Return True if remote debugging is enabled, False otherwise.
  """
  ...

def remote_exec(pid: int, script: StrOrBytesPath) -> None:
  """
  Executes a file containing Python code in a given remote Python process.
  """
  ...
