"""
Generate Python documentation in HTML or text for interactive use.
"""

def pathdirs() -> list[str]:
  """
  Convert sys.path into a list of absolute, existing, unique paths.
  """
  ...

def getdoc(object: object) -> str:
  """
  Get the doc string or comments for an object.
  """
  ...

def splitdoc(doc: AnyStr) -> tuple[AnyStr, AnyStr]:
  """
  Split a doc string into a synopsis line (if any) and the rest.
  """
  ...

def classname(object: object, modname: str) -> str:
  """
  Get a class name and qualify it with a module name if necessary.
  """
  ...

def isdata(object: object) -> bool:
  """
  Check if an object is of a type that probably means it's data.
  """
  ...

def replace(text: AnyStr, *pairs: AnyStr) -> AnyStr:
  """
  Do a series of global replacements on a string.
  """
  ...

def cram(text: str, maxlen: int) -> str:
  """
  Omit part of a string if needed to make it fit in a maximum length.
  """
  ...

def stripid(text: str) -> str:
  """
  Remove the hexadecimal id from a Python object representation.
  """
  ...

def allmethods(cl: type) -> MutableMapping[str, MethodType]:
  """
  Collect the methods visible on the class, including methods inherited from its bases.
  """
  ...

def visiblename(name: str, all: Container[str] | None=None, obj: object=None) -> bool:
  """
  Decide whether to show documentation on a variable.
  """
  ...

def classify_class_attrs(object: object) -> list[tuple[str, str, type, str]]:
  """
  Wrap inspect.classify_class_attrs, with fixup for data descriptors and bound methods.
  """
  ...

def ispackage(path: StrPath) -> bool:
  """
  Guess whether a path refers to a package directory.
  """
  ...

def source_synopsis(file: IO[AnyStr]) -> AnyStr | None:
  """
  Return the one-line summary of a file object, if present
  """
  ...

def synopsis(filename: str, cache: MutableMapping[str, tuple[int, str]]={}) -> str | None:
  """
  Get the one-line summary out of a module file.
  """
  ...

class ErrorDuringImport(Exception):
  """
  Errors that occurred while trying to import something to document it.
  """

  filename: str
  """
  Read `value.filename` on a `ErrorDuringImport` instance. The annotated type is `str`.
  """

  exc: type[BaseException] | None
  """
  Read `value.exc` on a `ErrorDuringImport` instance. Handle `None` before using the value.
  """

  value: BaseException | None
  """
  Read `value.value` on a `ErrorDuringImport` instance. Handle `None` before using the value.
  """

  tb: TracebackType | None
  """
  Read `value.tb` on a `ErrorDuringImport` instance. Handle `None` before using the value.
  """

def importfile(path: str) -> ModuleType:
  """
  Import a Python source file or compiled file given its path.
  """
  ...

def safeimport(path: str, forceload: bool=..., cache: MutableMapping[str, ModuleType]={}) -> ModuleType | None:
  """
  Import a module; handle errors; return None if the module isn't found.
  """
  ...

class Doc:
  """
  Represents doc in `pydoc`. Pass to `pydoc.render_doc()`.
  """

  PYTHONDOCS: str
  """
  Read `value.PYTHONDOCS` on a `Doc` instance. The annotated type is `str`.
  """

  STDLIB_DIR: str
  """
  Read `value.STDLIB_DIR` on a `Doc` instance. The annotated type is `str`.
  """

  def document(self, object: object, name: str | None=None, *args: Any) -> str:
    """
    Generate documentation for an object.
    """
    ...

  def fail(self, object: object, name: str | None=None, *args: Any) -> NoReturn:
    """
    Raise an exception for unimplemented types.
    """
    ...

  def docmodule(self, object: object, name: str | None=None, *args: Any) -> str:
    """
    Format odule documentation for the `Doc` renderer.
    """
    ...

  def docclass(self, object: object, name: str | None=None, *args: Any) -> str:
    """
    Format lass documentation for the `Doc` renderer.
    """
    ...

  def docroutine(self, object: object, name: str | None=None, *args: Any) -> str:
    """
    Format outine documentation for the `Doc` renderer.
    """
    ...

  def docother(self, object: object, name: str | None=None, *args: Any) -> str:
    """
    Format ther documentation for the `Doc` renderer.
    """
    ...

  def docproperty(self, object: object, name: str | None=None, *args: Any) -> str:
    """
    Format roperty documentation for the `Doc` renderer.
    """
    ...

  def docdata(self, object: object, name: str | None=None, *args: Any) -> str:
    """
    Format ata documentation for the `Doc` renderer.
    """
    ...

  def getdocloc(self, object: object, basedir: str | None=None) -> str | None:
    """
    Return the location of module docs or None
    """
    ...

  def getdocloc(self, object: object, basedir: str=...) -> str | None:
    """
    Return the location of module docs or None
    """
    ...

