"""
Constants and membership tests for ASCII characters
"""

NUL: Any
"""
Declared as `NUL = 0x00`. Use the symbolic name because values can differ between platforms or releases.
"""

SOH: Any
"""
Declared as `SOH = 0x01`. Use the symbolic name because values can differ between platforms or releases.
"""

STX: Any
"""
Declared as `STX = 0x02`. Use the symbolic name because values can differ between platforms or releases.
"""

ETX: Any
"""
Declared as `ETX = 0x03`. Use the symbolic name because values can differ between platforms or releases.
"""

EOT: Any
"""
Declared as `EOT = 0x04`. Use the symbolic name because values can differ between platforms or releases.
"""

ENQ: Any
"""
Declared as `ENQ = 0x05`. Use the symbolic name because values can differ between platforms or releases.
"""

ACK: Any
"""
Declared as `ACK = 0x06`. Use the symbolic name because values can differ between platforms or releases.
"""

BEL: Any
"""
Declared as `BEL = 0x07`. Use the symbolic name because values can differ between platforms or releases.
"""

BS: Any
"""
Declared as `BS = 0x08`. Use the symbolic name because values can differ between platforms or releases.
"""

TAB: Any
"""
Declared as `TAB = 0x09`. Use the symbolic name because values can differ between platforms or releases.
"""

HT: Any
"""
Declared as `HT = 0x09`. Use the symbolic name because values can differ between platforms or releases.
"""

LF: Any
"""
Declared as `LF = 0x0A`. Use the symbolic name because values can differ between platforms or releases.
"""

NL: Any
"""
Declared as `NL = 0x0A`. Use the symbolic name because values can differ between platforms or releases.
"""

VT: Any
"""
Declared as `VT = 0x0B`. Use the symbolic name because values can differ between platforms or releases.
"""

FF: Any
"""
Declared as `FF = 0x0C`. Use the symbolic name because values can differ between platforms or releases.
"""

CR: Any
"""
Declared as `CR = 0x0D`. Use the symbolic name because values can differ between platforms or releases.
"""

SO: Any
"""
Declared as `SO = 0x0E`. Use the symbolic name because values can differ between platforms or releases.
"""

SI: Any
"""
Declared as `SI = 0x0F`. Use the symbolic name because values can differ between platforms or releases.
"""

DLE: Any
"""
Declared as `DLE = 0x10`. Use the symbolic name because values can differ between platforms or releases.
"""

DC1: Any
"""
Declared as `DC1 = 0x11`. Use the symbolic name because values can differ between platforms or releases.
"""

DC2: Any
"""
Declared as `DC2 = 0x12`. Use the symbolic name because values can differ between platforms or releases.
"""

DC3: Any
"""
Declared as `DC3 = 0x13`. Use the symbolic name because values can differ between platforms or releases.
"""

DC4: Any
"""
Declared as `DC4 = 0x14`. Use the symbolic name because values can differ between platforms or releases.
"""

NAK: Any
"""
Declared as `NAK = 0x15`. Use the symbolic name because values can differ between platforms or releases.
"""

SYN: Any
"""
Declared as `SYN = 0x16`. Use the symbolic name because values can differ between platforms or releases.
"""

ETB: Any
"""
Declared as `ETB = 0x17`. Use the symbolic name because values can differ between platforms or releases.
"""

CAN: Any
"""
Declared as `CAN = 0x18`. Use the symbolic name because values can differ between platforms or releases.
"""

EM: Any
"""
Declared as `EM = 0x19`. Use the symbolic name because values can differ between platforms or releases.
"""

SUB: Any
"""
Declared as `SUB = 0x1A`. Use the symbolic name because values can differ between platforms or releases.
"""

ESC: Any
"""
Declared as `ESC = 0x1B`. Use the symbolic name because values can differ between platforms or releases.
"""

FS: Any
"""
Declared as `FS = 0x1C`. Use the symbolic name because values can differ between platforms or releases.
"""

