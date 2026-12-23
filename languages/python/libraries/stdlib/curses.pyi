"""
The main package for curses support for Python. Normally used by importing the package, and perhaps a particular module inside it.
"""

LINES: int
"""
The height of the screen, that is, the number of lines. It is defined only after the call to `initscr`. Updated by `update_lines_cols`, `resizeterm` and
"""

COLS: int
"""
The width of the screen, that is, the number of columns. It is defined only after the call to `initscr`. Updated by `update_lines_cols`, `resizeterm` and
"""

COLORS: int
"""
The maximum number of colors the terminal can support. It is defined only after the call to `start_color`.
"""

COLOR_PAIRS: int
"""
The maximum number of color pairs the terminal can support. It is defined only after the call to `start_color`.
"""

def wrapper(func: Callable[Concatenate[window, _P], _T], /, *arg: _P.args, **kwds: _P.kwargs) -> _T:
  """
  Wrapper function that initializes curses and calls another function, restoring normal keyboard/screen behavior on error. The callable object 'func' is then passed the main window 'stdscr' as its first argument, followed by any other arguments passed to wrapper().
  """
  ...

ACS_BBSS: int
"""
Reference `curses.ACS_BBSS` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_BBSS')` on other platforms.
"""

ACS_BLOCK: int
"""
Reference `curses.ACS_BLOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_BLOCK')` on other platforms.
"""

ACS_BOARD: int
"""
Reference `curses.ACS_BOARD` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_BOARD')` on other platforms.
"""

ACS_BSBS: int
"""
Reference `curses.ACS_BSBS` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_BSBS')` on other platforms.
"""

ACS_BSSB: int
"""
Reference `curses.ACS_BSSB` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_BSSB')` on other platforms.
"""

ACS_BSSS: int
"""
Reference `curses.ACS_BSSS` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_BSSS')` on other platforms.
"""

ACS_BTEE: int
"""
Reference `curses.ACS_BTEE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_BTEE')` on other platforms.
"""

ACS_BULLET: int
"""
Reference `curses.ACS_BULLET` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_BULLET')` on other platforms.
"""

ACS_CKBOARD: int
"""
Reference `curses.ACS_CKBOARD` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_CKBOARD')` on other platforms.
"""

ACS_DARROW: int
"""
Reference `curses.ACS_DARROW` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_DARROW')` on other platforms.
"""

ACS_DEGREE: int
"""
Reference `curses.ACS_DEGREE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_DEGREE')` on other platforms.
"""

ACS_DIAMOND: int
"""
Reference `curses.ACS_DIAMOND` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_DIAMOND')` on other platforms.
"""

ACS_GEQUAL: int
"""
Reference `curses.ACS_GEQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_GEQUAL')` on other platforms.
"""

ACS_HLINE: int
"""
Reference `curses.ACS_HLINE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_HLINE')` on other platforms.
"""

ACS_LANTERN: int
"""
Reference `curses.ACS_LANTERN` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_LANTERN')` on other platforms.
"""

ACS_LARROW: int
"""
Reference `curses.ACS_LARROW` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_LARROW')` on other platforms.
"""

ACS_LEQUAL: int
"""
Reference `curses.ACS_LEQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_LEQUAL')` on other platforms.
"""

ACS_LLCORNER: int
"""
Reference `curses.ACS_LLCORNER` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_LLCORNER')` on other platforms.
"""

ACS_LRCORNER: int
"""
Reference `curses.ACS_LRCORNER` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_LRCORNER')` on other platforms.
"""

ACS_LTEE: int
"""
Reference `curses.ACS_LTEE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_LTEE')` on other platforms.
"""

ACS_NEQUAL: int
"""
Reference `curses.ACS_NEQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_NEQUAL')` on other platforms.
"""

ACS_PI: int
"""
Reference `curses.ACS_PI` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_PI')` on other platforms.
"""

ACS_PLMINUS: int
"""
Reference `curses.ACS_PLMINUS` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_PLMINUS')` on other platforms.
"""

ACS_PLUS: int
"""
Reference `curses.ACS_PLUS` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_PLUS')` on other platforms.
"""

ACS_RARROW: int
"""
Reference `curses.ACS_RARROW` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_RARROW')` on other platforms.
"""

ACS_RTEE: int
"""
Reference `curses.ACS_RTEE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_RTEE')` on other platforms.
"""

ACS_S1: int
"""
Reference `curses.ACS_S1` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_S1')` on other platforms.
"""

ACS_S3: int
"""
Reference `curses.ACS_S3` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_S3')` on other platforms.
"""

ACS_S7: int
"""
Reference `curses.ACS_S7` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_S7')` on other platforms.
"""

ACS_S9: int
"""
Reference `curses.ACS_S9` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_S9')` on other platforms.
"""

ACS_SBBS: int
"""
Reference `curses.ACS_SBBS` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_SBBS')` on other platforms.
"""

ACS_SBSB: int
"""
Reference `curses.ACS_SBSB` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_SBSB')` on other platforms.
"""

ACS_SBSS: int
"""
Reference `curses.ACS_SBSS` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_SBSS')` on other platforms.
"""

ACS_SSBB: int
"""
Reference `curses.ACS_SSBB` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_SSBB')` on other platforms.
"""

ACS_SSBS: int
"""
Reference `curses.ACS_SSBS` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_SSBS')` on other platforms.
"""

ACS_SSSB: int
"""
Reference `curses.ACS_SSSB` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_SSSB')` on other platforms.
"""

ACS_SSSS: int
"""
Reference `curses.ACS_SSSS` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_SSSS')` on other platforms.
"""

ACS_STERLING: int
"""
Reference `curses.ACS_STERLING` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_STERLING')` on other platforms.
"""

ACS_TTEE: int
"""
Reference `curses.ACS_TTEE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_TTEE')` on other platforms.
"""

ACS_UARROW: int
"""
Reference `curses.ACS_UARROW` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_UARROW')` on other platforms.
"""

ACS_ULCORNER: int
"""
Reference `curses.ACS_ULCORNER` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_ULCORNER')` on other platforms.
"""

ACS_URCORNER: int
"""
Reference `curses.ACS_URCORNER` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_URCORNER')` on other platforms.
"""

ACS_VLINE: int
"""
Reference `curses.ACS_VLINE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ACS_VLINE')` on other platforms.
"""

ALL_MOUSE_EVENTS: int
"""
Reference `curses.ALL_MOUSE_EVENTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'ALL_MOUSE_EVENTS')` on other platforms.
"""

A_ALTCHARSET: int
"""
Reference `curses.A_ALTCHARSET` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_ALTCHARSET')` on other platforms.
"""

A_ATTRIBUTES: int
"""
Reference `curses.A_ATTRIBUTES` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_ATTRIBUTES')` on other platforms.
"""

A_BLINK: int
"""
Reference `curses.A_BLINK` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_BLINK')` on other platforms.
"""

A_BOLD: int
"""
Reference `curses.A_BOLD` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_BOLD')` on other platforms.
"""

A_CHARTEXT: int
"""
Reference `curses.A_CHARTEXT` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_CHARTEXT')` on other platforms.
"""

A_COLOR: int
"""
Reference `curses.A_COLOR` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_COLOR')` on other platforms.
"""

A_DIM: int
"""
Reference `curses.A_DIM` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_DIM')` on other platforms.
"""

A_HORIZONTAL: int
"""
Reference `curses.A_HORIZONTAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_HORIZONTAL')` on other platforms.
"""

A_INVIS: int
"""
Reference `curses.A_INVIS` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_INVIS')` on other platforms.
"""

A_ITALIC: int
"""
Reference `curses.A_ITALIC` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_ITALIC')` on other platforms.
"""

A_LEFT: int
"""
Reference `curses.A_LEFT` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_LEFT')` on other platforms.
"""

A_LOW: int
"""
Reference `curses.A_LOW` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_LOW')` on other platforms.
"""

A_NORMAL: int
"""
Reference `curses.A_NORMAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_NORMAL')` on other platforms.
"""

A_PROTECT: int
"""
Reference `curses.A_PROTECT` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_PROTECT')` on other platforms.
"""

A_REVERSE: int
"""
Reference `curses.A_REVERSE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_REVERSE')` on other platforms.
"""

A_RIGHT: int
"""
Reference `curses.A_RIGHT` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_RIGHT')` on other platforms.
"""

A_STANDOUT: int
"""
Reference `curses.A_STANDOUT` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_STANDOUT')` on other platforms.
"""

A_TOP: int
"""
Reference `curses.A_TOP` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_TOP')` on other platforms.
"""

A_UNDERLINE: int
"""
Reference `curses.A_UNDERLINE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_UNDERLINE')` on other platforms.
"""

A_VERTICAL: int
"""
Reference `curses.A_VERTICAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'A_VERTICAL')` on other platforms.
"""

BUTTON1_CLICKED: int
"""
Reference `curses.BUTTON1_CLICKED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON1_CLICKED')` on other platforms.
"""

BUTTON1_DOUBLE_CLICKED: int
"""
Reference `curses.BUTTON1_DOUBLE_CLICKED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON1_DOUBLE_CLICKED')` on other platforms.
"""

BUTTON1_PRESSED: int
"""
Reference `curses.BUTTON1_PRESSED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON1_PRESSED')` on other platforms.
"""

BUTTON1_RELEASED: int
"""
Reference `curses.BUTTON1_RELEASED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON1_RELEASED')` on other platforms.
"""

