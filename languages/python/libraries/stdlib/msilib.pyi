"""
Removed in Python 3.13. Read and write Microsoft Installer files.
"""

AMD64: bool
"""
Reference `msilib.AMD64` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'AMD64')` on other platforms.
"""

Win64: bool
"""
Access `msilib.Win64` as a `bool` value after importing `msilib`.
"""

datasizemask: Any
"""
Declared as `datasizemask = 0x00FF`.
"""

type_valid: Any
"""
Declared as `type_valid = 0x0100`.
"""

type_localizable: Any
"""
Declared as `type_localizable = 0x0200`.
"""

typemask: Any
"""
Declared as `typemask = 0x0C00`.
"""

type_long: Any
"""
Declared as `type_long = 0x0000`.
"""

type_short: Any
"""
Declared as `type_short = 0x0400`.
"""

type_string: Any
"""
Declared as `type_string = 0x0C00`.
"""

type_binary: Any
"""
Declared as `type_binary = 0x0800`.
"""

type_nullable: Any
"""
Declared as `type_nullable = 0x1000`.
"""

type_key: Any
"""
Declared as `type_key = 0x2000`.
"""

knownbits: Any
"""
Declared as `knownbits = 0x3FFF`.
"""

class Table:
  """
  Represents table in `msilib`. Use `add_field`, `sql` and `create` to work with an instance.
  """

  name: str
  """
  Read `value.name` on a `Table` instance. The annotated type is `str`.
  """

  fields: list[tuple[int, str, int]]
  """
  Read `value.fields` on a `Table` instance. The annotated type is `list[tuple[int, str, int]]`.
  """

  def add_field(self, index: int, name: str, type: int) -> None:
    """
    Delegates to `self.fields.append((index, name, type))`.
    """
    ...

  def sql(self) -> str:
    """
    SQL using `Table`. The result is returned as `str`.
    """
    ...

  def create(self, db: _Database) -> None:
    """
    Create for `Table`. For a `Table` instance, call `obj.create(db)`.
    """
    ...

def change_sequence(seq: _SequenceType, action: str, seqno: int | type[_Unspecified]=..., cond: str | type[_Unspecified]=...) -> None:
  """
  Change the sequence number of an action in a sequence list
  """
  ...

def add_data(db: _Database, table: str, values: Iterable[tuple[Any, ...]]) -> None:
  """
  Add all *records* to the table named *table* in *database*.
  """
  ...

def add_stream(db: _Database, name: str, path: str) -> None:
  """
  Add the file *path* into the `_Stream` table of *database*, with the stream name *name*.
  """
  ...

def init_database(name: str, schema: ModuleType, ProductName: str, ProductCode: str, ProductVersion: str, Manufacturer: str) -> _Database:
  """
  Create and return a new database *name*, initialize it with *schema*, and set the properties *ProductName*, *ProductCode*, *ProductVersion*, and *Manufacturer*.
  """
  ...

def add_tables(db: _Database, module: ModuleType) -> None:
  """
  Add all table content from *module* to *database*. *module* must contain an attribute *tables* listing all tables for which content should be added, and one attribute per table that has the actual content.
  """
  ...

def make_id(str: str) -> str:
  """
  Create ID for `msilib`.
  """
  ...

def gen_uuid() -> str:
  """
  Returns `'{' + UuidCreate().upper() + '}'`.
  """
  ...

