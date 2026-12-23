"""
Utilities to help work with fonts in Tkinter.
"""

NORMAL: str
"""
Declared as `NORMAL = 'normal'`. Use the symbolic name because values can differ between platforms or releases.
"""

ROMAN: str
"""
Declared as `ROMAN = 'roman'`. Use the symbolic name because values can differ between platforms or releases.
"""

BOLD: str
"""
Declared as `BOLD = 'bold'`. Use the symbolic name because values can differ between platforms or releases.
"""

ITALIC: str
"""
Declared as `ITALIC = 'italic'`. Use the symbolic name because values can differ between platforms or releases.
"""

class Font:
  """
  Represents a named font.
  """

  name: str
  """
  Read `value.name` on a `Font` instance. The annotated type is `str`.
  """

  delete_font: bool
  """
  Read `value.delete_font` on a `Font` instance. The annotated type is `bool`.
  """

  counter: ClassVar[itertools.count[int]]
  """
  Class attribute. Access it on the class with `tkinter.font.Font.counter`.
  """

  def cget(self, option: Literal['family']) -> str:
    """
    Get font attribute
    """
    ...

  def cget(self, option: Literal['size']) -> int:
    """
    Get font attribute
    """
    ...

  def cget(self, option: Literal['weight']) -> Literal['normal', 'bold']:
    """
    Get font attribute
    """
    ...

  def cget(self, option: Literal['slant']) -> Literal['roman', 'italic']:
    """
    Get font attribute
    """
    ...

  def cget(self, option: Literal['underline', 'overstrike']) -> bool:
    """
    Get font attribute
    """
    ...

  def cget(self, option: str) -> Any:
    """
    Get font attribute
    """
    ...

  def actual(self, option: Literal['family'], displayof: tkinter.Misc | None=None) -> str:
    """
    Return actual font attributes
    """
    ...

  def actual(self, option: Literal['size'], displayof: tkinter.Misc | None=None) -> int:
    """
    Return actual font attributes
    """
    ...

  def actual(self, option: Literal['weight'], displayof: tkinter.Misc | None=None) -> Literal['normal', 'bold']:
    """
    Return actual font attributes
    """
    ...

  def actual(self, option: Literal['slant'], displayof: tkinter.Misc | None=None) -> Literal['roman', 'italic']:
    """
    Return actual font attributes
    """
    ...

  def actual(self, option: Literal['underline', 'overstrike'], displayof: tkinter.Misc | None=None) -> bool:
    """
    Return actual font attributes
    """
    ...

  def actual(self, option: None, displayof: tkinter.Misc | None=None) -> _FontDict:
    """
    Return actual font attributes
    """
    ...

  def actual(self, *, displayof: tkinter.Misc | None=None) -> _FontDict:
    """
    Return actual font attributes
    """
    ...

  def config(self, *, family: str=..., size: int=..., weight: Literal['normal', 'bold']=..., slant: Literal['roman', 'italic']=..., underline: bool=..., overstrike: bool=...) -> _FontDict | None:
    """
    Modify font attributes
    """
    ...

  configure: config
  """
  Declared as `configure = config`.
  """

  def copy(self) -> Font:
    """
    Return a distinct copy of the current font
    """
    ...

  def metrics(self, option: Literal['ascent', 'descent', 'linespace'], /, *, displayof: tkinter.Misc | None=...) -> int:
    """
    Return font metrics.
    """
    ...

  def metrics(self, option: Literal['fixed'], /, *, displayof: tkinter.Misc | None=...) -> bool:
    """
    Return font metrics.
    """
    ...

  def metrics(self, *, displayof: tkinter.Misc | None=...) -> _MetricsDict:
    """
    Return font metrics.
    """
    ...

  def measure(self, text: str, displayof: tkinter.Misc | None=None) -> int:
    """
    Return text width
    """
    ...

def families(root: tkinter.Misc | None=None, displayof: tkinter.Misc | None=None) -> tuple[str, ...]:
  """
  Get font families (as a tuple)
  """
  ...

def names(root: tkinter.Misc | None=None) -> tuple[str, ...]:
  """
  Get names of defined fonts (as a tuple)
  """
  ...

def nametofont(name: str, root: tkinter.Misc | None=None) -> Font:
  """
  Given the name of a tk named font, returns a Font representation.
  """
  ...