BUTTON1_TRIPLE_CLICKED: int
"""
Reference `curses.BUTTON1_TRIPLE_CLICKED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON1_TRIPLE_CLICKED')` on other platforms.
"""

BUTTON2_CLICKED: int
"""
Reference `curses.BUTTON2_CLICKED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON2_CLICKED')` on other platforms.
"""

BUTTON2_DOUBLE_CLICKED: int
"""
Reference `curses.BUTTON2_DOUBLE_CLICKED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON2_DOUBLE_CLICKED')` on other platforms.
"""

BUTTON2_PRESSED: int
"""
Reference `curses.BUTTON2_PRESSED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON2_PRESSED')` on other platforms.
"""

BUTTON2_RELEASED: int
"""
Reference `curses.BUTTON2_RELEASED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON2_RELEASED')` on other platforms.
"""

BUTTON2_TRIPLE_CLICKED: int
"""
Reference `curses.BUTTON2_TRIPLE_CLICKED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON2_TRIPLE_CLICKED')` on other platforms.
"""

BUTTON3_CLICKED: int
"""
Reference `curses.BUTTON3_CLICKED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON3_CLICKED')` on other platforms.
"""

BUTTON3_DOUBLE_CLICKED: int
"""
Reference `curses.BUTTON3_DOUBLE_CLICKED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON3_DOUBLE_CLICKED')` on other platforms.
"""

BUTTON3_PRESSED: int
"""
Reference `curses.BUTTON3_PRESSED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON3_PRESSED')` on other platforms.
"""

BUTTON3_RELEASED: int
"""
Reference `curses.BUTTON3_RELEASED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON3_RELEASED')` on other platforms.
"""

BUTTON3_TRIPLE_CLICKED: int
"""
Reference `curses.BUTTON3_TRIPLE_CLICKED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON3_TRIPLE_CLICKED')` on other platforms.
"""

BUTTON4_CLICKED: int
"""
Reference `curses.BUTTON4_CLICKED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON4_CLICKED')` on other platforms.
"""

BUTTON4_DOUBLE_CLICKED: int
"""
Reference `curses.BUTTON4_DOUBLE_CLICKED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON4_DOUBLE_CLICKED')` on other platforms.
"""

BUTTON4_PRESSED: int
"""
Reference `curses.BUTTON4_PRESSED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON4_PRESSED')` on other platforms.
"""

BUTTON4_RELEASED: int
"""
Reference `curses.BUTTON4_RELEASED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON4_RELEASED')` on other platforms.
"""

BUTTON4_TRIPLE_CLICKED: int
"""
Reference `curses.BUTTON4_TRIPLE_CLICKED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON4_TRIPLE_CLICKED')` on other platforms.
"""

BUTTON5_PRESSED: int
"""
Reference `curses.BUTTON5_PRESSED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON5_PRESSED')` on other platforms.
"""

BUTTON5_RELEASED: int
"""
Reference `curses.BUTTON5_RELEASED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON5_RELEASED')` on other platforms.
"""

BUTTON5_CLICKED: int
"""
Reference `curses.BUTTON5_CLICKED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON5_CLICKED')` on other platforms.
"""

BUTTON5_DOUBLE_CLICKED: int
"""
Reference `curses.BUTTON5_DOUBLE_CLICKED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON5_DOUBLE_CLICKED')` on other platforms.
"""

BUTTON5_TRIPLE_CLICKED: int
"""
Reference `curses.BUTTON5_TRIPLE_CLICKED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON5_TRIPLE_CLICKED')` on other platforms.
"""

BUTTON_ALT: int
"""
Reference `curses.BUTTON_ALT` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON_ALT')` on other platforms.
"""

BUTTON_CTRL: int
"""
Reference `curses.BUTTON_CTRL` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON_CTRL')` on other platforms.
"""

BUTTON_SHIFT: int
"""
Reference `curses.BUTTON_SHIFT` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'BUTTON_SHIFT')` on other platforms.
"""

COLOR_BLACK: int
"""
Reference `curses.COLOR_BLACK` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'COLOR_BLACK')` on other platforms.
"""

COLOR_BLUE: int
"""
Reference `curses.COLOR_BLUE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'COLOR_BLUE')` on other platforms.
"""

COLOR_CYAN: int
"""
Reference `curses.COLOR_CYAN` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'COLOR_CYAN')` on other platforms.
"""

COLOR_GREEN: int
"""
Reference `curses.COLOR_GREEN` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'COLOR_GREEN')` on other platforms.
"""

COLOR_MAGENTA: int
"""
Reference `curses.COLOR_MAGENTA` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'COLOR_MAGENTA')` on other platforms.
"""

COLOR_RED: int
"""
Reference `curses.COLOR_RED` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'COLOR_RED')` on other platforms.
"""

COLOR_WHITE: int
"""
Reference `curses.COLOR_WHITE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'COLOR_WHITE')` on other platforms.
"""

COLOR_YELLOW: int
"""
Reference `curses.COLOR_YELLOW` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'COLOR_YELLOW')` on other platforms.
"""

ERR: int
"""
Some curses routines  that  return  an integer, such as `window.getch`, return
"""

KEY_A1: int
"""
Reference `curses.KEY_A1` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_A1')` on other platforms.
"""

KEY_A3: int
"""
Reference `curses.KEY_A3` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_A3')` on other platforms.
"""

KEY_B2: int
"""
Reference `curses.KEY_B2` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_B2')` on other platforms.
"""

KEY_BACKSPACE: int
"""
Reference `curses.KEY_BACKSPACE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_BACKSPACE')` on other platforms.
"""

KEY_BEG: int
"""
Reference `curses.KEY_BEG` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_BEG')` on other platforms.
"""

KEY_BREAK: int
"""
Reference `curses.KEY_BREAK` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_BREAK')` on other platforms.
"""

KEY_BTAB: int
"""
Reference `curses.KEY_BTAB` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_BTAB')` on other platforms.
"""

KEY_C1: int
"""
Reference `curses.KEY_C1` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_C1')` on other platforms.
"""

KEY_C3: int
"""
Reference `curses.KEY_C3` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_C3')` on other platforms.
"""

KEY_CANCEL: int
"""
Reference `curses.KEY_CANCEL` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_CANCEL')` on other platforms.
"""

KEY_CATAB: int
"""
Reference `curses.KEY_CATAB` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_CATAB')` on other platforms.
"""

KEY_CLEAR: int
"""
Reference `curses.KEY_CLEAR` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_CLEAR')` on other platforms.
"""

KEY_CLOSE: int
"""
Reference `curses.KEY_CLOSE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_CLOSE')` on other platforms.
"""

KEY_COMMAND: int
"""
Reference `curses.KEY_COMMAND` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_COMMAND')` on other platforms.
"""

KEY_COPY: int
"""
Reference `curses.KEY_COPY` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_COPY')` on other platforms.
"""

KEY_CREATE: int
"""
Reference `curses.KEY_CREATE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_CREATE')` on other platforms.
"""

KEY_CTAB: int
"""
Reference `curses.KEY_CTAB` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_CTAB')` on other platforms.
"""

KEY_DC: int
"""
Reference `curses.KEY_DC` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_DC')` on other platforms.
"""

KEY_DL: int
"""
Reference `curses.KEY_DL` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_DL')` on other platforms.
"""

KEY_DOWN: int
"""
Reference `curses.KEY_DOWN` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_DOWN')` on other platforms.
"""

KEY_EIC: int
"""
Reference `curses.KEY_EIC` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_EIC')` on other platforms.
"""

KEY_END: int
"""
Reference `curses.KEY_END` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_END')` on other platforms.
"""

KEY_ENTER: int
"""
Reference `curses.KEY_ENTER` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_ENTER')` on other platforms.
"""

KEY_EOL: int
"""
Reference `curses.KEY_EOL` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_EOL')` on other platforms.
"""

KEY_EOS: int
"""
Reference `curses.KEY_EOS` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_EOS')` on other platforms.
"""

KEY_EXIT: int
"""
Reference `curses.KEY_EXIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_EXIT')` on other platforms.
"""

KEY_F0: int
"""
Reference `curses.KEY_F0` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F0')` on other platforms.
"""

KEY_F1: int
"""
Reference `curses.KEY_F1` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F1')` on other platforms.
"""

KEY_F10: int
"""
Reference `curses.KEY_F10` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F10')` on other platforms.
"""

KEY_F11: int
"""
Reference `curses.KEY_F11` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F11')` on other platforms.
"""

KEY_F12: int
"""
Reference `curses.KEY_F12` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F12')` on other platforms.
"""

KEY_F13: int
"""
Reference `curses.KEY_F13` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F13')` on other platforms.
"""

KEY_F14: int
"""
Reference `curses.KEY_F14` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F14')` on other platforms.
"""

KEY_F15: int
"""
Reference `curses.KEY_F15` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F15')` on other platforms.
"""

KEY_F16: int
"""
Reference `curses.KEY_F16` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F16')` on other platforms.
"""

KEY_F17: int
"""
Reference `curses.KEY_F17` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F17')` on other platforms.
"""

KEY_F18: int
"""
Reference `curses.KEY_F18` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F18')` on other platforms.
"""

KEY_F19: int
"""
Reference `curses.KEY_F19` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F19')` on other platforms.
"""