class CAB:
  """
  The class `CAB` represents a CAB file. During MSI construction, files will be added simultaneously to the `Files` table, and to a CAB file. Then, when all files have been added, the CAB file can be written, then added to the MSI file.
  """

  name: str
  """
  Read `value.name` on a `CAB` instance. The annotated type is `str`.
  """

  files: list[tuple[str, str]]
  """
  Read `value.files` on a `CAB` instance. The annotated type is `list[tuple[str, str]]`.
  """

  filenames: set[str]
  """
  Read `value.filenames` on a `CAB` instance. The annotated type is `set[str]`.
  """

  index: int
  """
  Read `value.index` on a `CAB` instance. The annotated type is `int`.
  """

  def gen_id(self, file: str) -> str:
    """
    Gen ID for `CAB`. For a `CAB` instance, call `obj.gen_id(file)`.
    """
    ...

  def append(self, full: str, file: str, logical: str | None) -> tuple[int, str] | MaybeNone:
    """
    Add the file with the pathname *full* to the CAB file, under the name *logical*. If there is already a file named *logical*, a new file name is created.
    """
    ...

  def commit(self, db: _Database) -> None:
    """
    Generate a CAB file, add it as a stream to the MSI file, put it into the `Media` table, and remove the generated file from the disk.
    """
    ...

class Directory:
  """
  Create a new directory in the Directory table. There is a current component at each point in time for the directory, which is either explicitly created through `start_component`, or implicitly when files are added for the first time. Files are added into the current component, and into the cab file.
  """

  db: _Database
  """
  Read `value.db` on a `Directory` instance. The annotated type is `_Database`.
  """

  cab: CAB
  """
  Read `value.cab` on a `Directory` instance. The annotated type is `CAB`.
  """

  basedir: Directory | None
  """
  Read `value.basedir` on a `Directory` instance. Handle `None` before using the value.
  """

  physical: str
  """
  Read `value.physical` on a `Directory` instance. The annotated type is `str`.
  """

  logical: str
  """
  Read `value.logical` on a `Directory` instance. The annotated type is `str`.
  """

  component: str | None
  """
  Read `value.component` on a `Directory` instance. Handle `None` before using the value.
  """

  short_names: set[str]
  """
  Read `value.short_names` on a `Directory` instance. The annotated type is `set[str]`.
  """

  ids: set[str]
  """
  Read `value.ids` on a `Directory` instance. The annotated type is `set[str]`.
  """

  keyfiles: dict[str, str]
  """
  Read `value.keyfiles` on a `Directory` instance. The annotated type is `dict[str, str]`.
  """

  componentflags: int | None
  """
  Read `value.componentflags` on a `Directory` instance. Handle `None` before using the value.
  """

  absolute: str
  """
  Read `value.absolute` on a `Directory` instance. The annotated type is `str`.
  """

  def start_component(self, component: str | None=None, feature: Feature | None=None, flags: int | None=None, keyfile: str | None=None, uuid: str | None=None) -> None:
    """
    Add an entry to the Component table, and make this component the current for this directory. If no component name is given, the directory name is used. If no feature is given, the current feature is used. If no flags are given, the directory's default flags are used. If no keyfile is given, the KeyPath is left null in the Component table.
    """
    ...

  def make_short(self, file: str) -> str:
    """
    Create short for `Directory`.
    """
    ...

  def add_file(self, file: str, src: str | None=None, version: str | None=None, language: str | None=None) -> str:
    """
    Add a file to the current component of the directory, starting a new one if there is no current component. By default, the file name in the source and the file table will be identical. If the src file is specified, it is interpreted relative to the current directory. Optionally, a version and a language can be specified for the entry in the File table.
    """
    ...

  def glob(self, pattern: str, exclude: Container[str] | None=None) -> list[str]:
    """
    Add a list of files to the current component as specified in the glob pattern. Individual files can be excluded in the exclude list.
    """
    ...

  def remove_pyc(self) -> None:
    """
    Remove .pyc files on uninstall
    """
    ...

class Binary:
  """
  Represents entries in the Binary table; inserting such an object using `add_data` reads the file named *filename* into the table.
  """

  name: str
  """
  Read `value.name` on a `Binary` instance. The annotated type is `str`.
  """

