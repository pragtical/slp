"""
Removed in Python 3.13. Routines to help recognizing sound files.
"""

class SndHeaders(NamedTuple):
  """
  Extends `NamedTuple` for snd headers. Returned by `sndhdr.what()` and `sndhdr.whathdr()`.
  """

  filetype: str
  """
  Read `value.filetype` on a `SndHeaders` instance. The annotated type is `str`.
  """

  framerate: int
  """
  Read `value.framerate` on a `SndHeaders` instance. The annotated type is `int`.
  """

  nchannels: int
  """
  Read `value.nchannels` on a `SndHeaders` instance. The annotated type is `int`.
  """

  nframes: int
  """
  Read `value.nframes` on a `SndHeaders` instance. The annotated type is `int`.
  """

  sampwidth: int | str
  """
  Read `value.sampwidth` on a `SndHeaders` instance. The annotated type is `int | str`.
  """

def what(filename: StrOrBytesPath) -> SndHeaders | None:
  """
  Guess the type of a sound file.
  """
  ...

def whathdr(filename: StrOrBytesPath) -> SndHeaders | None:
  """
  Recognize sound headers.
  """
  ...