KEY_F2: int
"""
Reference `curses.KEY_F2` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F2')` on other platforms.
"""

KEY_F20: int
"""
Reference `curses.KEY_F20` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F20')` on other platforms.
"""

KEY_F21: int
"""
Reference `curses.KEY_F21` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F21')` on other platforms.
"""

KEY_F22: int
"""
Reference `curses.KEY_F22` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F22')` on other platforms.
"""

KEY_F23: int
"""
Reference `curses.KEY_F23` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F23')` on other platforms.
"""

KEY_F24: int
"""
Reference `curses.KEY_F24` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F24')` on other platforms.
"""

KEY_F25: int
"""
Reference `curses.KEY_F25` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F25')` on other platforms.
"""

KEY_F26: int
"""
Reference `curses.KEY_F26` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F26')` on other platforms.
"""

KEY_F27: int
"""
Reference `curses.KEY_F27` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F27')` on other platforms.
"""

KEY_F28: int
"""
Reference `curses.KEY_F28` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F28')` on other platforms.
"""

KEY_F29: int
"""
Reference `curses.KEY_F29` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F29')` on other platforms.
"""

KEY_F3: int
"""
Reference `curses.KEY_F3` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F3')` on other platforms.
"""

KEY_F30: int
"""
Reference `curses.KEY_F30` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F30')` on other platforms.
"""

KEY_F31: int
"""
Reference `curses.KEY_F31` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F31')` on other platforms.
"""

KEY_F32: int
"""
Reference `curses.KEY_F32` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F32')` on other platforms.
"""

KEY_F33: int
"""
Reference `curses.KEY_F33` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F33')` on other platforms.
"""

KEY_F34: int
"""
Reference `curses.KEY_F34` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F34')` on other platforms.
"""

KEY_F35: int
"""
Reference `curses.KEY_F35` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F35')` on other platforms.
"""

KEY_F36: int
"""
Reference `curses.KEY_F36` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F36')` on other platforms.
"""

KEY_F37: int
"""
Reference `curses.KEY_F37` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F37')` on other platforms.
"""

KEY_F38: int
"""
Reference `curses.KEY_F38` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F38')` on other platforms.
"""

KEY_F39: int
"""
Reference `curses.KEY_F39` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F39')` on other platforms.
"""

KEY_F4: int
"""
Reference `curses.KEY_F4` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F4')` on other platforms.
"""

KEY_F40: int
"""
Reference `curses.KEY_F40` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F40')` on other platforms.
"""

KEY_F41: int
"""
Reference `curses.KEY_F41` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F41')` on other platforms.
"""

KEY_F42: int
"""
Reference `curses.KEY_F42` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F42')` on other platforms.
"""

KEY_F43: int
"""
Reference `curses.KEY_F43` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F43')` on other platforms.
"""

KEY_F44: int
"""
Reference `curses.KEY_F44` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F44')` on other platforms.
"""

KEY_F45: int
"""
Reference `curses.KEY_F45` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F45')` on other platforms.
"""

KEY_F46: int
"""
Reference `curses.KEY_F46` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F46')` on other platforms.
"""

KEY_F47: int
"""
Reference `curses.KEY_F47` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F47')` on other platforms.
"""

KEY_F48: int
"""
Reference `curses.KEY_F48` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F48')` on other platforms.
"""

KEY_F49: int
"""
Reference `curses.KEY_F49` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F49')` on other platforms.
"""

KEY_F5: int
"""
Reference `curses.KEY_F5` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F5')` on other platforms.
"""

KEY_F50: int
"""
Reference `curses.KEY_F50` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F50')` on other platforms.
"""

KEY_F51: int
"""
Reference `curses.KEY_F51` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F51')` on other platforms.
"""

KEY_F52: int
"""
Reference `curses.KEY_F52` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F52')` on other platforms.
"""

KEY_F53: int
"""
Reference `curses.KEY_F53` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F53')` on other platforms.
"""

KEY_F54: int
"""
Reference `curses.KEY_F54` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F54')` on other platforms.
"""

KEY_F55: int
"""
Reference `curses.KEY_F55` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F55')` on other platforms.
"""

KEY_F56: int
"""
Reference `curses.KEY_F56` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F56')` on other platforms.
"""

KEY_F57: int
"""
Reference `curses.KEY_F57` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F57')` on other platforms.
"""

KEY_F58: int
"""
Reference `curses.KEY_F58` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F58')` on other platforms.
"""

KEY_F59: int
"""
Reference `curses.KEY_F59` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F59')` on other platforms.
"""

KEY_F6: int
"""
Reference `curses.KEY_F6` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F6')` on other platforms.
"""

KEY_F60: int
"""
Reference `curses.KEY_F60` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F60')` on other platforms.
"""

KEY_F61: int
"""
Reference `curses.KEY_F61` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F61')` on other platforms.
"""

KEY_F62: int
"""
Reference `curses.KEY_F62` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F62')` on other platforms.
"""

KEY_F63: int
"""
Reference `curses.KEY_F63` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F63')` on other platforms.
"""

KEY_F7: int
"""
Reference `curses.KEY_F7` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F7')` on other platforms.
"""

KEY_F8: int
"""
Reference `curses.KEY_F8` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F8')` on other platforms.
"""

KEY_F9: int
"""
Reference `curses.KEY_F9` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_F9')` on other platforms.
"""

KEY_FIND: int
"""
Reference `curses.KEY_FIND` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_FIND')` on other platforms.
"""

KEY_HELP: int
"""
Reference `curses.KEY_HELP` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_HELP')` on other platforms.
"""

KEY_HOME: int
"""
Reference `curses.KEY_HOME` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_HOME')` on other platforms.
"""

KEY_IC: int
"""
Reference `curses.KEY_IC` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_IC')` on other platforms.
"""

KEY_IL: int
"""
Reference `curses.KEY_IL` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_IL')` on other platforms.
"""

KEY_LEFT: int
"""
Reference `curses.KEY_LEFT` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_LEFT')` on other platforms.
"""

KEY_LL: int
"""
Reference `curses.KEY_LL` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_LL')` on other platforms.
"""

KEY_MARK: int
"""
Reference `curses.KEY_MARK` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_MARK')` on other platforms.
"""

KEY_MAX: int
"""
Reference `curses.KEY_MAX` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_MAX')` on other platforms.
"""

KEY_MESSAGE: int
"""
Reference `curses.KEY_MESSAGE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_MESSAGE')` on other platforms.
"""

KEY_MIN: int
"""
Reference `curses.KEY_MIN` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_MIN')` on other platforms.
"""

KEY_MOUSE: int
"""
Reference `curses.KEY_MOUSE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_MOUSE')` on other platforms.
"""

KEY_MOVE: int
"""
Reference `curses.KEY_MOVE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_MOVE')` on other platforms.
"""

KEY_NEXT: int
"""
Reference `curses.KEY_NEXT` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_NEXT')` on other platforms.
"""

KEY_NPAGE: int
"""
Reference `curses.KEY_NPAGE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_NPAGE')` on other platforms.
"""

KEY_OPEN: int
"""
Reference `curses.KEY_OPEN` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_OPEN')` on other platforms.
"""

KEY_OPTIONS: int
"""
Reference `curses.KEY_OPTIONS` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_OPTIONS')` on other platforms.
"""

KEY_PPAGE: int
"""
Reference `curses.KEY_PPAGE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_PPAGE')` on other platforms.
"""

KEY_PREVIOUS: int
"""
Reference `curses.KEY_PREVIOUS` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_PREVIOUS')` on other platforms.
"""

KEY_PRINT: int
"""
Reference `curses.KEY_PRINT` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_PRINT')` on other platforms.
"""

KEY_REDO: int
"""
Reference `curses.KEY_REDO` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_REDO')` on other platforms.
"""

KEY_REFERENCE: int
"""
Reference `curses.KEY_REFERENCE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_REFERENCE')` on other platforms.
"""

KEY_REFRESH: int
"""
Reference `curses.KEY_REFRESH` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_REFRESH')` on other platforms.
"""

KEY_REPLACE: int
"""
Reference `curses.KEY_REPLACE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_REPLACE')` on other platforms.
"""

KEY_RESET: int
"""
Reference `curses.KEY_RESET` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_RESET')` on other platforms.
"""

KEY_RESIZE: int
"""
Reference `curses.KEY_RESIZE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_RESIZE')` on other platforms.
"""

KEY_RESTART: int
"""
Reference `curses.KEY_RESTART` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_RESTART')` on other platforms.
"""

KEY_RESUME: int
"""
Reference `curses.KEY_RESUME` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_RESUME')` on other platforms.
"""

KEY_RIGHT: int
"""
Reference `curses.KEY_RIGHT` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_RIGHT')` on other platforms.
"""

KEY_SAVE: int
"""
Reference `curses.KEY_SAVE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SAVE')` on other platforms.
"""

KEY_SBEG: int
"""
Reference `curses.KEY_SBEG` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SBEG')` on other platforms.
"""

KEY_SCANCEL: int
"""
Reference `curses.KEY_SCANCEL` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SCANCEL')` on other platforms.
"""

KEY_SCOMMAND: int
"""
Reference `curses.KEY_SCOMMAND` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SCOMMAND')` on other platforms.
"""

KEY_SCOPY: int
"""
Reference `curses.KEY_SCOPY` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SCOPY')` on other platforms.
"""