class Feature:
  """
  Add a new record to the `Feature` table, using the values *id*, *parent.id*, *title*, *desc*, *display*, *level*, *directory*, and *attributes*. The resulting feature object can be passed to the `start_component` method of `Directory`.
  """

  id: str
  """
  Read `value.id` on a `Feature` instance. The annotated type is `str`.
  """

  def set_current(self) -> None:
    """
    Make this feature the current feature of `msilib`. New components are automatically added to the default feature, unless a feature is explicitly specified.
    """
    ...

class Control:
  """
  Base class of the dialog controls. *dlg* is the dialog object the control belongs to, and *name* is the control's name.
  """

  dlg: Dialog
  """
  Read `value.dlg` on a `Control` instance. The annotated type is `Dialog`.
  """

  name: str
  """
  Read `value.name` on a `Control` instance. The annotated type is `str`.
  """

  def event(self, event: str, argument: str, condition: str='1', ordering: int | None=None) -> None:
    """
    Delegates to `add_data(self.dlg.db, 'ControlEvent', [(self.dlg.name, self.name, event, argument, condition, ordering)])`.
    """
    ...

  def mapping(self, event: str, attribute: str) -> None:
    """
    Delegates to `add_data(self.dlg.db, 'EventMapping', [(self.dlg.name, self.name, event, attribute)])`.
    """
    ...

  def condition(self, action: str, condition: str) -> None:
    """
    Delegates to `add_data(self.dlg.db, 'ControlCondition', [(self.dlg.name, self.name, action, condition)])`.
    """
    ...

class RadioButtonGroup(Control):
  """
  Create a radio button control named *name*. *property* is the installer property that gets set when a radio button is selected.
  """

  property: str
  """
  Read `value.property` on a `RadioButtonGroup` instance. The annotated type is `str`.
  """

  index: int
  """
  Read `value.index` on a `RadioButtonGroup` instance. The annotated type is `int`.
  """

  def add(self, name: str, x: int, y: int, w: int, h: int, text: str, value: str | None=None) -> None:
    """
    Add a radio button named *name* to the group, at the coordinates *x*, *y*, *width*, *height*, and with the label *text*. If *value* is `None`, it defaults to *name*.
    """
    ...

class Dialog:
  """
  Return a new `Dialog` object. An entry in the `Dialog` table is made, with the specified coordinates, dialog attributes, title, name of the first, default, and cancel controls.
  """

  db: _Database
  """
  Read `value.db` on a `Dialog` instance. The annotated type is `_Database`.
  """

  name: str
  """
  Read `value.name` on a `Dialog` instance. The annotated type is `str`.
  """

  x: int
  """
  Read `value.x` on a `Dialog` instance. The annotated type is `int`.
  """

  y: int
  """
  Read `value.y` on a `Dialog` instance. The annotated type is `int`.
  """

  w: int
  """
  Read `value.w` on a `Dialog` instance. The annotated type is `int`.
  """

  h: int
  """
  Read `value.h` on a `Dialog` instance. The annotated type is `int`.
  """

  def control(self, name: str, type: str, x: int, y: int, w: int, h: int, attr: int, prop: str | None, text: str | None, next: str | None, help: str | None) -> Control:
    """
    Return a new `Control` object. An entry in the `Control` table is made with the specified parameters.
    """
    ...

  def text(self, name: str, x: int, y: int, w: int, h: int, attr: int, text: str | None) -> Control:
    """
    Returns `self.control(name, 'Text', x, y, w, h, attr, None, text, None, None)`.
    """
    ...

  def bitmap(self, name: str, x: int, y: int, w: int, h: int, text: str | None) -> Control:
    """
    Returns `self.control(name, 'Bitmap', x, y, w, h, 1, None, text, None, None)`.
    """
    ...

  def line(self, name: str, x: int, y: int, w: int, h: int) -> Control:
    """
    Returns `self.control(name, 'Line', x, y, w, h, 1, None, None, None, None)`.
    """
    ...

  def pushbutton(self, name: str, x: int, y: int, w: int, h: int, attr: int, text: str | None, next: str | None) -> Control:
    """
    Returns `self.control(name, 'PushButton', x, y, w, h, attr, None, text, next, None)`.
    """
    ...

  def radiogroup(self, name: str, x: int, y: int, w: int, h: int, attr: int, prop: str | None, text: str | None, next: str | None) -> RadioButtonGroup:
    """
    Add and return a `RadioButtonGroup` control.
    """
    ...

  def checkbox(self, name: str, x: int, y: int, w: int, h: int, attr: int, prop: str | None, text: str | None, next: str | None) -> Control:
    """
    Returns `self.control(name, 'CheckBox', x, y, w, h, attr, prop, text, next, None)`.
    """
    ...

