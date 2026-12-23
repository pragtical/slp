"""
A pure Python implementation of import.
"""

def import_module(name: str, package: str | None=None) -> ModuleType:
  """
  Import a module.
  """
  ...

def find_loader(name: str, path: str | None=None) -> Loader | None:
  """
  Return the loader for the specified module.
  """
  ...

def invalidate_caches() -> None:
  """
  Call the invalidate_caches() method on all meta path finders stored in sys.meta_path (where implemented).
  """
  ...

def reload(module: ModuleType) -> ModuleType:
  """
  Reload the module and return it.
  """
  ...
