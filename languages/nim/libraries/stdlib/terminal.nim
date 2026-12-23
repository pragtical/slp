import std/terminal

## This module contains a few procedures to control the *terminal* (also called *console*).
module terminal

  ## Returns the terminal width and height as a tuple. Internally calls `terminalWidth` and `terminalHeight`, so the same assumptions apply.
  proc terminalSize*(): tuple[w, h: int]

  ## Hides the cursor.
  proc hideCursor*(f: File)

  ## Shows the cursor.
  proc showCursor*(f: File)

  ## Sets the terminal's cursor to the (x,y) position. (0,0) is the upper left of the screen.
  proc setCursorPos*(f: File, x, y: int)

  ## Sets the terminal's cursor to the x position. The y position is not changed.
  proc setCursorXPos*(f: File, x: int)

  ## Moves the cursor up by `count` rows.
  proc cursorUp*(f: File, count = 1)

  ## Moves the cursor down by `count` rows.
  proc cursorDown*(f: File, count = 1)

  ## Moves the cursor forward by `count` columns.
  proc cursorForward*(f: File, count = 1)

  ## Moves the cursor backward by `count` columns.
  proc cursorBackward*(f: File, count = 1)

  ## Erases the entire current line.
  proc eraseLine*(f: File)

  ## Erases the screen with the background colour and moves the cursor to home.
  proc eraseScreen*(f: File)

  ## Resets all attributes.
  proc resetAttributes*(f: File)
  ## Return the ANSI escape sequence for the requested terminal setting. Emit it to a compatible terminal and reset styling after the text.
  proc ansiStyleCode*(style: int): string
  ## Return the ANSI escape sequence for the requested terminal setting. Emit it to a compatible terminal and reset styling after the text.
  template ansiStyleCode*(style: Style): string
  ## Return the ANSI escape sequence for the requested terminal setting. Emit it to a compatible terminal and reset styling after the text.
  template ansiStyleCode*(style: static[Style]): string

  ## Sets the terminal style.
  proc setStyle*(f: File, style: set[Style])

  ## Writes the text `txt` in a given `style` to stdout.
  proc writeStyled*(txt: string, style: set[Style] = {styleBright})

  ## Sets the terminal's foreground color.
  proc setForegroundColor*(f: File, fg: ForegroundColor, bright = false)

  ## Sets the terminal's background color.
  proc setBackgroundColor*(f: File, bg: BackgroundColor, bright = false)
  ## Return the ANSI escape sequence for the requested terminal setting. Emit it to a compatible terminal and reset styling after the text.
  proc ansiForegroundColorCode*(fg: ForegroundColor, bright = false): string
  ## Return the ANSI escape sequence for the requested terminal setting. Emit it to a compatible terminal and reset styling after the text.
  proc ansiForegroundColorCode*(color: Color): string
  ## Return the ANSI escape sequence for the requested terminal setting. Emit it to a compatible terminal and reset styling after the text.
  template ansiForegroundColorCode*(color: static[Color]): string
  ## Return the ANSI escape sequence for the requested terminal setting. Emit it to a compatible terminal and reset styling after the text.
  proc ansiBackgroundColorCode*(color: Color): string
  ## Return the ANSI escape sequence for the requested terminal setting. Emit it to a compatible terminal and reset styling after the text.
  template ansiBackgroundColorCode*(color: static[Color]): string

  ## Sets the terminal's foreground true color.
  proc setForegroundColor*(f: File, color: Color)

  ## Sets the terminal's background true color.
  proc setBackgroundColor*(f: File, color: Color)

  ## Returns true if `f` is associated with a terminal device.
  proc isatty*(f: File): bool

  ## Similar to `write`, but treating terminal style arguments specially. When some argument is `Style`, `set[Style]`, `ForegroundColor`, `BackgroundColor` or `TerminalCmd` then it is not sent directly to `f`, but instead corresponding terminal style proc is called.
  macro styledWrite*(f: File, m: varargs[typed]): untyped

  ## Calls `styledWrite` and appends a newline at the end.
  template styledWriteLine*(f: File, args: varargs[untyped])

  ## Echoes styles arguments to stdout using `styledWriteLine`.
  template styledEcho*(args: varargs[untyped])

  ## Reads a single character from the terminal, blocking until it is entered. The character is not printed to the terminal.
  proc getch*(): char

  ## Reads a password from stdin without printing it.
  proc readPasswordFromStdin*(prompt = "password: "): string
  ## Hides the cursor.
  template hideCursor*()
  ## Sets the terminal's cursor to the (x,y) position. (0,0) is the upper left of the screen.
  template setCursorPos*(x, y: int)
  ## Moves the cursor up by `count` rows.
  template cursorUp*(count = 1)
  ## Moves the cursor forward by `count` columns.
  template cursorForward*(count = 1)
  ## Erases the entire current line.
  template eraseLine*()
  ## Sets the terminal style.
  template setStyle*(style: set[Style])
  ## Sets the terminal's foreground color.
  template setForegroundColor*(fg: ForegroundColor, bright = false)
  ## Sets the terminal's background color.
  template setBackgroundColor*(bg: BackgroundColor, bright = false)
  ## Sets the terminal's foreground color.
  template setForegroundColor*(color: Color)
  ## Sets the terminal's background color.
  template setBackgroundColor*(color: Color)

  ## Resets all attributes on stdout. It is advisable to register this as a quit proc with `exitprocs.addExitProc(resetAttributes)`.
  proc resetAttributes*()

  ## Returns true if a terminal supports true color.
  proc isTrueColorSupported*(): bool

  ## Enables true color.
  proc enableTrueColors*()

  ## Disables true color.
  proc disableTrueColors*()