class MSIError(Exception):
  """
  Use `msilib.MSIError` in annotations or in `isinstance(value, msilib.MSIError)` for runtime classes. Base types: `Exception`.
  """

def UuidCreate() -> str:
  """
  Call `msilib.UuidCreate()`. The annotated result is `str`.
  """
  ...

def FCICreate(cabname: str, files: list[tuple[str, str]], /) -> None:
  """
  Call `msilib.FCICreate(cabname, files)`. The operation returns no value.
  """
  ...

def OpenDatabase(path: str, persist: int, /) -> _Database:
  """
  Call `msilib.OpenDatabase(path, persist)`. The annotated result is `_Database`.
  """
  ...

def CreateRecord(count: int, /) -> _Record:
  """
  Call `msilib.CreateRecord(count)`. The annotated result is `_Record`.
  """
  ...

MSICOLINFO_NAMES: int
"""
Reference `msilib.MSICOLINFO_NAMES` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSICOLINFO_NAMES')` on other platforms.
"""

MSICOLINFO_TYPES: int
"""
Reference `msilib.MSICOLINFO_TYPES` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSICOLINFO_TYPES')` on other platforms.
"""

MSIDBOPEN_CREATE: int
"""
Reference `msilib.MSIDBOPEN_CREATE` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSIDBOPEN_CREATE')` on other platforms.
"""

MSIDBOPEN_CREATEDIRECT: int
"""
Reference `msilib.MSIDBOPEN_CREATEDIRECT` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSIDBOPEN_CREATEDIRECT')` on other platforms.
"""

MSIDBOPEN_DIRECT: int
"""
Reference `msilib.MSIDBOPEN_DIRECT` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSIDBOPEN_DIRECT')` on other platforms.
"""

MSIDBOPEN_PATCHFILE: int
"""
Reference `msilib.MSIDBOPEN_PATCHFILE` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSIDBOPEN_PATCHFILE')` on other platforms.
"""

MSIDBOPEN_READONLY: int
"""
Reference `msilib.MSIDBOPEN_READONLY` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSIDBOPEN_READONLY')` on other platforms.
"""

MSIDBOPEN_TRANSACT: int
"""
Reference `msilib.MSIDBOPEN_TRANSACT` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSIDBOPEN_TRANSACT')` on other platforms.
"""

MSIMODIFY_ASSIGN: int
"""
Reference `msilib.MSIMODIFY_ASSIGN` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSIMODIFY_ASSIGN')` on other platforms.
"""

MSIMODIFY_DELETE: int
"""
Reference `msilib.MSIMODIFY_DELETE` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSIMODIFY_DELETE')` on other platforms.
"""

MSIMODIFY_INSERT: int
"""
Reference `msilib.MSIMODIFY_INSERT` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSIMODIFY_INSERT')` on other platforms.
"""

MSIMODIFY_INSERT_TEMPORARY: int
"""
Reference `msilib.MSIMODIFY_INSERT_TEMPORARY` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSIMODIFY_INSERT_TEMPORARY')` on other platforms.
"""

MSIMODIFY_MERGE: int
"""
Reference `msilib.MSIMODIFY_MERGE` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSIMODIFY_MERGE')` on other platforms.
"""

MSIMODIFY_REFRESH: int
"""
Reference `msilib.MSIMODIFY_REFRESH` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSIMODIFY_REFRESH')` on other platforms.
"""