KEY_SCREATE: int
"""
Reference `curses.KEY_SCREATE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SCREATE')` on other platforms.
"""

KEY_SDC: int
"""
Reference `curses.KEY_SDC` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SDC')` on other platforms.
"""

KEY_SDL: int
"""
Reference `curses.KEY_SDL` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SDL')` on other platforms.
"""

KEY_SELECT: int
"""
Reference `curses.KEY_SELECT` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SELECT')` on other platforms.
"""

KEY_SEND: int
"""
Reference `curses.KEY_SEND` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SEND')` on other platforms.
"""

KEY_SEOL: int
"""
Reference `curses.KEY_SEOL` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SEOL')` on other platforms.
"""

KEY_SEXIT: int
"""
Reference `curses.KEY_SEXIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SEXIT')` on other platforms.
"""

KEY_SF: int
"""
Reference `curses.KEY_SF` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SF')` on other platforms.
"""

KEY_SFIND: int
"""
Reference `curses.KEY_SFIND` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SFIND')` on other platforms.
"""

KEY_SHELP: int
"""
Reference `curses.KEY_SHELP` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SHELP')` on other platforms.
"""

KEY_SHOME: int
"""
Reference `curses.KEY_SHOME` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SHOME')` on other platforms.
"""

KEY_SIC: int
"""
Reference `curses.KEY_SIC` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SIC')` on other platforms.
"""

KEY_SLEFT: int
"""
Reference `curses.KEY_SLEFT` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SLEFT')` on other platforms.
"""

KEY_SMESSAGE: int
"""
Reference `curses.KEY_SMESSAGE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SMESSAGE')` on other platforms.
"""

KEY_SMOVE: int
"""
Reference `curses.KEY_SMOVE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SMOVE')` on other platforms.
"""

KEY_SNEXT: int
"""
Reference `curses.KEY_SNEXT` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SNEXT')` on other platforms.
"""

KEY_SOPTIONS: int
"""
Reference `curses.KEY_SOPTIONS` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SOPTIONS')` on other platforms.
"""

KEY_SPREVIOUS: int
"""
Reference `curses.KEY_SPREVIOUS` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SPREVIOUS')` on other platforms.
"""

KEY_SPRINT: int
"""
Reference `curses.KEY_SPRINT` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SPRINT')` on other platforms.
"""

KEY_SR: int
"""
Reference `curses.KEY_SR` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SR')` on other platforms.
"""

KEY_SREDO: int
"""
Reference `curses.KEY_SREDO` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SREDO')` on other platforms.
"""

KEY_SREPLACE: int
"""
Reference `curses.KEY_SREPLACE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SREPLACE')` on other platforms.
"""

KEY_SRESET: int
"""
Reference `curses.KEY_SRESET` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SRESET')` on other platforms.
"""

KEY_SRIGHT: int
"""
Reference `curses.KEY_SRIGHT` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SRIGHT')` on other platforms.
"""

KEY_SRSUME: int
"""
Reference `curses.KEY_SRSUME` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SRSUME')` on other platforms.
"""

KEY_SSAVE: int
"""
Reference `curses.KEY_SSAVE` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SSAVE')` on other platforms.
"""

KEY_SSUSPEND: int
"""
Reference `curses.KEY_SSUSPEND` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SSUSPEND')` on other platforms.
"""

KEY_STAB: int
"""
Reference `curses.KEY_STAB` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_STAB')` on other platforms.
"""

KEY_SUNDO: int
"""
Reference `curses.KEY_SUNDO` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SUNDO')` on other platforms.
"""

KEY_SUSPEND: int
"""
Reference `curses.KEY_SUSPEND` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_SUSPEND')` on other platforms.
"""

KEY_UNDO: int
"""
Reference `curses.KEY_UNDO` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_UNDO')` on other platforms.
"""

KEY_UP: int
"""
Reference `curses.KEY_UP` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'KEY_UP')` on other platforms.
"""

OK: int
"""
Some curses routines  that  return  an integer, such as  `napms`, return
"""

REPORT_MOUSE_POSITION: int
"""
Reference `curses.REPORT_MOUSE_POSITION` by name instead of assuming a particular numeric value. Check availability with `hasattr(curses, 'REPORT_MOUSE_POSITION')` on other platforms.
"""

version: bytes
"""
A bytes object representing the current version of the module.
"""

def baudrate() -> int:
  """
  Return the output speed of the terminal in bits per second.  On software terminal emulators it will have a fixed high value. Included for historical reasons; in former times, it was used to  write output loops for time delays and occasionally to change interfaces depending on the line speed.
  """
  ...

def beep() -> None:
  """
  Emit a short attention sound.
  """
  ...

def can_change_color() -> bool:
  """
  Return `True` or `False`, depending on whether the programmer can change the colors displayed by the terminal.
  """
  ...

def cbreak(flag: bool=True, /) -> None:
  """
  Enter cbreak mode.  In cbreak mode (sometimes called "rare" mode) normal tty line buffering is turned off and characters are available to be read one by one. However, unlike raw mode, special characters (interrupt, quit, suspend, and flow control) retain their effects on the tty driver and calling program.  Calling first `raw` then `cbreak` leaves the terminal in cbreak mode.
  """
  ...

def color_content(color_number: int, /) -> tuple[int, int, int]:
  """
  Return the intensity of the red, green, and blue (RGB) components in the color *color_number*, which must be between `0` and `COLORS - 1`.  Return a 3-tuple, containing the R,G,B values for the given color, which will be between `0` (no component) and `1000` (maximum amount of component).  Raise an exception if the color is not supported.
  """
  ...

def color_pair(pair_number: int, /) -> int:
  """
  Call `curses.color_pair(pair_number)`. The annotated result is `int`.
  """
  ...

def curs_set(visibility: int, /) -> int:
  """
  Set the cursor state.  *visibility* can be set to `0`, `1`, or `2`, for invisible, normal, or very visible.  If the terminal supports the visibility requested, return the previous cursor state; otherwise raise an exception.  On many terminals, the "visible" mode is an underline cursor and the "very visible" mode is a block cursor.
  """
  ...

def def_prog_mode() -> None:
  """
  Save the current terminal mode as the "program" mode, the mode when the running program is using curses.  (Its counterpart is the "shell" mode, for when the program is not in curses.)  Subsequent calls to `reset_prog_mode` will restore this mode.
  """
  ...

def def_shell_mode() -> None:
  """
  Save the current terminal mode as the "shell" mode, the mode when the running program is not using curses.  (Its counterpart is the "program" mode, when the program is using curses capabilities.) Subsequent calls to
  """
  ...

def delay_output(ms: int, /) -> None:
  """
  Insert an *ms* millisecond pause in output.
  """
  ...

def doupdate() -> None:
  """
  Update the physical screen.  The curses library keeps two data structures, one representing the current physical screen contents and a virtual screen representing the desired next state.  The `doupdate` function updates the physical screen to match the virtual screen.
  """
  ...

def echo(flag: bool=True, /) -> None:
  """
  Enter echo mode.  In echo mode, each character input is echoed to the screen as it is entered.
  """
  ...

def endwin() -> None:
  """
  De-initialize the library, and return terminal to normal status.
  """
  ...

def erasechar() -> bytes:
  """
  Return the user's current erase character as a one-byte bytes object.  Under Unix operating systems this is a property of the controlling tty of the curses program, and is not set by the curses library itself.
  """
  ...

def filter() -> None:
  """
  The `.filter` routine, if used, must be called before `initscr` is called.  The effect is that, during the initialization, `LINES` is set to `1`; the capabilities `clear`, `cup`, `cud`, `cud1`, `cuu1`, `cuu`, `vpa` are disabled; and the `home` string is set to the value of `cr`. The effect is that the cursor is confined to the current line, and so are screen updates.  This may be used for enabling character-at-a-time  line editing without touching the rest of the screen.
  """
  ...

def flash() -> None:
  """
  Flash the screen.  That is, change it to reverse-video and then change it back in a short interval.  Some people prefer such as 'visible bell' to the audible attention signal produced by `beep`.
  """
  ...

def flushinp() -> None:
  """
  Flush all input buffers.  This throws away any  typeahead  that  has been typed by the user and has not yet been processed by the program.
  """
  ...

def get_escdelay() -> int:
  """
  Retrieves the value set by `set_escdelay`.
  """
  ...

def get_tabsize() -> int:
  """
  Retrieves the value set by `set_tabsize`.
  """
  ...

def getmouse() -> tuple[int, int, int, int, int]:
  """
  After `window.getch` returns `KEY_MOUSE` to signal a mouse event, this method should be called to retrieve the queued mouse event, represented as a 5-tuple `(id, x, y, z, bstate)`. *id* is an ID value used to distinguish multiple devices, and *x*, *y*, *z* are the event's coordinates.
  """
  ...

def getsyx() -> tuple[int, int]:
  """
  Return the current coordinates of the virtual screen cursor as a tuple `(y, x)`.  If leaveok is currently `True`, then return `(-1, -1)`.
  """
  ...

def getwin(file: SupportsRead[bytes], /) -> window:
  """
  Read window-related data stored in the file by an earlier `window.putwin` call. The routine then creates and initializes a new window using that data, returning the new window object.  The *file* argument must be a file object opened for reading in binary mode.
  """
  ...

def halfdelay(tenths: int, /) -> None:
  """
  Used for half-delay mode, which is similar to cbreak mode in that characters typed by the user are immediately available to the program. However, after blocking for *tenths* tenths of seconds, if nothing has been typed,
  """
  ...

