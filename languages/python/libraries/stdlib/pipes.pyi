"""
Removed in Python 3.13. Conversion pipeline templates.
"""

class Template:
  """
  Class representing a pipeline template.
  """

  def reset(self) -> None:
    """
    t.reset() restores a pipeline template to its initial state.
    """
    ...

  def clone(self) -> Template:
    """
    t.clone() returns a new pipeline template with identical initial state as the current one.
    """
    ...

  def debug(self, flag: bool) -> None:
    """
    t.debug(flag) turns debugging on or off.
    """
    ...

  def append(self, cmd: str, kind: str) -> None:
    """
    t.append(cmd, kind) adds a new step at the end.
    """
    ...

  def prepend(self, cmd: str, kind: str) -> None:
    """
    t.prepend(cmd, kind) adds a new step at the front.
    """
    ...

  def open(self, file: str, rw: str) -> os._wrap_close:
    """
    t.open(file, rw) returns a pipe or file object open for reading or writing; the file is the other end of the pipeline.
    """
    ...

  def copy(self, infile: str, outfile: str) -> int:
    """
    Returns `os.system(self.makepipeline(infile, outfile))`.
    """
    ...

def quote(s: str) -> str:
  """
  Quote for `pipes`. Call `pipes.quote(s)`.
  """
  ...