class HTMLRepr(Repr):
  """
  Class for safely making an HTML representation of a Python object.
  """

  def escape(self, text: str) -> str:
    """
    Returns `replace(text, '&', '&amp;', '<', '&lt;', '>', '&gt;')`.
    """
    ...

  def repr(self, object: object) -> str:
    """
    Returns `Repr.repr(self, object)`.
    """
    ...

  def repr1(self, x: object, level: complex) -> str:
    """
    Repr1 for `HTMLRepr`. For a `HTMLRepr` instance, call `obj.repr1(x, level)`.
    """
    ...

  def repr_string(self, x: str, level: complex) -> str:
    """
    Format string values for display while respecting the representation’s maximum depth and length.
    """
    ...

  def repr_str(self, x: str, level: complex) -> str:
    """
    Format str values for display while respecting the representation’s maximum depth and length.
    """
    ...

  def repr_instance(self, x: object, level: complex) -> str:
    """
    Format instance values for display while respecting the representation’s maximum depth and length.
    """
    ...

  def repr_unicode(self, x: AnyStr, level: complex) -> str:
    """
    Format unicode values for display while respecting the representation’s maximum depth and length.
    """
    ...

class HTMLDoc(Doc):
  """
  Formatter class for HTML documentation.
  """

  repr: _repr_instance.repr
  """
  Declared as `repr = _repr_instance.repr`.
  """

  escape: _repr_instance.escape
  """
  Declared as `escape = _repr_instance.escape`.
  """

  def page(self, title: str, contents: str) -> str:
    """
    Format an HTML page.
    """
    ...

  def heading(self, title: str, extras: str='') -> str:
    """
    Format a page heading.
    """
    ...

  def section(self, title: str, cls: str, contents: str, width: int=6, prelude: str='', marginalia: str | None=None, gap: str='&nbsp;') -> str:
    """
    Format a section with a heading.
    """
    ...

  def multicolumn(self, list: list[_T], format: Callable[[_T], str]) -> str:
    """
    Format a list of items into a multi-column list.
    """
    ...

  def heading(self, title: str, fgcol: str, bgcol: str, extras: str='') -> str:
    """
    Format a page heading.
    """
    ...

  def section(self, title: str, fgcol: str, bgcol: str, contents: str, width: int=6, prelude: str='', marginalia: str | None=None, gap: str='&nbsp;') -> str:
    """
    Format a section with a heading.
    """
    ...

  def multicolumn(self, list: list[_T], format: Callable[[_T], str], cols: int=4) -> str:
    """
    Format a list of items into a multi-column list.
    """
    ...

  def bigsection(self, title: str, *args: Any) -> str:
    """
    Format a section with a big heading.
    """
    ...

  def preformat(self, text: str) -> str:
    """
    Format literal preformatted text.
    """
    ...

  def grey(self, text: str) -> str:
    """
    Returns `'<span class="grey">%s</span>' % text`.
    """
    ...

  def namelink(self, name: str, *dicts: MutableMapping[str, str]) -> str:
    """
    Make a link for an identifier, given name-to-URL mappings.
    """
    ...

  def classlink(self, object: object, modname: str) -> str:
    """
    Make a link for a class.
    """
    ...

  def modulelink(self, object: object) -> str:
    """
    Make a link for a module.
    """
    ...

  def modpkglink(self, modpkginfo: tuple[str, str, bool, bool]) -> str:
    """
    Make a link for a module or package to display in an index.
    """
    ...

  def markup(self, text: str, escape: Callable[[str], str] | None=None, funcs: Mapping[str, str]={}, classes: Mapping[str, str]={}, methods: Mapping[str, str]={}) -> str:
    """
    Mark up some plain text, given a context of symbols to look for. Each context dictionary maps object names to anchor names.
    """
    ...

  def formattree(self, tree: list[tuple[type, tuple[type, ...]] | list[Any]], modname: str, parent: type | None=None) -> str:
    """
    Produce HTML for a class tree as given by inspect.getclasstree().
    """
    ...

  def docmodule(self, object: object, name: str | None=None, mod: str | None=None, *ignored: Unused) -> str:
    """
    Produce HTML documentation for a module object.
    """
    ...

  def docclass(self, object: object, name: str | None=None, mod: str | None=None, funcs: Mapping[str, str]={}, classes: Mapping[str, str]={}, *ignored: Unused) -> str:
    """
    Produce HTML documentation for a class object.
    """
    ...

  def formatvalue(self, object: object) -> str:
    """
    Format an argument default value as text.
    """
    ...

  def docother(self, object: object, name: str | None=None, mod: Any | None=None, *ignored: Unused) -> str:
    """
    Produce HTML documentation for a data object.
    """
    ...

  def docroutine(self, object: object, name: str | None=None, mod: str | None=None, funcs: Mapping[str, str]={}, classes: Mapping[str, str]={}, methods: Mapping[str, str]={}, cl: type | None=None, homecls: type | None=None) -> str:
    """
    Produce HTML documentation for a function or method object.
    """
    ...

  def docproperty(self, object: object, name: str | None=None, mod: str | None=None, cl: Any | None=None, *ignored: Unused) -> str:
    """
    Format roperty documentation for the `HTMLDoc` renderer.
    """
    ...

  def docdata(self, object: object, name: str | None=None, mod: Any | None=None, cl: Any | None=None, *ignored: Unused) -> str:
    """
    Produce html documentation for a data descriptor.
    """
    ...

  def docroutine(self, object: object, name: str | None=None, mod: str | None=None, funcs: Mapping[str, str]={}, classes: Mapping[str, str]={}, methods: Mapping[str, str]={}, cl: type | None=None) -> str:
    """
    Produce HTML documentation for a function or method object.
    """
    ...

  def docproperty(self, object: object, name: str | None=None, mod: str | None=None, cl: Any | None=None) -> str:
    """
    Format roperty documentation for the `HTMLDoc` renderer.
    """
    ...

  def docdata(self, object: object, name: str | None=None, mod: Any | None=None, cl: Any | None=None) -> str:
    """
    Produce html documentation for a data descriptor.
    """
    ...

  def parentlink(self, object: type | ModuleType, modname: str) -> str:
    """
    Make a link for the enclosing class or module.
    """
    ...

  def index(self, dir: str, shadowed: MutableMapping[str, bool] | None=None) -> str:
    """
    Generate an HTML index for a directory of modules.
    """
    ...

  def filelink(self, url: str, path: str) -> str:
    """
    Make a link to source file.
    """
    ...