MSIMODIFY_REPLACE: int
"""
Reference `msilib.MSIMODIFY_REPLACE` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSIMODIFY_REPLACE')` on other platforms.
"""

MSIMODIFY_SEEK: int
"""
Reference `msilib.MSIMODIFY_SEEK` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSIMODIFY_SEEK')` on other platforms.
"""

MSIMODIFY_UPDATE: int
"""
Reference `msilib.MSIMODIFY_UPDATE` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSIMODIFY_UPDATE')` on other platforms.
"""

MSIMODIFY_VALIDATE: int
"""
Reference `msilib.MSIMODIFY_VALIDATE` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSIMODIFY_VALIDATE')` on other platforms.
"""

MSIMODIFY_VALIDATE_DELETE: int
"""
Reference `msilib.MSIMODIFY_VALIDATE_DELETE` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSIMODIFY_VALIDATE_DELETE')` on other platforms.
"""

MSIMODIFY_VALIDATE_FIELD: int
"""
Reference `msilib.MSIMODIFY_VALIDATE_FIELD` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSIMODIFY_VALIDATE_FIELD')` on other platforms.
"""

MSIMODIFY_VALIDATE_NEW: int
"""
Reference `msilib.MSIMODIFY_VALIDATE_NEW` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'MSIMODIFY_VALIDATE_NEW')` on other platforms.
"""

PID_APPNAME: int
"""
Reference `msilib.PID_APPNAME` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'PID_APPNAME')` on other platforms.
"""

PID_AUTHOR: int
"""
Reference `msilib.PID_AUTHOR` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'PID_AUTHOR')` on other platforms.
"""

PID_CHARCOUNT: int
"""
Reference `msilib.PID_CHARCOUNT` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'PID_CHARCOUNT')` on other platforms.
"""

PID_CODEPAGE: int
"""
Reference `msilib.PID_CODEPAGE` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'PID_CODEPAGE')` on other platforms.
"""

PID_COMMENTS: int
"""
Reference `msilib.PID_COMMENTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'PID_COMMENTS')` on other platforms.
"""

PID_CREATE_DTM: int
"""
Reference `msilib.PID_CREATE_DTM` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'PID_CREATE_DTM')` on other platforms.
"""

PID_KEYWORDS: int
"""
Reference `msilib.PID_KEYWORDS` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'PID_KEYWORDS')` on other platforms.
"""

PID_LASTAUTHOR: int
"""
Reference `msilib.PID_LASTAUTHOR` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'PID_LASTAUTHOR')` on other platforms.
"""

PID_LASTPRINTED: int
"""
Reference `msilib.PID_LASTPRINTED` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'PID_LASTPRINTED')` on other platforms.
"""

PID_LASTSAVE_DTM: int
"""
Reference `msilib.PID_LASTSAVE_DTM` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'PID_LASTSAVE_DTM')` on other platforms.
"""

PID_PAGECOUNT: int
"""
Reference `msilib.PID_PAGECOUNT` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'PID_PAGECOUNT')` on other platforms.
"""

PID_REVNUMBER: int
"""
Reference `msilib.PID_REVNUMBER` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'PID_REVNUMBER')` on other platforms.
"""

PID_SECURITY: int
"""
Reference `msilib.PID_SECURITY` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'PID_SECURITY')` on other platforms.
"""

PID_SUBJECT: int
"""
Reference `msilib.PID_SUBJECT` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'PID_SUBJECT')` on other platforms.
"""

PID_TEMPLATE: int
"""
Reference `msilib.PID_TEMPLATE` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'PID_TEMPLATE')` on other platforms.
"""

PID_TITLE: int
"""
Reference `msilib.PID_TITLE` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'PID_TITLE')` on other platforms.
"""

PID_WORDCOUNT: int
"""
Reference `msilib.PID_WORDCOUNT` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib, 'PID_WORDCOUNT')` on other platforms.
"""
