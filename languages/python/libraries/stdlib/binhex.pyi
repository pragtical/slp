"""
Import `binhex` for binhex support. Its public interface includes `Error`, `FInfo`, `getfileinfo` and `openrsrc`.
"""

class Error(Exception):
  """
  Reports error conditions in `binhex`. Catch it as `Exception` to handle related failures together.
  """

REASONABLY_LARGE: int
"""
Declared as `REASONABLY_LARGE = 32768`. Use the symbolic name because values can differ between platforms or releases.
"""

LINELEN: int
"""
Declared as `LINELEN = 64`. Use the symbolic name because values can differ between platforms or releases.
"""

RUNCHAR: Any
"""
Declared as `RUNCHAR = b'\x90'`. Use the symbolic name because values can differ between platforms or releases.
"""

class FInfo:
  """
  Represents f info in `binhex`. Refer to it as `binhex.FInfo` in annotations and type checks.
  """

  Type: str
  """
  Read `value.Type` on a `FInfo` instance. The annotated type is `str`.
  """

  Creator: str
  """
  Read `value.Creator` on a `FInfo` instance. The annotated type is `str`.
  """

  Flags: int
  """
  Read `value.Flags` on a `FInfo` instance. The annotated type is `int`.
  """

def getfileinfo(name: str) -> _FileInfoTuple:
  """
  Getfileinfo for `binhex`. Call `binhex.getfileinfo(name)`.
  """
  ...

class openrsrc:
  """
  Represents openrsrc in `binhex`. Use `read`, `write` and `close` to work with an instance.
  """

  def read(self, *args: Any) -> bytes:
    """
    Read data from the input configured on `openrsrc`.
    """
    ...

  def write(self, *args: Any) -> None:
    """
    Send data to the output configured on `openrsrc`.
    """
    ...

  def close(self) -> None:
    """
    Finish using `openrsrc` and release the resources associated with this instance.
    """
    ...

class BinHex:
  """
  Represents bin hex in `binhex`. Use `write`, `close_data`, `write_rsrc` and `close` to work with an instance.
  """

  def write(self, data: SizedBuffer) -> None:
    """
    Send data to the output configured on `BinHex`.
    """
    ...

  def close_data(self) -> None:
    """
    Close data using `BinHex`. Use `binhex.BinHex.close_data` from `binhex`.
    """
    ...

  def write_rsrc(self, data: SizedBuffer) -> None:
    """
    Write rsrc for `BinHex`.
    """
    ...

  def close(self) -> None:
    """
    Finish using `BinHex` and release the resources associated with this instance.
    """
    ...

def binhex(inp: str, out: str) -> None:
  """
  Binhex for `binhex`. Call `binhex.binhex(inp, out)`.
  """
  ...

class HexBin:
  """
  Represents hex bin in `binhex`. Use `read`, `close_data`, `read_rsrc` and `close` to work with an instance.
  """

  def read(self, *n: int) -> bytes:
    """
    Read data from the input configured on `HexBin`.
    """
    ...

  def close_data(self) -> None:
    """
    Close data using `HexBin`. Use `binhex.HexBin.close_data` from `binhex`.
    """
    ...

  def read_rsrc(self, *n: int) -> bytes:
    """
    Read rsrc from `HexBin`.
    """
    ...

  def close(self) -> None:
    """
    Finish using `HexBin` and release the resources associated with this instance.
    """
    ...

def hexbin(inp: str, out: str) -> None:
  """
  Hexbin for `binhex`. Call `binhex.hexbin(inp, out)`.
  """
  ...
