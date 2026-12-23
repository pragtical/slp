"""
Removed in Python 3.13. Wrapper to the POSIX crypt library call and associated functionality.
"""

METHOD_CRYPT: _Method
"""
Reference `crypt.METHOD_CRYPT` by name instead of assuming a particular numeric value. Check availability with `hasattr(crypt, 'METHOD_CRYPT')` on other platforms.
"""

METHOD_MD5: _Method
"""
Reference `crypt.METHOD_MD5` by name instead of assuming a particular numeric value. Check availability with `hasattr(crypt, 'METHOD_MD5')` on other platforms.
"""

METHOD_SHA256: _Method
"""
Reference `crypt.METHOD_SHA256` by name instead of assuming a particular numeric value. Check availability with `hasattr(crypt, 'METHOD_SHA256')` on other platforms.
"""

METHOD_SHA512: _Method
"""
Reference `crypt.METHOD_SHA512` by name instead of assuming a particular numeric value. Check availability with `hasattr(crypt, 'METHOD_SHA512')` on other platforms.
"""

METHOD_BLOWFISH: _Method
"""
Reference `crypt.METHOD_BLOWFISH` by name instead of assuming a particular numeric value. Check availability with `hasattr(crypt, 'METHOD_BLOWFISH')` on other platforms.
"""

methods: list[_Method]
"""
Access `crypt.methods` as a `list[_Method]` value after importing `crypt`.
"""

def mksalt(method: _Method | None=None, *, rounds: int | None=None) -> str:
  """
  Generate a salt for the specified method.
  """
  ...

def crypt(word: str, salt: str | _Method | None=None) -> str:
  """
  Return a string representing the one-way hash of a password, with a salt prepended.
  """
  ...
