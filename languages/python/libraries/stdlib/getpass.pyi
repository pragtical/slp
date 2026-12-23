"""
Utilities to get a password and/or the current user name.
"""

def getpass(prompt: str='Password: ', stream: TextIO | None=None, *, echo_char: str | None=None) -> str:
  """
  Prompt the user for a password without echoing.  The user is prompted using the string *prompt*, which defaults to `'Password: '`.  On Unix, the prompt is written to the file-like object *stream* using the replace error handler if needed.  *stream* defaults to the controlling terminal (`/dev/tty`) or if that is unavailable to `sys.stderr` (this argument is ignored on Windows).
  """
  ...

def getpass(prompt: str='Password: ', stream: TextIO | None=None) -> str:
  """
  Prompt the user for a password without echoing.  The user is prompted using the string *prompt*, which defaults to `'Password: '`.  On Unix, the prompt is written to the file-like object *stream* using the replace error handler if needed.  *stream* defaults to the controlling terminal (`/dev/tty`) or if that is unavailable to `sys.stderr` (this argument is ignored on Windows).
  """
  ...

def getuser() -> str:
  """
  Get the username from the environment or password database.
  """
  ...

class GetPassWarning(UserWarning):
  """
  A `UserWarning` subclass issued when password input may be echoed.
  """
