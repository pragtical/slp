"""
Terminal utilities.
"""

IFLAG: int
"""
Declared as `IFLAG = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

OFLAG: int
"""
Declared as `OFLAG = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

CFLAG: int
"""
Declared as `CFLAG = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

LFLAG: int
"""
Declared as `LFLAG = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

ISPEED: int
"""
Declared as `ISPEED = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

OSPEED: int
"""
Declared as `OSPEED = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

CC: int
"""
Declared as `CC = 6`. Use the symbolic name because values can differ between platforms or releases.
"""

def setraw(fd: _FD, when: int=2) -> _ModeSetterReturn:
  """
  Put terminal into raw mode.
  """
  ...

def setcbreak(fd: _FD, when: int=2) -> _ModeSetterReturn:
  """
  Put terminal into cbreak mode.
  """
  ...

def cfmakeraw(mode: termios._Attr) -> None:
  """
  Make termios mode raw.
  """
  ...

def cfmakecbreak(mode: termios._Attr) -> None:
  """
  Make termios mode cbreak.
  """
  ...