GS: Any
"""
Declared as `GS = 0x1D`. Use the symbolic name because values can differ between platforms or releases.
"""

RS: Any
"""
Declared as `RS = 0x1E`. Use the symbolic name because values can differ between platforms or releases.
"""

US: Any
"""
Declared as `US = 0x1F`. Use the symbolic name because values can differ between platforms or releases.
"""

SP: Any
"""
Declared as `SP = 0x20`. Use the symbolic name because values can differ between platforms or releases.
"""

DEL: Any
"""
Declared as `DEL = 0x7F`. Use the symbolic name because values can differ between platforms or releases.
"""

controlnames: list[int]
"""
A 33-element string array that contains the ASCII mnemonics for the thirty-two ASCII control characters from 0 (NUL) to 0x1f (US), in order, plus the mnemonic `SP` for the space character.
"""

def isalnum(c: str | int) -> bool:
  """
  Checks for an ASCII alphanumeric character; it is equivalent to `isalpha(c) or isdigit(c)`.
  """
  ...

def isalpha(c: str | int) -> bool:
  """
  Checks for an ASCII alphabetic character; it is equivalent to `isupper(c) or islower(c)`.
  """
  ...

def isascii(c: str | int) -> bool:
  """
  Checks for a character value that fits in the 7-bit ASCII set.
  """
  ...

def isblank(c: str | int) -> bool:
  """
  Checks for an ASCII blank character; space or horizontal tab.
  """
  ...

def iscntrl(c: str | int) -> bool:
  """
  Checks for an ASCII control character (in the range 0x00 to 0x1f or 0x7f).
  """
  ...

def isdigit(c: str | int) -> bool:
  """
  Checks for an ASCII decimal digit, `'0'` through `'9'`.  This is equivalent to `c in string.digits`.
  """
  ...

def isgraph(c: str | int) -> bool:
  """
  Checks for any ASCII printable character except space.
  """
  ...

def islower(c: str | int) -> bool:
  """
  Checks for an ASCII lower-case character.
  """
  ...

def isprint(c: str | int) -> bool:
  """
  Checks for any ASCII printable character including space.
  """
  ...

def ispunct(c: str | int) -> bool:
  """
  Checks for any ASCII printable character which is not a space or an alphanumeric character.
  """
  ...

def isspace(c: str | int) -> bool:
  """
  Checks for ASCII white-space characters; space, line feed, carriage return, form feed, horizontal tab, vertical tab.
  """
  ...

def isupper(c: str | int) -> bool:
  """
  Checks for an ASCII uppercase letter.
  """
  ...

def isxdigit(c: str | int) -> bool:
  """
  Checks for an ASCII hexadecimal digit.  This is equivalent to `c in string.hexdigits`.
  """
  ...

def isctrl(c: str | int) -> bool:
  """
  Checks for an ASCII control character (ordinal values 0 to 31).  Unlike
  """
  ...

def ismeta(c: str | int) -> bool:
  """
  Checks for a non-ASCII character (ordinal values 0x80 and above).
  """
  ...

def ascii(c: _CharT) -> _CharT:
  """
  Return the ASCII value corresponding to the low 7 bits of *c*.
  """
  ...

def ctrl(c: _CharT) -> _CharT:
  """
  Return the control character corresponding to the given character (the character bit value is bitwise-anded with 0x1f).
  """
  ...

def alt(c: _CharT) -> _CharT:
  """
  Return the 8-bit character corresponding to the given ASCII character (the character bit value is bitwise-ored with 0x80).
  """
  ...

def unctrl(c: str | int) -> str:
  """
  Return a string representation of the ASCII character *c*.  If *c* is printable, this string is the character itself.  If the character is a control character (0x00--0x1f) the string consists of a caret (`'^'`) followed by the corresponding uppercase letter. If the character is an ASCII delete (0x7f) the string is `'^?'`.  If the character has its meta bit (0x80) set, the meta bit is stripped, the preceding rules applied, and `'!'` prepended to the result.
  """
  ...