class TextRepr(Repr):
  """
  Class for safely making a text representation of a Python object.
  """

  def repr1(self, x: object, level: complex) -> str:
    """
    Repr1 for `TextRepr`. For a `TextRepr` instance, call `obj.repr1(x, level)`.
    """
    ...

  def repr_string(self, x: str, level: complex) -> str:
    """
    Format string values for display while respecting the representation’s maximum depth and length.
    """
    ...

  def repr_str(self, x: str, level: complex) -> str:
    """
    Format str values for display while respecting the representation’s maximum depth and length.
    """
    ...

  def repr_instance(self, x: object, level: complex) -> str:
    """
    Format instance values for display while respecting the representation’s maximum depth and length.
    """
    ...

class TextDoc(Doc):
  """
  Formatter class for text documentation.
  """

  repr: _repr_instance.repr
  """
  Declared as `repr = _repr_instance.repr`.
  """

  def bold(self, text: str) -> str:
    """
    Format a string in bold by overstriking.
    """
    ...

  def indent(self, text: str, prefix: str='    ') -> str:
    """
    Indent text by prepending a given prefix to each line.
    """
    ...

  def section(self, title: str, contents: str) -> str:
    """
    Format a section with a given heading.
    """
    ...

  def formattree(self, tree: list[tuple[type, tuple[type, ...]] | list[Any]], modname: str, parent: type | None=None, prefix: str='') -> str:
    """
    Render in text a class tree as returned by inspect.getclasstree().
    """
    ...

  def docclass(self, object: object, name: str | None=None, mod: str | None=None, *ignored: Unused) -> str:
    """
    Produce text documentation for a given class object.
    """
    ...

  def formatvalue(self, object: object) -> str:
    """
    Format an argument default value as text.
    """
    ...

  def docroutine(self, object: object, name: str | None=None, mod: str | None=None, cl: Any | None=None, homecls: Any | None=None) -> str:
    """
    Produce text documentation for a function or method object.
    """
    ...

  def docmodule(self, object: object, name: str | None=None, mod: Any | None=None, *ignored: Unused) -> str:
    """
    Produce text documentation for a given module object.
    """
    ...

  def docproperty(self, object: object, name: str | None=None, mod: Any | None=None, cl: Any | None=None, *ignored: Unused) -> str:
    """
    Format roperty documentation for the `TextDoc` renderer.
    """
    ...

  def docdata(self, object: object, name: str | None=None, mod: str | None=None, cl: Any | None=None, *ignored: Unused) -> str:
    """
    Produce text documentation for a data descriptor.
    """
    ...

  def docother(self, object: object, name: str | None=None, mod: str | None=None, parent: str | None=None, *ignored: Unused, maxlen: int | None=None, doc: Any | None=None) -> str:
    """
    Produce text documentation for a data object.
    """
    ...

  def docroutine(self, object: object, name: str | None=None, mod: str | None=None, cl: Any | None=None) -> str:
    """
    Produce text documentation for a function or method object.
    """
    ...

  def docmodule(self, object: object, name: str | None=None, mod: Any | None=None) -> str:
    """
    Produce text documentation for a given module object.
    """
    ...

  def docproperty(self, object: object, name: str | None=None, mod: Any | None=None, cl: Any | None=None) -> str:
    """
    Format roperty documentation for the `TextDoc` renderer.
    """
    ...

  def docdata(self, object: object, name: str | None=None, mod: str | None=None, cl: Any | None=None) -> str:
    """
    Produce text documentation for a data descriptor.
    """
    ...

  def docother(self, object: object, name: str | None=None, mod: str | None=None, parent: str | None=None, maxlen: int | None=None, doc: Any | None=None) -> str:
    """
    Produce text documentation for a data object.
    """
    ...