def has_colors() -> bool:
  """
  Return `True` if the terminal can display colors; otherwise, return `False`.
  """
  ...

def has_extended_color_support() -> bool:
  """
  Return `True` if the module supports extended colors; otherwise, return `False`. Extended color support allows more than 256 color pairs for terminals that support more than 16 colors (for example, xterm-256color).
  """
  ...

def assume_default_colors(fg: int, bg: int, /) -> None:
  """
  Allow use of default values for colors on terminals supporting this feature. Use this to support transparency in your application.
  """
  ...

def has_ic() -> bool:
  """
  Return `True` if the terminal has insert- and delete-character capabilities. This function is included for historical reasons only, as all modern software terminal emulators have such capabilities.
  """
  ...

def has_il() -> bool:
  """
  Return `True` if the terminal has insert- and delete-line capabilities, or can simulate  them  using scrolling regions. This function is included for historical reasons only, as all modern software terminal emulators have such capabilities.
  """
  ...

def has_key(key: int, /) -> bool:
  """
  Take a key value *ch*, and return `True` if the current terminal type recognizes a key with that value.
  """
  ...

def init_color(color_number: int, r: int, g: int, b: int, /) -> None:
  """
  Change the definition of a color, taking the number of the color to be changed followed by three RGB values (for the amounts of red, green, and blue components).  The value of *color_number* must be between `0` and `COLORS - 1`.  Each of *r*, *g*, *b*, must be a value between `0` and `1000`.  When `init_color` is used, all occurrences of that color on the screen immediately change to the new definition.
  """
  ...

def init_pair(pair_number: int, fg: int, bg: int, /) -> None:
  """
  Change the definition of a color-pair.  It takes three arguments: the number of the color-pair to be changed, the foreground color number, and the background color number.  The value of *pair_number* must be between `1` and `COLOR_PAIRS - 1` (the `0` color pair can only be changed by
  """
  ...

def initscr() -> window:
  """
  Initialize the library. Return a window object which represents the whole screen.
  """
  ...

def intrflush(flag: bool, /) -> None:
  """
  If *flag* is `True`, pressing an interrupt key (interrupt, break, or quit) will flush all output in the terminal driver queue.  If *flag* is `False`, no flushing is done.
  """
  ...

def is_term_resized(nlines: int, ncols: int, /) -> bool:
  """
  Return `True` if `resize_term` would modify the window structure, `False` otherwise.
  """
  ...

def isendwin() -> bool:
  """
  Return `True` if `endwin` has been called (that is, the  curses library has been deinitialized).
  """
  ...

def keyname(key: int, /) -> bytes:
  """
  Return the name of the key numbered *k* as a bytes object.  The name of a key generating printable ASCII character is the key's character.  The name of a control-key combination is a two-byte bytes object consisting of a caret (`b'^'`) followed by the corresponding printable ASCII character.  The name of an alt-key combination (128--255) is a bytes object consisting of the prefix `b'M-'` followed by the name of the corresponding ASCII character.
  """
  ...

def killchar() -> bytes:
  """
  Return the user's current line kill character as a one-byte bytes object. Under Unix operating systems this is a property of the controlling tty of the curses program, and is not set by the curses library itself.
  """
  ...

def longname() -> bytes:
  """
  Return a bytes object containing the terminfo long name field describing the current terminal.  The maximum length of a verbose description is 128 characters.  It is defined only after the call to `initscr`.
  """
  ...

def meta(yes: bool, /) -> None:
  """
  If *flag* is `True`, allow 8-bit characters to be input.  If *flag* is `False`,  allow only 7-bit chars.
  """
  ...

def mouseinterval(interval: int, /) -> None:
  """
  Set the maximum time in milliseconds that can elapse between press and release events in order for them to be recognized as a click, and return the previous interval value.  The default value is 166 milliseconds, or one sixth of a second. Use a negative *interval* to obtain the interval value without changing it.
  """
  ...

def mousemask(newmask: int, /) -> tuple[int, int]:
  """
  Set the mouse events to be reported, and return a tuple `(availmask, oldmask)`.   *availmask* indicates which of the specified mouse events can be reported; on complete failure it returns `0`.  *oldmask* is the previous value of the mouse event mask.  If this function is never called, no mouse events are ever reported.
  """
  ...

def napms(ms: int, /) -> int:
  """
  Sleep for *ms* milliseconds.
  """
  ...

def newpad(nlines: int, ncols: int, /) -> window:
  """
  Create and return a pointer to a new pad data structure with the given number of lines and columns.  Return a pad as a window object.
  """
  ...

def newwin(nlines: int, ncols: int, begin_y: int=0, begin_x: int=0, /) -> window:
  """
  Return a new window, whose left-upper corner is at  `(begin_y, begin_x)`, and whose height/width is  *nlines*/*ncols*.
  """
  ...

def nl(flag: bool=True, /) -> None:
  """
  Enter newline mode.  This mode translates the return key into newline on input, and translates newline into return and line-feed on output. Newline mode is initially on.
  """
  ...

def nocbreak() -> None:
  """
  Leave cbreak mode.  Return to normal "cooked" mode with line buffering.
  """
  ...

def noecho() -> None:
  """
  Leave echo mode.  Echoing of input characters is turned off.
  """
  ...

def nonl() -> None:
  """
  Call `curses.nonl()`. The operation returns no value.
  """
  ...

def noqiflush() -> None:
  """
  When the `!noqiflush` routine is used, normal flush of input and output queues associated with the `INTR`, `QUIT` and `SUSP` characters will not be done.  You may want to call `!noqiflush` in a signal handler if you want output to continue as though the interrupt had not occurred, after the handler exits.
  """
  ...

def noraw() -> None:
  """
  Leave raw mode. Return to normal "cooked" mode with line buffering.
  """
  ...

def pair_content(pair_number: int, /) -> tuple[int, int]:
  """
  Return a tuple `(fg, bg)` containing the colors for the requested color pair. The value of *pair_number* must be between `0` and `COLOR_PAIRS - 1`.
  """
  ...

def pair_number(attr: int, /) -> int:
  """
  Return the number of the color-pair set by the attribute value *attr*.
  """
  ...

def putp(string: ReadOnlyBuffer, /) -> None:
  """
  Equivalent to `tputs(str, 1, putchar)`; emit the value of a specified terminfo capability, a bytes object, for the current terminal. Note that the output of `putp` always goes to standard output.
  """
  ...

def qiflush(flag: bool=True, /) -> None:
  """
  If *flag* is `False`, the effect is the same as calling `noqiflush`. If *flag* is `True`, or no argument is provided, the queues will be flushed when these control characters are read.
  """
  ...

def raw(flag: bool=True, /) -> None:
  """
  Enter raw mode.  In raw mode, normal line buffering and  processing of interrupt, quit, suspend, and flow control keys are turned off; characters are presented to curses input functions one by one.
  """
  ...

def reset_prog_mode() -> None:
  """
  Restore the  terminal  to "program" mode, as previously saved  by
  """
  ...

def reset_shell_mode() -> None:
  """
  Restore the  terminal  to "shell" mode, as previously saved  by
  """
  ...

def resetty() -> None:
  """
  Restore the state of the terminal modes to what it was at the last call to
  """
  ...

def resize_term(nlines: int, ncols: int, /) -> None:
  """
  Backend function used by `resizeterm`, performing most of the work; when resizing the windows, `resize_term` blank-fills the areas that are extended.  The calling application should fill in these areas with appropriate data.  The `!resize_term` function attempts to resize all windows.  However, due to the calling convention of pads, it is not possible to resize these without additional interaction with the application.
  """
  ...

def resizeterm(nlines: int, ncols: int, /) -> None:
  """
  Resize the standard and current windows to the specified dimensions, and adjusts other bookkeeping data used by the curses library that record the window dimensions (in particular the SIGWINCH handler).
  """
  ...

def savetty() -> None:
  """
  Save the current state of the terminal modes in a buffer, usable by
  """
  ...

def set_escdelay(ms: int, /) -> None:
  """
  Sets the number of milliseconds to wait after reading an escape character, to distinguish between an individual escape character entered on the keyboard from escape sequences sent by cursor and function keys.
  """
  ...

def set_tabsize(size: int, /) -> None:
  """
  Sets the number of columns used by the curses library when converting a tab character to spaces as it adds the tab to a window.
  """
  ...

def setsyx(y: int, x: int, /) -> None:
  """
  Set the virtual screen cursor to *y*, *x*. If *y* and *x* are both `-1`, then
  """
  ...

def setupterm(term: str | None=None, fd: int=-1) -> None:
  """
  Initialize the terminal.  *term* is a string giving the terminal name, or `None`; if omitted or `None`, the value of the
  """
  ...

def start_color() -> None:
  """
  Must be called if the programmer wants to use colors, and before any other color manipulation routine is called.  It is good practice to call this routine right after `initscr`.
  """
  ...

def termattrs() -> int:
  """
  Return a logical OR of all video attributes supported by the terminal.  This information is useful when a curses program needs complete control over the appearance of the screen.
  """
  ...

def termname() -> bytes:
  """
  Return the name of the terminal in use, as a bytes object. This is the name passed to `setupterm`, or the value of the `TERM` environment variable if none was given. Some curses libraries truncate it to 14 characters.
  """
  ...

