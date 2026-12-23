"""
CSV parsing and writing.
"""

class Dialect:
  """
  Describe a CSV dialect.
  """

  delimiter: str
  """
  A one-character string used to separate fields.  It defaults to `','`.
  """

  quotechar: str | None
  """
  Read `value.quotechar` on a `Dialect` instance. Handle `None` before using the value.
  """

  escapechar: str | None
  """
  Read `value.escapechar` on a `Dialect` instance. Handle `None` before using the value.
  """

  doublequote: bool
  """
  Controls how instances of *quotechar* appearing inside a field should themselves be quoted.  When `True`, the character is doubled. When
  """

  skipinitialspace: bool
  """
  When `True`, spaces immediately following the *delimiter* are ignored. The default is `False`.  When combining `delimiter=' '` with `skipinitialspace=True`, unquoted empty fields are not allowed.
  """

  lineterminator: str
  """
  Read `value.lineterminator` on a `Dialect` instance. The annotated type is `str`.
  """

  quoting: _QuotingType
  """
  Read `value.quoting` on a `Dialect` instance. The annotated type is `_QuotingType`.
  """

  strict: bool
  """
  When `True`, raise exception `Error` on bad CSV input. The default is `False`.
  """

class excel(Dialect):
  """
  Describe the usual properties of Excel-generated CSV files.
  """

class excel_tab(excel):
  """
  Describe the usual properties of Excel-generated TAB-delimited files.
  """

class unix_dialect(Dialect):
  """
  Describe the usual properties of Unix-generated CSV files.
  """

class DictReader:
  """
  Create an object that operates like a regular reader but maps the information in each row to a `dict` whose keys are given by the optional *fieldnames* parameter.
  """

  fieldnames: Sequence[_T] | None
  """
  If not passed as a parameter when creating the object, this attribute is initialized upon first access or when the first record is read from the file.
  """

  restkey: _T | None
  """
  Read `value.restkey` on a `DictReader` instance. Handle `None` before using the value.
  """

  restval: str | Any | None
  """
  Read `value.restval` on a `DictReader` instance. Handle `None` before using the value.
  """

  reader: Reader
  """
  Read `value.reader` on a `DictReader` instance. The annotated type is `Reader`.
  """

  dialect: _DialectLike
  """
  Read `value.dialect` on a `DictReader` instance. The annotated type is `_DialectLike`.
  """

  line_num: int
  """
  Read `value.line_num` on a `DictReader` instance. The annotated type is `int`.
  """

class DictWriter:
  """
  Create an object which operates like a regular writer but maps dictionaries onto output rows.  The *fieldnames* parameter is a sequence of keys that identify the order in which values in the dictionary passed to the `csvwriter.writerow` method are written to file *f*.  The optional *restval* parameter specifies the value to be written if the dictionary is missing a key in *fieldnames*.
  """

  fieldnames: Collection[_T]
  """
  Read `value.fieldnames` on a `DictWriter` instance. The annotated type is `Collection[_T]`.
  """

  restval: Any | None
  """
  Read `value.restval` on a `DictWriter` instance. Handle `None` before using the value.
  """

  extrasaction: Literal['raise', 'ignore']
  """
  Read `value.extrasaction` on a `DictWriter` instance. The annotated type is `Literal['raise', 'ignore']`.
  """

  writer: Writer
  """
  Read `value.writer` on a `DictWriter` instance. The annotated type is `Writer`.
  """

  def writeheader(self) -> Any:
    """
    Write a row with the field names (as specified in the constructor) to the writer's file object, formatted according to the current dialect. Return the return value of the `csvwriter.writerow` call used internally.
    """
    ...

  def writerow(self, rowdict: Mapping[_T, Any]) -> Any:
    """
    Returns `self.writer.writerow(self._dict_to_list(rowdict))`.
    """
    ...

  def writerows(self, rowdicts: Iterable[Mapping[_T, Any]]) -> None:
    """
    Returns `self.writer.writerows(map(self._dict_to_list, rowdicts))`.
    """
    ...

class Sniffer:
  """
  "Sniffs" the format of a CSV file (i.e. delimiter, quotechar) Returns a Dialect object.
  """

  preferred: list[str]
  """
  Read `value.preferred` on a `Sniffer` instance. The annotated type is `list[str]`.
  """

  def sniff(self, sample: str, delimiters: str | None=None) -> type[Dialect]:
    """
    Returns a dialect (or None) corresponding to the sample
    """
    ...

  def has_header(self, sample: str) -> bool:
    """
    Analyze the sample text (presumed to be in CSV format) and return
    """
    ...

QUOTE_ALL: int
"""
Declared as `QUOTE_ALL = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

QUOTE_MINIMAL: int
"""
Declared as `QUOTE_MINIMAL = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

QUOTE_NONE: int
"""
Declared as `QUOTE_NONE = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

QUOTE_NONNUMERIC: int
"""
Declared as `QUOTE_NONNUMERIC = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

class Error(Exception):
  """
  Raised by any of the functions when an error is detected.
  """

def field_size_limit(new_limit: int=...) -> int:
  """
  Returns the current maximum field size allowed by the parser. If *new_limit* is given, this becomes the new limit.
  """
  ...

def get_dialect(name: str) -> Dialect:
  """
  Return the dialect associated with *name*.  An `Error` is raised if *name* is not a registered dialect name.  This function returns an immutable
  """
  ...

def list_dialects() -> list[str]:
  """
  Return the names of all registered dialects.
  """
  ...

def reader(iterable: Iterable[str], /, dialect: _DialectLike='excel', *, delimiter: str=',', quotechar: str | None='"', escapechar: str | None=None, doublequote: bool=True, skipinitialspace: bool=False, lineterminator: str='\r\n', quoting: _QuotingType=0, strict: bool=False) -> Reader:
  """
  Return a reader object that will process lines from the given *csvfile*.  A csvfile must be an iterable of strings, each in the reader's defined csv format. A csvfile is most commonly a file-like object or list. If *csvfile* is a file object, it should be opened with `newline=''`. [1]_  An optional *dialect* parameter can be given which is used to define a set of parameters specific to a particular CSV dialect.
  """
  ...

def register_dialect(name: str, /, dialect: type[Dialect | csv.Dialect] | str='excel', *, delimiter: str=',', quotechar: str | None='"', escapechar: str | None=None, doublequote: bool=True, skipinitialspace: bool=False, lineterminator: str='\r\n', quoting: _QuotingType=0, strict: bool=False) -> None:
  """
  Associate *dialect* with *name*.  *name* must be a string. The dialect can be specified either by passing a sub-class of `Dialect`, or by *fmtparams* keyword arguments, or both, with keyword arguments overriding parameters of the dialect. For full details about dialects and formatting parameters, see section `csv-fmt-params`.
  """
  ...

def unregister_dialect(name: str) -> None:
  """
  Delete the dialect associated with *name* from the dialect registry.  An
  """
  ...

def writer(fileobj: SupportsWrite[str], /, dialect: _DialectLike='excel', *, delimiter: str=',', quotechar: str | None='"', escapechar: str | None=None, doublequote: bool=True, skipinitialspace: bool=False, lineterminator: str='\r\n', quoting: _QuotingType=0, strict: bool=False) -> Writer:
  """
  Return a writer object responsible for converting the user's data into delimited strings on the given file-like object.  *csvfile* can be any object with a
  """
  ...

QUOTE_NOTNULL: int
"""
Declared as `QUOTE_NOTNULL = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

QUOTE_STRINGS: int
"""
Declared as `QUOTE_STRINGS = 4`. Use the symbolic name because values can differ between platforms or releases.
"""