def pager(text: str, title: str='') -> None:
  """
  The first time this is called, determine what kind of pager to use.
  """
  ...

def pager(text: str) -> None:
  """
  The first time this is called, determine what kind of pager to use.
  """
  ...

def plain(text: str) -> str:
  """
  Remove boldface formatting from text.
  """
  ...

def describe(thing: Any) -> str:
  """
  Produce a short description of the given thing.
  """
  ...

def locate(path: str, forceload: bool=...) -> object:
  """
  Locate an object by name or dotted path, importing as necessary.
  """
  ...

def get_pager() -> _Pager:
  """
  Read pager from `pydoc`.
  """
  ...

def pipe_pager(text: str, cmd: str, title: str='') -> None:
  """
  Display documentation text through the selected pager. Use the plain pager for output without interactive scrolling.
  """
  ...

def tempfile_pager(text: str, cmd: str, title: str='') -> None:
  """
  Display documentation text through the selected pager. Use the plain pager for output without interactive scrolling.
  """
  ...

def tty_pager(text: str, title: str='') -> None:
  """
  Display documentation text through the selected pager. Use the plain pager for output without interactive scrolling.
  """
  ...

def plain_pager(text: str, title: str='') -> None:
  """
  Display documentation text through the selected pager. Use the plain pager for output without interactive scrolling.
  """
  ...

getpager: get_pager
"""
Declared as `getpager = get_pager`.
"""

pipepager: pipe_pager
"""
Declared as `pipepager = pipe_pager`.
"""

tempfilepager: tempfile_pager
"""
Declared as `tempfilepager = tempfile_pager`.
"""

ttypager: tty_pager
"""
Declared as `ttypager = tty_pager`.
"""

plainpager: plain_pager
"""
Declared as `plainpager = plain_pager`.
"""

def getpager() -> Callable[[str], None]:
  """
  Decide what method to use for paging through text.
  """
  ...

def pipepager(text: str, cmd: str) -> None:
  """
  Page through text by feeding it to another program.
  """
  ...

def tempfilepager(text: str, cmd: str) -> None:
  """
  Page through text by invoking a program on a temporary file.
  """
  ...

def ttypager(text: str) -> None:
  """
  Page through text on a text terminal.
  """
  ...

def plainpager(text: str) -> None:
  """
  Simply print unformatted text. This is the ultimate fallback.
  """
  ...

text: TextDoc
"""
Access `pydoc.text` as a `TextDoc` value after importing `pydoc`.
"""

html: HTMLDoc
"""
Access `pydoc.html` as a `HTMLDoc` value after importing `pydoc`.
"""

def resolve(thing: str | object, forceload: bool=...) -> tuple[object, str] | None:
  """
  Given an object or a path to an object, get the object and its name.
  """
  ...