def tigetflag(capname: str, /) -> int:
  """
  Return the value of the Boolean capability corresponding to the terminfo capability name *capname* as an integer.  Return the value `-1` if *capname* is not a Boolean capability, or `0` if it is canceled or absent from the terminal description.
  """
  ...

def tigetnum(capname: str, /) -> int:
  """
  Return the value of the numeric capability corresponding to the terminfo capability name *capname* as an integer.  Return the value `-2` if *capname* is not a numeric capability, or `-1` if it is canceled or absent from the terminal description.
  """
  ...

def tigetstr(capname: str, /) -> bytes | None:
  """
  Return the value of the string capability corresponding to the terminfo capability name *capname* as a bytes object.  Return `None` if *capname* is not a terminfo "string capability", or is canceled or absent from the terminal description.
  """
  ...

def tparm(str: ReadOnlyBuffer, i1: int=0, i2: int=0, i3: int=0, i4: int=0, i5: int=0, i6: int=0, i7: int=0, i8: int=0, i9: int=0, /) -> bytes:
  """
  Call `curses.tparm(str, i1, i2, i3, i4, i5, i6, i7, i8, i9)`. The annotated result is `bytes`.
  """
  ...

def typeahead(fd: int, /) -> None:
  """
  Specify that the file descriptor *fd* be used for typeahead checking.  If *fd* is `-1`, then no typeahead checking is done.
  """
  ...

def unctrl(ch: _ChType, /) -> bytes:
  """
  Return a bytes object which is a printable representation of the character *ch*; any attributes and color pair are ignored. Control characters are represented as a caret followed by the character, for example as `b'^C'`. Printing characters are left as they are.
  """
  ...

def unget_wch(ch: int | str, /) -> None:
  """
  Push *ch* so the next `window.get_wch` will return it.
  """
  ...

def ungetch(ch: _ChType, /) -> None:
  """
  Push *ch* so the next `window.getch` will return it.
  """
  ...

def ungetmouse(id: int, x: int, y: int, z: int, bstate: int, /) -> None:
  """
  Push a `KEY_MOUSE` event onto the input queue, associating the given state data with it.
  """
  ...

def update_lines_cols() -> None:
  """
  Update the `LINES` and `COLS` module variables. Useful for detecting manual screen resize.
  """
  ...

def use_default_colors() -> None:
  """
  Equivalent to `assume_default_colors(-1, -1)`.
  """
  ...

def use_env(flag: bool, /) -> None:
  """
  If used, this function should be called before `initscr` or newterm are called.  When *flag* is `False`, the values of lines and columns specified in the terminfo database will be used, even if environment variables `LINES` and `COLUMNS` (used by default) are set, or if curses is running in a window (in which case default behavior would be to use the window size if
  """
  ...

class error(Exception):
  """
  Exception raised when a curses library function returns an error.
  """

