"""
Import `dbm.sqlite3` for sqlite3 support. Its public interface includes `error` and `open`.
"""

BUILD_TABLE: LiteralString
"""
Reference `dbm.sqlite3.BUILD_TABLE` by name instead of assuming a particular numeric value. Check availability with `hasattr(dbm.sqlite3, 'BUILD_TABLE')` on other platforms.
"""

GET_SIZE: LiteralString
"""
Reference `dbm.sqlite3.GET_SIZE` by name instead of assuming a particular numeric value. Check availability with `hasattr(dbm.sqlite3, 'GET_SIZE')` on other platforms.
"""

LOOKUP_KEY: LiteralString
"""
Reference `dbm.sqlite3.LOOKUP_KEY` by name instead of assuming a particular numeric value. Check availability with `hasattr(dbm.sqlite3, 'LOOKUP_KEY')` on other platforms.
"""

STORE_KV: LiteralString
"""
Reference `dbm.sqlite3.STORE_KV` by name instead of assuming a particular numeric value. Check availability with `hasattr(dbm.sqlite3, 'STORE_KV')` on other platforms.
"""

DELETE_KEY: LiteralString
"""
Reference `dbm.sqlite3.DELETE_KEY` by name instead of assuming a particular numeric value. Check availability with `hasattr(dbm.sqlite3, 'DELETE_KEY')` on other platforms.
"""

ITER_KEYS: LiteralString
"""
Reference `dbm.sqlite3.ITER_KEYS` by name instead of assuming a particular numeric value. Check availability with `hasattr(dbm.sqlite3, 'ITER_KEYS')` on other platforms.
"""

REORGANIZE: LiteralString
"""
Reference `dbm.sqlite3.REORGANIZE` by name instead of assuming a particular numeric value. Check availability with `hasattr(dbm.sqlite3, 'REORGANIZE')` on other platforms.
"""

class error(OSError):
  """
  Extends `OSError` for error. Refer to it as `dbm.sqlite3.error` in annotations and type checks.
  """

def open(filename: StrOrBytesPath, /, flag: Literal['r', 'w', 'c', 'n']='r', mode: int=438) -> _Database:
  """
  Open a dbm.sqlite3 database and return the dbm object.
  """
  ...
