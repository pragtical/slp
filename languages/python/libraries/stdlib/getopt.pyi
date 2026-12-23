"""
Parser for command line options.
"""

def getopt(args: _SliceableT[_StrSequenceT_co], shortopts: str, longopts: Iterable[str] | str=[]) -> tuple[list[tuple[str, str]], _StrSequenceT_co]:
  """
  Parses command line options and parameter list. args is the argument list to be parsed, without the leading reference to the running program. Typically, this means "sys.argv[1:]".
  """
  ...

def gnu_getopt(args: Sequence[str], shortopts: str, longopts: Iterable[str] | str=[]) -> tuple[list[tuple[str, str]], list[str]]:
  """
  This function works like getopt(), except that GNU style scanning mode is used by default. This means that option and non-option arguments may be intermixed. The getopt() function stops processing options as soon as a non-option argument is encountered.
  """
  ...

class GetoptError(Exception):
  """
  This is raised when an unrecognized option is found in the argument list or when an option requiring an argument is given none. The argument to the exception is a string indicating the cause of the error.  For long options, an argument given to an option which does not require one will also cause this exception to be raised.  The attributes `!msg` and `!opt` give the error message and related option; if there is no specific option to which the exception relates,
  """

  msg: str
  """
  Read `value.msg` on a `GetoptError` instance. The annotated type is `str`.
  """

  opt: str
  """
  Read `value.opt` on a `GetoptError` instance. The annotated type is `str`.
  """

error: GetoptError
"""
Declared as `error = GetoptError`.
"""
