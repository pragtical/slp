"""
Guess the MIME type of a file.
"""

def guess_type(url: StrPath, strict: bool=True) -> tuple[str | None, str | None]:
  """
  Guess the type of a file based on its URL.
  """
  ...

def guess_all_extensions(type: str, strict: bool=True) -> list[str]:
  """
  Guess the extensions for a file based on its MIME type.
  """
  ...

def guess_extension(type: str, strict: bool=True) -> str | None:
  """
  Guess the extension for a file based on its MIME type.
  """
  ...

def init(files: Iterable[StrPath] | None=None) -> None:
  """
  Initialize the internal data structures.  If given, *files* must be a sequence of file names which should be used to augment the default type map.  If omitted, the file names to use are taken from `knownfiles`; on Windows, the current registry settings are loaded.  Each file named in *files* or
  """
  ...

def read_mime_types(file: StrPath) -> dict[str, str] | None:
  """
  Load the type map given in the file named by *file*, if it exists.  *file* must be a string specifying the name of the file to read.  The type map is returned as a dictionary mapping file extensions, including the leading dot (`'.'`), to strings of the form `'type/subtype'`.  If the file does not exist or cannot be read, `None` is returned.
  """
  ...

def add_type(type: str, ext: str, strict: bool=True) -> None:
  """
  Add a mapping between a type and an extension.
  """
  ...

def guess_file_type(path: StrPath, *, strict: bool=True) -> tuple[str | None, str | None]:
  """
  Guess the type of a file based on its path.
  """
  ...

inited: bool
"""
Flag indicating whether or not the global data structures have been initialized. This is set to `True` by `init`.
"""

knownfiles: list[StrPath]
"""
Access `mimetypes.knownfiles` as a `list[StrPath]` value after importing `mimetypes`.
"""

suffix_map: dict[str, str]
"""
Dictionary mapping suffixes to suffixes.  This is used to allow recognition of encoded files for which the encoding and the type are indicated by the same extension.  For example, the `.tgz` extension is mapped to `.tar.gz` to allow the encoding and type to be recognized separately.
"""

encodings_map: dict[str, str]
"""
Dictionary mapping filename extensions to encoding types.
"""

types_map: dict[str, str]
"""
Dictionary mapping filename extensions to MIME types.
"""

common_types: dict[str, str]
"""
Dictionary mapping filename extensions to non-standard, but commonly found MIME types.
"""

class MimeTypes:
  """
  MIME-types datastore.
  """

  suffix_map: dict[str, str]
  """
  Dictionary mapping suffixes to suffixes.  This is used to allow recognition of encoded files for which the encoding and the type are indicated by the same extension.  For example, the `.tgz` extension is mapped to `.tar.gz` to allow the encoding and type to be recognized separately. This is initialized with some predefined values.
  """

  encodings_map: dict[str, str]
  """
  Dictionary mapping filename extensions to encoding types. This is initialized with some predefined values.
  """

  types_map: tuple[dict[str, str], dict[str, str]]
  """
  Tuple containing two dictionaries, mapping filename extensions to MIME types: the first dictionary is for the non-standards types and the second one is for the standard types. They are initialized with some predefined values and MIME type information loaded from files specified by the *filenames* argument.
  """

  types_map_inv: tuple[dict[str, str], dict[str, str]]
  """
  Tuple containing two dictionaries, mapping MIME types to a list of filename extensions: the first dictionary is for the non-standards types and the second one is for the standard types. They are initialized with some predefined values and MIME type information loaded from files specified by the *filenames* argument.
  """

  def add_type(self, type: str, ext: str, strict: bool=True) -> None:
    """
    Add a mapping between a type and an extension.
    """
    ...

  def guess_extension(self, type: str, strict: bool=True) -> str | None:
    """
    Guess the extension for a file based on its MIME type.
    """
    ...

  def guess_type(self, url: StrPath, strict: bool=True) -> tuple[str | None, str | None]:
    """
    Guess the type of a file which is either a URL or a path-like object.
    """
    ...

  def guess_all_extensions(self, type: str, strict: bool=True) -> list[str]:
    """
    Guess the extensions for a file based on its MIME type.
    """
    ...

  def read(self, filename: StrPath, strict: bool=True) -> None:
    """
    Read a single mime.types-format file, specified by pathname.
    """
    ...

  def readfp(self, fp: IO[str], strict: bool=True) -> None:
    """
    Read a single mime.types-format file.
    """
    ...

  def read_windows_registry(self, strict: bool=True) -> None:
    """
    Load the MIME types database from Windows registry.
    """
    ...

  def guess_file_type(self, path: StrPath, *, strict: bool=True) -> tuple[str | None, str | None]:
    """
    Guess the type of a file based on its path.
    """
    ...
