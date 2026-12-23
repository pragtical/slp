"""
zipimport provides support for importing Python modules from Zip archives.
"""

class ZipImportError(ImportError):
  """
  Exception raised by zipimporter objects. It's a subclass of `ImportError`, so it can be caught as `ImportError`, too.
  """

class zipimporter:
  """
  Create a new zipimporter instance. *archivepath* must be a path to a ZIP file, or to a specific path within a ZIP file.  For example, an *archivepath* of `foo/bar.zip/lib` will look for modules in the `lib` directory inside the ZIP file `foo/bar.zip` (provided that it exists).
  """

  archive: str
  """
  The file name of the importer's associated ZIP file, without a possible subpath.
  """

  prefix: str
  """
  The subpath within the ZIP file where modules are searched.  This is the empty string for zipimporter objects which point to the root of the ZIP file.
  """

  def find_loader(self, fullname: str, path: str | None=None) -> tuple[zipimporter | None, list[str]]:
    """
    Search for a module specified by 'fullname'. 'fullname' must be the fully qualified (dotted) module name. It returns the zipimporter instance itself if the module was found, a string containing the full path name if it's possibly a portion of a namespace package, or None otherwise. The optional 'path' argument is ignored -- it's there for compatibility with the importer protocol.
    """
    ...

  def find_module(self, fullname: str, path: str | None=None) -> zipimporter | None:
    """
    Search for a module specified by 'fullname'. 'fullname' must be the fully qualified (dotted) module name. It returns the zipimporter instance itself if the module was found, or None if it wasn't. The optional 'path' argument is ignored -- it's there for compatibility with the importer protocol.
    """
    ...

  def get_code(self, fullname: str) -> CodeType:
    """
    Return the code object for the specified module. Raise ZipImportError if the module couldn't be imported.
    """
    ...

  def get_data(self, pathname: str) -> bytes:
    """
    Return the data associated with 'pathname'. Raise OSError if the file wasn't found.
    """
    ...

  def get_filename(self, fullname: str) -> str:
    """
    Return the filename for the specified module or raise ZipImportError if it couldn't be imported.
    """
    ...

  def get_resource_reader(self, fullname: str) -> ZipReader:
    """
    Return the ResourceReader for a module in a zip file.
    """
    ...

  def get_resource_reader(self, fullname: str) -> ZipReader | None:
    """
    Return the ResourceReader for a module in a zip file.
    """
    ...

  def get_source(self, fullname: str) -> str | None:
    """
    Return the source code for the specified module. Raise ZipImportError if the module couldn't be found, return None if the archive does contain the module, but has no source for it.
    """
    ...

  def is_package(self, fullname: str) -> bool:
    """
    Return True if the module specified by fullname is a package. Raise ZipImportError if the module couldn't be found.
    """
    ...

  def load_module(self, fullname: str) -> ModuleType:
    """
    Load the module specified by 'fullname'. 'fullname' must be the fully qualified (dotted) module name. It returns the imported module, or raises ZipImportError if it could not be imported.
    """
    ...

  def exec_module(self, module: ModuleType) -> None:
    """
    Implementation of `importlib.abc.Loader.exec_module`.
    """
    ...

  def create_module(self, spec: ModuleSpec) -> None:
    """
    Implementation of `importlib.abc.Loader.create_module` that returns
    """
    ...

  def find_spec(self, fullname: str, target: ModuleType | None=None) -> ModuleSpec | None:
    """
    Create a ModuleSpec for the specified module.
    """
    ...

  def invalidate_caches(self) -> None:
    """
    Invalidates the cache of file data of the archive path.
    """
    ...