def render_doc(thing: str | object, title: str='Python Library Documentation: %s', forceload: bool=..., renderer: Doc | None=None) -> str:
  """
  Render text documentation, given an object or a path to an object.
  """
  ...

def doc(thing: str | object, title: str='Python Library Documentation: %s', forceload: bool=..., output: SupportsWrite[str] | None=None, is_cli: bool=False) -> None:
  """
  Display text documentation, given an object or a path to an object.
  """
  ...

def doc(thing: str | object, title: str='Python Library Documentation: %s', forceload: bool=..., output: SupportsWrite[str] | None=None) -> None:
  """
  Display text documentation, given an object or a path to an object.
  """
  ...

def writedoc(thing: str | object, forceload: bool=...) -> None:
  """
  Write HTML documentation to a file in the current directory.
  """
  ...

def writedocs(dir: str, pkgpath: str='', done: Any | None=None) -> None:
  """
  Write out HTML documentation for all modules in a directory tree.
  """
  ...

class Helper:
  """
  Represents helper in `pydoc`. Use `input`, `output`, `interact` and `getline` to work with an instance.
  """

  keywords: dict[str, str | tuple[str, str]]
  """
  Read `value.keywords` on a `Helper` instance. The annotated type is `dict[str, str | tuple[str, str]]`.
  """

  symbols: dict[str, str]
  """
  Read `value.symbols` on a `Helper` instance. The annotated type is `dict[str, str]`.
  """

  topics: dict[str, str | tuple[str, ...]]
  """
  Read `value.topics` on a `Helper` instance. The annotated type is `dict[str, str | tuple[str, ...]]`.
  """

  input: IO[str]
  """
  Input exposed by `Helper`. Read it from the instance as `obj.input`.
  """

  output: IO[str]
  """
  Output exposed by `Helper`. Read it from the instance as `obj.output`.
  """

  def interact(self) -> None:
    """
    Interact using `Helper`. Use `pydoc.Helper.interact` from `pydoc`.
    """
    ...

  def getline(self, prompt: str) -> str:
    """
    Read one line, using input() when appropriate.
    """
    ...

  def help(self, request: Any, is_cli: bool=False) -> None:
    """
    Help for `Helper`. For a `Helper` instance, call `obj.help(request, is_cli)`.
    """
    ...

  def help(self, request: Any) -> None:
    """
    Help for `Helper`. For a `Helper` instance, call `obj.help(request)`.
    """
    ...

  def intro(self) -> None:
    """
    Delegates to `self.output.write(_introdoc())`.
    """
    ...

  def list(self, items: _list[str], columns: int=4, width: int=80) -> None:
    """
    List for `Helper`. For a `Helper` instance, call `obj.list(items, columns, width)`.
    """
    ...

  def listkeywords(self) -> None:
    """
    Display the available help entries in the selected category. Supply an entry name to request its detailed documentation.
    """
    ...

  def listsymbols(self) -> None:
    """
    Display the available help entries in the selected category. Supply an entry name to request its detailed documentation.
    """
    ...

  def listtopics(self) -> None:
    """
    Display the available help entries in the selected category. Supply an entry name to request its detailed documentation.
    """
    ...

  def showtopic(self, topic: str, more_xrefs: str='') -> None:
    """
    Look up a help entry and display its explanation together with references to related topics.
    """
    ...

  def showsymbol(self, symbol: str) -> None:
    """
    Look up a help entry and display its explanation together with references to related topics.
    """
    ...

  def listmodules(self, key: str='') -> None:
    """
    Display the available help entries in the selected category. Supply an entry name to request its detailed documentation.
    """
    ...

help: Helper
"""
Access `pydoc.help` as a `Helper` value after importing `pydoc`.
"""

class ModuleScanner:
  """
  An interruptible scanner that searches module synopses.
  """

  quit: bool
  """
  Read `value.quit` on a `ModuleScanner` instance. The annotated type is `bool`.
  """

  def run(self, callback: Callable[[str | None, str, str], object], key: str | None=None, completer: Callable[[], object] | None=None, onerror: Callable[[str], object] | None=None) -> None:
    """
    Execute the operation configured on `ModuleScanner`.
    """
    ...

def apropos(key: str) -> None:
  """
  Print all the one-line module summaries that contain a substring.
  """
  ...

def ispath(x: object) -> TypeGuard[str]:
  """
  Check whether the documentation argument refers to a path before trying to import it as a module.
  """
  ...

def cli() -> None:
  """
  Command-line interface (looks at sys.argv to decide what to do).
  """
  ...
