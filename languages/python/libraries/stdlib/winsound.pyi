"""
Sound-playing interface for Windows.
"""

SND_APPLICATION: int
"""
Declared as `SND_APPLICATION = 128`. Use the symbolic name because values can differ between platforms or releases.
"""

SND_FILENAME: int
"""
Declared as `SND_FILENAME = 131072`. Use the symbolic name because values can differ between platforms or releases.
"""

SND_ALIAS: int
"""
Declared as `SND_ALIAS = 65536`. Use the symbolic name because values can differ between platforms or releases.
"""

SND_LOOP: int
"""
Declared as `SND_LOOP = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

SND_MEMORY: int
"""
Declared as `SND_MEMORY = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

SND_PURGE: int
"""
Declared as `SND_PURGE = 64`. Use the symbolic name because values can differ between platforms or releases.
"""

SND_ASYNC: int
"""
Declared as `SND_ASYNC = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

SND_NODEFAULT: int
"""
Declared as `SND_NODEFAULT = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

SND_NOSTOP: int
"""
Declared as `SND_NOSTOP = 16`. Use the symbolic name because values can differ between platforms or releases.
"""

SND_NOWAIT: int
"""
Declared as `SND_NOWAIT = 8192`. Use the symbolic name because values can differ between platforms or releases.
"""

SND_SENTRY: int
"""
Declared as `SND_SENTRY = 524288`. Use the symbolic name because values can differ between platforms or releases.
"""

SND_SYNC: int
"""
Declared as `SND_SYNC = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

SND_SYSTEM: int
"""
Declared as `SND_SYSTEM = 2097152`. Use the symbolic name because values can differ between platforms or releases.
"""

MB_ICONASTERISK: int
"""
Declared as `MB_ICONASTERISK = 64`. Use the symbolic name because values can differ between platforms or releases.
"""

MB_ICONEXCLAMATION: int
"""
Declared as `MB_ICONEXCLAMATION = 48`. Use the symbolic name because values can differ between platforms or releases.
"""

MB_ICONHAND: int
"""
Declared as `MB_ICONHAND = 16`. Use the symbolic name because values can differ between platforms or releases.
"""

MB_ICONQUESTION: int
"""
Declared as `MB_ICONQUESTION = 32`. Use the symbolic name because values can differ between platforms or releases.
"""

MB_OK: int
"""
Declared as `MB_OK = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

MB_ICONERROR: int
"""
Declared as `MB_ICONERROR = 16`. Use the symbolic name because values can differ between platforms or releases.
"""

MB_ICONINFORMATION: int
"""
Declared as `MB_ICONINFORMATION = 64`. Use the symbolic name because values can differ between platforms or releases.
"""

MB_ICONSTOP: int
"""
Declared as `MB_ICONSTOP = 16`. Use the symbolic name because values can differ between platforms or releases.
"""

MB_ICONWARNING: int
"""
Declared as `MB_ICONWARNING = 48`. Use the symbolic name because values can differ between platforms or releases.
"""

def Beep(frequency: int, duration: int) -> None:
  """
  Beep the PC's speaker. The *frequency* parameter specifies frequency, in hertz, of the sound, and must be in the range 37 through 32,767. The *duration* parameter specifies the number of milliseconds the sound should last.  If the system is not able to beep the speaker, `RuntimeError` is raised.
  """
  ...

def PlaySound(sound: ReadableBuffer | None, flags: Literal[4]) -> None:
  """
  Call the underlying `!PlaySound` function from the Platform API.  The *sound* parameter may be a filename, a system sound alias, audio data as a
  """
  ...

def PlaySound(sound: str | ReadableBuffer | None, flags: int) -> None:
  """
  Call the underlying `!PlaySound` function from the Platform API.  The *sound* parameter may be a filename, a system sound alias, audio data as a
  """
  ...

def MessageBeep(type: int=0) -> None:
  """
  Call the underlying `!MessageBeep` function from the Platform API.  This plays a sound as specified in the registry.  The *type* argument specifies which sound to play; possible values are `-1`, `MB_ICONASTERISK`, `MB_ICONEXCLAMATION`, `MB_ICONHAND`, `MB_ICONQUESTION`, and `MB_OK`, all described below.  The value `-1` produces a "simple beep"; this is the final fallback if a sound cannot be played otherwise.  If the system indicates an error, `RuntimeError` is raised.
  """
  ...
