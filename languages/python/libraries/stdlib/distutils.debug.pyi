"""
Import `distutils.debug` to access `DEBUG`.
"""

DEBUG: str | None
"""
Reference `distutils.debug.DEBUG` by name instead of assuming a particular numeric value. Check availability with `hasattr(distutils.debug, 'DEBUG')` on other platforms.
"""