class window:
  """
  Use `curses.window` in annotations or in `isinstance(value, curses.window)` for runtime classes.
  """

  encoding: str
  """
  Encoding used to encode the string arguments of the methods and to decode their results on a build without wide-character support. The encoding attribute is inherited from the parent window when a subwindow is created, for example with `window.subwin`. By default, current locale encoding is used (see `locale.getencoding`).
  """

  def addch(self, ch: _ChType, attr: int=...) -> None:
    """
    Paint character *ch* at `(y, x)` with attributes *attr*, overwriting any character previously painted at that location.  By default, the character position and attributes are the current settings for the window object.
    """
    ...

  def addch(self, y: int, x: int, ch: _ChType, attr: int=...) -> None:
    """
    Paint character *ch* at `(y, x)` with attributes *attr*, overwriting any character previously painted at that location.  By default, the character position and attributes are the current settings for the window object.
    """
    ...

  def addnstr(self, str: str, n: int, attr: int=...) -> None:
    """
    Paint at most *n* characters of the character string *str* at `(y, x)` with attributes *attr*, overwriting anything previously on the display.
    """
    ...

  def addnstr(self, y: int, x: int, str: str, n: int, attr: int=...) -> None:
    """
    Paint at most *n* characters of the character string *str* at `(y, x)` with attributes *attr*, overwriting anything previously on the display.
    """
    ...

  def addstr(self, str: str, attr: int=...) -> None:
    """
    Paint the character string *str* at `(y, x)` with attributes *attr*, overwriting anything previously on the display.
    """
    ...

  def addstr(self, y: int, x: int, str: str, attr: int=...) -> None:
    """
    Paint the character string *str* at `(y, x)` with attributes *attr*, overwriting anything previously on the display.
    """
    ...

  def attroff(self, attr: int, /) -> None:
    """
    Remove attribute *attr* from the "background" set applied to all writes to the current window.
    """
    ...

  def attron(self, attr: int, /) -> None:
    """
    Add attribute *attr* to the "background" set applied to all writes to the current window.
    """
    ...

  def attrset(self, attr: int, /) -> None:
    """
    Set the "background" set of attributes to *attr*.  This set is initially `0` (no attributes).
    """
    ...

  def bkgd(self, ch: _ChType, attr: int=0, /) -> None:
    """
    Call `obj.bkgd(ch, attr)` on a `window` instance. The operation returns no value.
    """
    ...

  def bkgdset(self, ch: _ChType, attr: int=0, /) -> None:
    """
    Set the window's background.  A window's background consists of a character and any combination of attributes.  The attribute part of the background is combined (OR'ed) with all non-blank characters that are written into the window.  Both the character and attribute parts of the background are combined with the blank characters.  The background becomes a property of the character and moves with the character through any scrolling and insert/delete line/character operations.
    """
    ...

  def border(self, ls: _ChType=..., rs: _ChType=..., ts: _ChType=..., bs: _ChType=..., tl: _ChType=..., tr: _ChType=..., bl: _ChType=..., br: _ChType=...) -> None:
    """
    Draw a border around the edges of the window. Each parameter specifies  the character to use for a specific part of the border; see the table below for more details.
    """
    ...

  def box(self) -> None:
    """
    Similar to `border`, but both *ls* and *rs* are *vertch* and both *ts* and *bs* are *horch*.  The default corner characters are always used by this function.
    """
    ...

  def box(self, vertch: _ChType=0, horch: _ChType=0) -> None:
    """
    Similar to `border`, but both *ls* and *rs* are *vertch* and both *ts* and *bs* are *horch*.  The default corner characters are always used by this function.
    """
    ...

  def chgat(self, attr: int) -> None:
    """
    Set the attributes of *num* characters at the current cursor position, or at position `(y, x)` if supplied. If *num* is not given or is `-1`, the attribute will be set on all the characters to the end of the line.  This function moves cursor to position `(y, x)` if supplied. The changed line will be touched using the `touchline` method so that the contents will be redisplayed by the next window refresh.
    """
    ...

  def chgat(self, num: int, attr: int) -> None:
    """
    Set the attributes of *num* characters at the current cursor position, or at position `(y, x)` if supplied. If *num* is not given or is `-1`, the attribute will be set on all the characters to the end of the line.  This function moves cursor to position `(y, x)` if supplied. The changed line will be touched using the `touchline` method so that the contents will be redisplayed by the next window refresh.
    """
    ...

  def chgat(self, y: int, x: int, attr: int) -> None:
    """
    Set the attributes of *num* characters at the current cursor position, or at position `(y, x)` if supplied. If *num* is not given or is `-1`, the attribute will be set on all the characters to the end of the line.  This function moves cursor to position `(y, x)` if supplied. The changed line will be touched using the `touchline` method so that the contents will be redisplayed by the next window refresh.
    """
    ...

  def chgat(self, y: int, x: int, num: int, attr: int) -> None:
    """
    Set the attributes of *num* characters at the current cursor position, or at position `(y, x)` if supplied. If *num* is not given or is `-1`, the attribute will be set on all the characters to the end of the line.  This function moves cursor to position `(y, x)` if supplied. The changed line will be touched using the `touchline` method so that the contents will be redisplayed by the next window refresh.
    """
    ...

  def clear(self) -> None:
    """
    Like `erase`, but also cause the whole window to be repainted upon next call to `refresh`.
    """
    ...

  def clearok(self, flag: bool, /) -> None:
    """
    If *flag* is `True`, the next call to `refresh` will clear the window completely.
    """
    ...

  def clrtobot(self) -> None:
    """
    Erase from cursor to the end of the window: all lines below the cursor are deleted, and then the equivalent of `clrtoeol` is performed.
    """
    ...

  def clrtoeol(self) -> None:
    """
    Erase from cursor to the end of the line.
    """
    ...

  def cursyncup(self) -> None:
    """
    Update the current cursor position of all the ancestors of the window to reflect the current cursor position of the window.
    """
    ...

  def delch(self) -> None:
    """
    Delete the character under the cursor, or at `(y, x)` if specified.  All characters to the right on the same line are shifted one position left.
    """
    ...

  def delch(self, y: int, x: int) -> None:
    """
    Delete the character under the cursor, or at `(y, x)` if specified.  All characters to the right on the same line are shifted one position left.
    """
    ...

  def deleteln(self) -> None:
    """
    Delete the line under the cursor. All following lines are moved up by one line.
    """
    ...

  def derwin(self, begin_y: int, begin_x: int) -> window:
    """
    An abbreviation for "derive window", `derwin` is the same as calling
    """
    ...

  def derwin(self, nlines: int, ncols: int, begin_y: int, begin_x: int) -> window:
    """
    An abbreviation for "derive window", `derwin` is the same as calling
    """
    ...

  def echochar(self, ch: _ChType, attr: int=0, /) -> None:
    """
    Add character *ch* with attribute *attr*, and immediately  call `refresh` on the window.
    """
    ...

  def enclose(self, y: int, x: int, /) -> bool:
    """
    Test whether the given pair of screen-relative character-cell coordinates are enclosed by the given window, returning `True` or `False`.  It is useful for determining what subset of the screen windows enclose the location of a mouse event.
    """
    ...

  def erase(self) -> None:
    """
    Clear the window.
    """
    ...

  def getbegyx(self) -> tuple[int, int]:
    """
    Return a tuple `(y, x)` of coordinates of upper-left corner.
    """
    ...

  def getbkgd(self) -> tuple[int, int]:
    """
    Return the given window's current background character/attribute pair. Its components can be extracted like those of `inch`.
    """
    ...

  def getch(self) -> int:
    """
    Read a key press, after moving the cursor to *y*, *x* if specified, and return it as an integer. The window is refreshed first if it is not a pad and was modified since the last refresh. Wait until a key is pressed, or return `-1` if the read is non-blocking or times out (see `nodelay` and `timeout`).
    """
    ...

  def getch(self, y: int, x: int) -> int:
    """
    Read a key press, after moving the cursor to *y*, *x* if specified, and return it as an integer. The window is refreshed first if it is not a pad and was modified since the last refresh. Wait until a key is pressed, or return `-1` if the read is non-blocking or times out (see `nodelay` and `timeout`).
    """
    ...

  def get_wch(self) -> int | str:
    """
    Read a key press, after moving the cursor to *y*, *x* if specified, and return it as a one-character `str`. The window is refreshed first if it is not a pad and was modified since the last refresh. Wait until a key is pressed, or raise `error` if the read is non-blocking or times out (see `nodelay` and `timeout`).
    """
    ...

  def get_wch(self, y: int, x: int) -> int | str:
    """
    Read a key press, after moving the cursor to *y*, *x* if specified, and return it as a one-character `str`. The window is refreshed first if it is not a pad and was modified since the last refresh. Wait until a key is pressed, or raise `error` if the read is non-blocking or times out (see `nodelay` and `timeout`).
    """
    ...

  def getkey(self) -> str:
    """
    Read a key press as `getch` does, but return it as a `str`: an ordinary key as a one-character string, the byte decoded as Latin-1, and a special key as its name, such as `'KEY_UP'` (see `keyname`). Raise `error` instead of returning `-1` if there is no input.
    """
    ...

  def getkey(self, y: int, x: int) -> str:
    """
    Read a key press as `getch` does, but return it as a `str`: an ordinary key as a one-character string, the byte decoded as Latin-1, and a special key as its name, such as `'KEY_UP'` (see `keyname`). Raise `error` instead of returning `-1` if there is no input.
    """
    ...

  def getmaxyx(self) -> tuple[int, int]:
    """
    Return a tuple `(y, x)` of the height and width of the window.
    """
    ...

  def getparyx(self) -> tuple[int, int]:
    """
    Return the beginning coordinates of this window relative to its parent window as a tuple `(y, x)`.  Return `(-1, -1)` if this window has no parent.
    """
    ...

  def getstr(self) -> bytes:
    """
    Read a line of input from the user, with primitive line editing capacity, after moving the cursor to *y*, *x* if specified. Return it as a bytes object, in the encoding of the current locale and without the terminating newline. At most *n* bytes are read; *n* defaults to and cannot exceed 2047.
    """
    ...

  def getstr(self, n: int) -> bytes:
    """
    Read a line of input from the user, with primitive line editing capacity, after moving the cursor to *y*, *x* if specified. Return it as a bytes object, in the encoding of the current locale and without the terminating newline. At most *n* bytes are read; *n* defaults to and cannot exceed 2047.
    """
    ...

  def getstr(self, y: int, x: int) -> bytes:
    """
    Read a line of input from the user, with primitive line editing capacity, after moving the cursor to *y*, *x* if specified. Return it as a bytes object, in the encoding of the current locale and without the terminating newline. At most *n* bytes are read; *n* defaults to and cannot exceed 2047.
    """
    ...

  def getstr(self, y: int, x: int, n: int) -> bytes:
    """
    Read a line of input from the user, with primitive line editing capacity, after moving the cursor to *y*, *x* if specified. Return it as a bytes object, in the encoding of the current locale and without the terminating newline. At most *n* bytes are read; *n* defaults to and cannot exceed 2047.
    """
    ...

  def getyx(self) -> tuple[int, int]:
    """
    Return a tuple `(y, x)` of current cursor position  relative to the window's upper-left corner.
    """
    ...

  def hline(self, ch: _ChType, n: int) -> None:
    """
    Display a horizontal line starting at `(y, x)` with length *n* consisting of the character *ch* with attributes *attr*.  The line stops at the right edge of the window if fewer than *n* cells are available.
    """
    ...

  def hline(self, y: int, x: int, ch: _ChType, n: int) -> None:
    """
    Display a horizontal line starting at `(y, x)` with length *n* consisting of the character *ch* with attributes *attr*.  The line stops at the right edge of the window if fewer than *n* cells are available.
    """
    ...

  def idcok(self, flag: bool, /) -> None:
    """
    If *flag* is `False`, curses no longer considers using the hardware insert/delete character feature of the terminal; if *flag* is `True`, use of character insertion and deletion is enabled.  When curses is first initialized, use of character insert/delete is enabled by default.
    """
    ...

  def idlok(self, flag: bool, /) -> None:
    """
    If *flag* is `True`, `!curses` will try to use hardware line editing facilities.  Otherwise, curses will not use them.
    """
    ...

  def immedok(self, flag: bool, /) -> None:
    """
    If *flag* is `True`, any change in the window image automatically causes the window to be refreshed; you no longer have to call `refresh` yourself. However, it may degrade performance considerably, due to repeated calls to wrefresh.  This option is disabled by default.
    """
    ...

  def inch(self) -> int:
    """
    Return the character at the given position in the window. The bottom 8 bits are the character proper and the upper bits are the attributes; extract them with the `A_CHARTEXT` and `A_ATTRIBUTES` bit-masks, and the color pair with `pair_number`. The character byte is the locale-encoded byte of the cell's character, consistent with `instr`.
    """
    ...

  def inch(self, y: int, x: int) -> int:
    """
    Return the character at the given position in the window. The bottom 8 bits are the character proper and the upper bits are the attributes; extract them with the `A_CHARTEXT` and `A_ATTRIBUTES` bit-masks, and the color pair with `pair_number`. The character byte is the locale-encoded byte of the cell's character, consistent with `instr`.
    """
    ...

  def insch(self, ch: _ChType, attr: int=...) -> None:
    """
    Insert character *ch* with attributes *attr* before the character under the cursor, or at `(y, x)` if specified.  All characters to the right of the cursor are shifted one position right, with the rightmost character on the line being lost. The cursor position does not change (after moving to *y*, *x*, if specified).
    """
    ...

  def insch(self, y: int, x: int, ch: _ChType, attr: int=...) -> None:
    """
    Insert character *ch* with attributes *attr* before the character under the cursor, or at `(y, x)` if specified.  All characters to the right of the cursor are shifted one position right, with the rightmost character on the line being lost. The cursor position does not change (after moving to *y*, *x*, if specified).
    """
    ...

  def insdelln(self, nlines: int, /) -> None:
    """
    Insert *nlines* lines into the specified window above the current line.  The *nlines* bottom lines are lost.  For negative *nlines*, delete *nlines* lines starting with the one under the cursor, and move the remaining lines up.  The bottom *nlines* lines are cleared.  The current cursor position remains the same.
    """
    ...

  def insertln(self) -> None:
    """
    Insert a blank line under the cursor. All following lines are moved down by one line.
    """
    ...

  def insnstr(self, str: str, n: int, attr: int=...) -> None:
    """
    Insert a character string (as many characters as will fit on the line) before the character under the cursor, up to *n* characters.   If *n* is negative, the entire string is inserted. All characters to the right of the cursor are shifted right, with the rightmost characters on the line being lost. The cursor position does not change (after moving to *y*, *x*, if specified).
    """
    ...

  def insnstr(self, y: int, x: int, str: str, n: int, attr: int=...) -> None:
    """
    Insert a character string (as many characters as will fit on the line) before the character under the cursor, up to *n* characters.   If *n* is negative, the entire string is inserted. All characters to the right of the cursor are shifted right, with the rightmost characters on the line being lost. The cursor position does not change (after moving to *y*, *x*, if specified).
    """
    ...

  def insstr(self, str: str, attr: int=...) -> None:
    """
    Insert a character string (as many characters as will fit on the line) before the character under the cursor.  All characters to the right of the cursor are shifted right, with the rightmost characters on the line being lost.  The cursor position does not change (after moving to *y*, *x*, if specified).
    """
    ...

  def insstr(self, y: int, x: int, str: str, attr: int=...) -> None:
    """
    Insert a character string (as many characters as will fit on the line) before the character under the cursor.  All characters to the right of the cursor are shifted right, with the rightmost characters on the line being lost.  The cursor position does not change (after moving to *y*, *x*, if specified).
    """
    ...

  def instr(self, n: int=2047) -> bytes:
    """
    Read the text of the window from the current cursor position, or from *y*, *x* if specified, to the end of the line, and return it as a bytes object, in the encoding of the current locale. Attributes and color pairs are stripped. At most *n* bytes are read; *n* defaults to and cannot exceed 2047.
    """
    ...

  def instr(self, y: int, x: int, n: int=2047) -> bytes:
    """
    Read the text of the window from the current cursor position, or from *y*, *x* if specified, to the end of the line, and return it as a bytes object, in the encoding of the current locale. Attributes and color pairs are stripped. At most *n* bytes are read; *n* defaults to and cannot exceed 2047.
    """
    ...

  def is_linetouched(self, line: int, /) -> bool:
    """
    Return `True` if the specified line was modified since the last call to
    """
    ...

  def is_wintouched(self) -> bool:
    """
    Return `True` if the specified window was modified since the last call to
    """
    ...

  def keypad(self, flag: bool, /) -> None:
    """
    If *flag* is `True`, escape sequences generated by some keys (keypad,  function keys) will be interpreted by `!curses`. If *flag* is `False`, escape sequences will be left as is in the input stream. Keypad mode is disabled by default, but `wrapper` enables it for the main window.
    """
    ...

  def leaveok(self, flag: bool, /) -> None:
    """
    If *flag* is `True`, cursor is left where it is on update, instead of being at "cursor position."  This reduces cursor movement where possible.
    """
    ...

  def move(self, new_y: int, new_x: int, /) -> None:
    """
    Move cursor to `(new_y, new_x)`.
    """
    ...

  def mvderwin(self, y: int, x: int, /) -> None:
    """
    Move the window inside its parent window.  The screen-relative parameters of the window are not changed.  This routine is used to display different parts of the parent window at the same physical position on the screen.
    """
    ...

  def mvwin(self, new_y: int, new_x: int, /) -> None:
    """
    Move the window so its upper-left corner is at `(new_y, new_x)`.
    """
    ...

  def nodelay(self, flag: bool, /) -> None:
    """
    If *flag* is `True`, `getch` will be non-blocking.
    """
    ...

  def notimeout(self, flag: bool, /) -> None:
    """
    If *flag* is `True`, escape sequences will not be timed out.
    """
    ...

  def noutrefresh(self) -> None:
    """
    Mark for refresh but wait.  This function updates the data structure representing the desired state of the window, but does not force an update of the physical screen.  To accomplish that, call  `doupdate`.
    """
    ...

  def noutrefresh(self, pminrow: int, pmincol: int, sminrow: int, smincol: int, smaxrow: int, smaxcol: int) -> None:
    """
    Mark for refresh but wait.  This function updates the data structure representing the desired state of the window, but does not force an update of the physical screen.  To accomplish that, call  `doupdate`.
    """
    ...

  def overlay(self, destwin: window) -> None:
    """
    Overlay the window on top of *destwin*. The windows need not be the same size, only the overlapping region is copied. This copy is non-destructive, which means that the current background character does not overwrite the old contents of *destwin*.
    """
    ...

  def overlay(self, destwin: window, sminrow: int, smincol: int, dminrow: int, dmincol: int, dmaxrow: int, dmaxcol: int) -> None:
    """
    Overlay the window on top of *destwin*. The windows need not be the same size, only the overlapping region is copied. This copy is non-destructive, which means that the current background character does not overwrite the old contents of *destwin*.
    """
    ...

  def overwrite(self, destwin: window) -> None:
    """
    Overwrite the window on top of *destwin*. The windows need not be the same size, in which case only the overlapping region is copied. This copy is destructive, which means that the current background character overwrites the old contents of *destwin*.
    """
    ...

  def overwrite(self, destwin: window, sminrow: int, smincol: int, dminrow: int, dmincol: int, dmaxrow: int, dmaxcol: int) -> None:
    """
    Overwrite the window on top of *destwin*. The windows need not be the same size, in which case only the overlapping region is copied. This copy is destructive, which means that the current background character overwrites the old contents of *destwin*.
    """
    ...

  def putwin(self, file: SupportsWrite[bytes], /) -> None:
    """
    Write all data associated with the window into the provided file object.  This information can be later retrieved using the `getwin` function.
    """
    ...

  def redrawln(self, beg: int, num: int, /) -> None:
    """
    Indicate that the *num* screen lines, starting at line *beg*, are corrupted and should be completely redrawn on the next `refresh` call.
    """
    ...

  def redrawwin(self) -> None:
    """
    Touch the entire window, causing it to be completely redrawn on the next
    """
    ...

  def refresh(self) -> None:
    """
    Update the display immediately (sync actual screen with previous drawing/deleting methods).
    """
    ...

  def refresh(self, pminrow: int, pmincol: int, sminrow: int, smincol: int, smaxrow: int, smaxcol: int) -> None:
    """
    Update the display immediately (sync actual screen with previous drawing/deleting methods).
    """
    ...

  def resize(self, nlines: int, ncols: int, /) -> None:
    """
    Reallocate storage for a curses window to adjust its dimensions to the specified values.  If either dimension is larger than the current values, the window's data is filled with blanks that have the current background rendition (as set by `bkgdset`) merged into them.
    """
    ...

  def scroll(self, lines: int=1) -> None:
    """
    Scroll the screen or scrolling region.  Scroll upward by *lines* lines if *lines* is positive, or downward if it is negative. Raise `curses.error` unless scrolling has been enabled for the window with `scrollok`.
    """
    ...

  def scrollok(self, flag: bool, /) -> None:
    """
    Control what happens when the cursor of a window is moved off the edge of the window or scrolling region, either as a result of a newline action on the bottom line, or typing the last character of the last line.  If *flag* is `False`, the cursor is left on the bottom line.  If *flag* is `True`, the window is scrolled up one line.  Note that in order to get the physical scrolling effect on the terminal, it is also necessary to call `idlok`.
    """
    ...

  def setscrreg(self, top: int, bottom: int, /) -> None:
    """
    Set the scrolling region from line *top* to line *bottom*. All scrolling actions will take place in this region.
    """
    ...

  def standend(self) -> None:
    """
    Turn off the standout attribute.  On some terminals this has the side effect of turning off all attributes.
    """
    ...

  def standout(self) -> None:
    """
    Turn on attribute *A_STANDOUT*.
    """
    ...

  def subpad(self, begin_y: int, begin_x: int) -> window:
    """
    Return a sub-pad, whose upper-left corner is at `(begin_y, begin_x)`, and whose width/height is *ncols*/*nlines*.  The coordinates are relative to the parent pad (unlike `subwin`, which uses screen coordinates).  This method is only available for pads created with `newpad`.
    """
    ...

  def subpad(self, nlines: int, ncols: int, begin_y: int, begin_x: int) -> window:
    """
    Return a sub-pad, whose upper-left corner is at `(begin_y, begin_x)`, and whose width/height is *ncols*/*nlines*.  The coordinates are relative to the parent pad (unlike `subwin`, which uses screen coordinates).  This method is only available for pads created with `newpad`.
    """
    ...

  def subwin(self, begin_y: int, begin_x: int) -> window:
    """
    Return a sub-window, whose upper-left corner is at the screen-relative coordinates `(begin_y, begin_x)`, and whose width/height is *ncols*/*nlines*.
    """
    ...

  def subwin(self, nlines: int, ncols: int, begin_y: int, begin_x: int) -> window:
    """
    Return a sub-window, whose upper-left corner is at the screen-relative coordinates `(begin_y, begin_x)`, and whose width/height is *ncols*/*nlines*.
    """
    ...

  def syncdown(self) -> None:
    """
    Touch each location in the window that has been touched in any of its ancestor windows.  This routine is called by `refresh`, so it should almost never be necessary to call it manually.
    """
    ...

  def syncok(self, flag: bool, /) -> None:
    """
    If *flag* is `True`, then `syncup` is called automatically whenever there is a change in the window.
    """
    ...

  def syncup(self) -> None:
    """
    Touch all locations in ancestors of the window that have been changed in  the window.
    """
    ...

  def timeout(self, delay: int, /) -> None:
    """
    Set blocking or non-blocking read behavior for the window.  If *delay* is negative, blocking read is used (which will wait indefinitely for input).  If *delay* is zero, then non-blocking read is used, and `getch` will return `-1` if no input is waiting.  If *delay* is positive, then
    """
    ...

  def touchline(self, start: int, count: int, changed: bool=True) -> None:
    """
    Call `obj.touchline(start, count, changed)` on a `window` instance. The operation returns no value.
    """
    ...

  def touchwin(self) -> None:
    """
    Pretend the whole window has been changed, for purposes of drawing optimizations.
    """
    ...

  def untouchwin(self) -> None:
    """
    Mark all lines in  the  window  as unchanged since the last call to
    """
    ...

  def vline(self, ch: _ChType, n: int) -> None:
    """
    Display a vertical line starting at `(y, x)` with length *n* consisting of the character *ch* with attributes *attr*.
    """
    ...

  def vline(self, y: int, x: int, ch: _ChType, n: int) -> None:
    """
    Display a vertical line starting at `(y, x)` with length *n* consisting of the character *ch* with attributes *attr*.
    """
    ...

ncurses_version: _ncurses_version
"""
A named tuple containing the three components of the ncurses library version: *major*, *minor*, and *patch*.  All values are integers.  The components can also be accessed by name,  so `curses.ncurses_version[0]` is equivalent to `curses.ncurses_version.major` and so on.
"""
