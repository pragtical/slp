// The `term` module is designed to provide the building blocks for building very simple TUI apps. For more complex apps, you should really look at the `term.ui` module, as it includes terminal events, is easier to use and is much more performant for large draws.
module term
  // Select one of the bg color alternatives in `term`. Use the named variants when matching a value.
  pub enum BgColor
  // Select one of the fg color alternatives in `term`. Use the named variants when matching a value.
  pub enum FgColor
  // Select one of the text style alternatives in `term`. Use the named variants when matching a value.
  pub enum TextStyle

  // bg_black formats the `msg` in black background.
  pub fn bg_black(msg string) string

  // bg_blue formats the `msg` in blue background.
  pub fn bg_blue(msg string) string

  // bg_cyan formats the `msg` in cyan background.
  pub fn bg_cyan(msg string) string

  // bg_green formats the `msg` in green background.
  pub fn bg_green(msg string) string

  // hex returns the `msg` with the background in the specified `hex` color.
  // For example, `bg_rgb(255, 'hi')` returns the `'hi'` string in
  // a background of blue color, which is `(0, 0, 255)` in RGB.
  pub fn bg_hex(hex int, msg string) string

  // bg_magenta formats the `msg` in magenta background.
  pub fn bg_magenta(msg string) string

  // bg_red formats the `msg` in red background.
  pub fn bg_red(msg string) string

  // bg_rgb returns the `msg` with the background in the specified RGB color.
  // For example, `bg_rgb(255, 0, 0, 'hi')` returns the text `'hi'` in
  // red color.
  pub fn bg_rgb(r int, g int, b int, msg string) string

  // bg_white formats the `msg` in white background.
  pub fn bg_white(msg string) string

  // bg_yellow formats the `msg` in yellow background.
  pub fn bg_yellow(msg string) string

  // black formats the `msg` in black.
  pub fn black(msg string) string

  // blue formats the `msg` in blue.
  pub fn blue(msg string) string

  // bold returns the given `msg` in bold.
  pub fn bold(msg string) string

  // bright_bg_black formats the `msg` in bright black background.
  pub fn bright_bg_black(msg string) string

  // bright_bg_blue formats the `msg` in bright blue background.
  pub fn bright_bg_blue(msg string) string

  // bright_bg_cyan formats the `msg` in bright cyan background.
  pub fn bright_bg_cyan(msg string) string

  // bright_bg_green formats the `msg` in bright green background.
  pub fn bright_bg_green(msg string) string

  // bright_bg_magenta formats the `msg` in bright magenta background.
  pub fn bright_bg_magenta(msg string) string

  // bright_bg_red formats the `msg` in bright red background.
  pub fn bright_bg_red(msg string) string

  // bright_bg_white formats the `msg` in bright white background.
  pub fn bright_bg_white(msg string) string

  // bright_bg_yellow formats the `msg` in bright yellow background.
  pub fn bright_bg_yellow(msg string) string

  // bright_black formats the `msg` in bright black.
  pub fn bright_black(msg string) string

  // bright_blue formats the `msg` in bright blue.
  pub fn bright_blue(msg string) string

  // bright_cyan formats the `msg` in bright cyan.
  pub fn bright_cyan(msg string) string

  // bright_green formats the `msg` in bright green.
  pub fn bright_green(msg string) string

  // bright_magenta formats the `msg` in bright magenta.
  pub fn bright_magenta(msg string) string

  // bright_red formats the `msg` in bright red.
  pub fn bright_red(msg string) string

  // bright_white formats the `msg` in bright white.
  pub fn bright_white(msg string) string

  // bright_yellow formats the `msg` in bright yellow.
  pub fn bright_yellow(msg string) string

  // can_show_color_on_stderr returns true, if colors are allowed in stderr.
  // It returns false otherwise.
  pub fn can_show_color_on_stderr() bool

  // can_show_color_on_stdout returns true, if colors are allowed in stdout.
  // It returns false otherwise.
  pub fn can_show_color_on_stdout() bool

  // clear clears current terminal screen.
  // Implementation taken from https://docs.microsoft.com/en-us/windows/console/clearing-the-screen#example-2.
  pub fn clear() bool

  // clear_previous_line - useful for progressbars.
  // It moves the cursor to start of line, then 1 line above,
  // then erases the line. In effect the next println will overwrite
  // the previous content.
  pub fn clear_previous_line()

  // colorize returns a colored string by running the specified `cfn` over the message `s`, but only if colored stdout is supported by the terminal.
  // Example: term.colorize(term.yellow, 'the message')
  pub fn colorize(cfn fn (string) string, s string) string

  // cursor_back moves the cursor back `n` characters.
  pub fn cursor_back(n int)

  // cursor_down moves the cursor down `n` lines.
  pub fn cursor_down(n int)

  // cursor_forward moves the cursor forward `n` character positions.
  pub fn cursor_forward(n int)

  // cursor_up moves the cursor up `n` lines.
  pub fn cursor_up(n int)

  // cyan formats the `msg` in cyan.
  pub fn cyan(msg string) string

  // dim returns the dimmed `msg`.
  pub fn dim(msg string) string

  // ecolorize returns a colored string by running the specified `cfn` over the message `s`, but only if colored stderr is supported by the terminal.
  // Example: term.ecolorize(term.bright_red, 'the message')
  pub fn ecolorize(cfn fn (string) string, s string) string

  // enable_echo enable/disable echo input characters.
  pub fn enable_echo(enable bool)

  // erase_clear clears the entire terminal window and returns the cursor to the top left corner.
  pub fn erase_clear()

  // erase_del_clear erases saved lines.
  pub fn erase_del_clear()

  // erase_display erases display characters based on the given parameter, `t`.
  // `t` can be of the following values in string:
  // - `0`: current cursor position to end of the terminal window.
  // - `1`: current cursor position to beginning of the terminal
  //   window.
  // - `2`: clears the entire terminal window.
  // - `3`: clears the entire terminal window and also deletes the scrollback buffer.
  pub fn erase_display(t string)

  // erase_line erases the current line based on the given parameter, `t`.
  // `t` can be of the following values in string:
  // - `0`: current cursor position to the end of the line.
  // - `1`: current cursor position to the beginning of the line.
  // - `2`: clears the entire line.
  //
  // Note: Cursor position does not change.
  pub fn erase_line(t string)

  // erase_line_clear erases the entire line.
  pub fn erase_line_clear()

  // erase_line_tobeg erases from the start of the line to the cursor position.
  pub fn erase_line_tobeg()

  // erase_line_toend erases from the cursor position to the end of the line.
  pub fn erase_line_toend()

  // erase_tobeg erases from the cursor to the beginning of the terminal window.
  pub fn erase_tobeg()

  // erase_to_end erases from the cursor to the end of the terminal window.
  pub fn erase_toend()

  // fail_message returns a colored string with red color.
  // If colors are not allowed, returns a given string.
  pub fn fail_message(s string) string

  // failed returns a bold white on red version of the string `s`.
  // If colors are not allowed, returns the string `s`
  pub fn failed(s string) string

  // format returns ANSI escape coded `msg` formatted with a preceding `open` and a succeeding `close`.
  // For instance, `format('hi', '9', '29')` returns `'\x1b[9mhi\x1b[29m'`,
  // or 'hi' with strikethrough, where `'\x1b[9m'` represents
  // crossed out/strikethrough text and `'\x1b[29m'` turns off strikethrough.
  pub fn format(msg string, open string, close string) string

  // format_esc produces an ANSI escape code, for selecting the graphics rendition of the following text.
  // Each of the attributes that can be passed in `code`, separated by `;`, will be in effect,
  // until the terminal encounters another SGR ANSI escape code. For more details about the different
  // codes, and their meaning, see: https://en.wikipedia.org/wiki/ANSI_escape_code#SGR_(Select_Graphic_Rendition)_parameters
  pub fn format_esc(code string) string

  // format_rgb returns ANSI escape coded `msg` formatted with a preceding `open`, a succeeding `close` and the provided RGB colors `r`, `g`, and `b`.
  pub fn format_rgb(r int, g int, b int, msg string, open string, close string) string

  // get_cursor_position returns a Coord containing the current cursor position.
  pub fn get_cursor_position() !Coord

  // get_terminal_size returns a number of columns and rows of terminal window.
  pub fn get_terminal_size() (int, int)

  // graphics_num_colors returns the number of color registers the terminal
  // graphic attribute is set to use. This can be useful to know if the terminal
  // is configured to support Sixel graphics.
  //
  // See "CSI ? Pi ; Pa ; Pv S" from https://invisible-island.net/xterm/ctlseqs/ctlseqs.html
  pub fn graphics_num_colors() u16

  // gray formats the `msg` in gray (equivalent to `bright_black`).
  pub fn gray(msg string) string

  // green formats the `msg` in green.
  pub fn green(msg string) string

  // h_divider returns a horizontal divider line with a dynamic width, that depends on the current terminal settings.
  // If an empty string is passed in, print enough spaces to make a new line.
  pub fn h_divider(divider string) string

  // header returns a horizontal divider line with a centered text in the middle.
  // e.g: term.header('TEXT', '=')
  // =============== TEXT ===============
  pub fn header(text string, divider string) string

  // header_left returns a horizontal divider line with a title text on the left.
  // e.g: term.header_left('TITLE', '=')
  // ==== TITLE =========================
  pub fn header_left(text string, divider string) string

  // hex returns the `msg` with the foreground in the specified `hex` color.
  // For example, `rgb(255, 'hi')` returns the `'hi'` string in
  // blue color, which is `(0, 0, 255)` in RGB.
  pub fn hex(hex int, msg string) string

  // hidden hides the given `msg`.
  pub fn hidden(msg string) string

  // Will make cursor invisible
  pub fn hide_cursor()

  // highlight_command highlights the command with an on-brand background to make CLI commands immediately recognizable.
  pub fn highlight_command(command string) string

  // inverse inverses the given `msg`.
  pub fn inverse(msg string) string

  // italic returns the given `msg` in italic.
  pub fn italic(msg string) string

  // key_pressed gives back a single character, read from the standard input.
  // It returns -1 on error or no character in non-blocking mode
  pub fn key_pressed(params KeyPressedParams) i64

  // magenta formats the `msg` in magenta.
  pub fn magenta(msg string) string

  // move the cursor relative to its current position.
  // n is number of cells.
  // direction: A is up / North
  // direction: B is down / South
  // direction: C is forward / East
  // direction: D is backward / West
  pub fn move(n int, direction string)

  // ok_message returns a colored string with green color.
  // If colors are not allowed, returns a given string.
  pub fn ok_message(s string) string

  // printable_len returns the grapheme width of `s` after removing ANSI escape sequences.
  // It uses the same width rules as utf8_str_visible_length. Cursor movement and
  // control characters are not simulated as terminal operations.
  pub fn printable_len(s string) int

  // rapid_blink will surround the `msg` with ANSI escape codes for blinking (over 150 times per minute).
  // Note that unlike slow_blink, this is not very widely supported.
  pub fn rapid_blink(msg string) string

  // red formats the `msg` in red.
  pub fn red(msg string) string

  // reset resets all formatting for `msg`.
  pub fn reset(msg string) string

  // rbg returns the `msg` with the foreground in the specified RGB color
  // For example, `rgb(0, 255, 0, 'hi')` returns the `'hi'` string in
  // lime color.
  pub fn rgb(r int, g int, b int, msg string) string

  // Sources for ANSI Control Sequences
  // https://github.com/RajeshPatkarInstitute/Panim
  // https://www.gnu.org/software/screen/manual/html_node/Control-Sequences.html
  // https://en.wikipedia.org/wiki/ANSI_escape_code
  // Support for Windows
  // https://en.wikipedia.org/wiki/ANSI.SYS
  // #include <windows.h>
  // C.SetConsoleMode(C.ENABLE_VIRTUAL_TERMINAL_INPUT)
  // Setting cursor to the given position
  // x is the x coordinate
  // y is the y coordinate
  pub fn set_cursor_position(c Coord)

  // set_tab_title changes the terminal *tab title*, for terminal emulators like Konsole, that support several tabs.
  pub fn set_tab_title(title string) bool

  // set_terminal_title change the terminal title (usually that is the containing terminal window title).
  pub fn set_terminal_title(title string) bool

  // show_cursor makes the cursor appear if it was not visible.
  pub fn show_cursor()

  // show_cursor_on_exit restores the cursor when main returns or exit is called.
  // It preserves the application's signal handlers. Signal termination does not run
  // exit callbacks; applications should arrange signal cleanup in normal execution.
  pub fn show_cursor_on_exit()

  // slow_blink will surround the `msg` with ANSI escape codes for blinking (less than 150 times per minute).
  pub fn slow_blink(msg string) string

  // strikethrough returns the given `msg` in strikethrough.
  pub fn strikethrough(msg string) string

  // strip_ansi removes any ANSI sequences in the `text`.
  pub fn strip_ansi(text string) string

  // supports_sixel returns `true` if the terminal supports Sixel graphics
  //
  // For more info on the sixel format:
  // See https://en.wikipedia.org/wiki/Sixel
  // See https://www.digiater.nl/openvms/decus/vax90b1/krypton-nasa/all-about-sixels.text
  // For more info on terminal support:
  // See https://www.arewesixelyet.com
  pub fn supports_sixel() bool

  // underline returns the underlined `msg`.
  pub fn underline(msg string) string

  // utf8_getchar returns an utf8 rune from standard input.
  pub fn utf8_getchar() ?rune

  // utf8_len calculates the length of a utf8 rune to read, according to its first byte.
  pub fn utf8_len(c u8) int

  // warn_message returns a colored string with yellow color.
  // If colors are not allowed, returns a given string.
  pub fn warn_message(s string) string

  // white formats the `msg` in white.
  pub fn white(msg string) string

  // write_color appends the ANSI colorful string `s` to the buffer.
  pub fn write_color(mut b strings.Builder, s string, config ColorConfig)

  // writeln_color appends the ANSI colorful string `s`, and then a newline character.
  pub fn writeln_color(mut b strings.Builder, s string, color ColorConfig)

  // yellow formats the `msg` in yellow.
  pub fn yellow(msg string) string

  // win: CONSOLE_SCREEN_BUFFER_INFO
  // https://docs.microsoft.com/en-us/windows/console/console-screen-buffer-info-str
  pub struct C {
  pub:
    // Ws column of `C`. win: CONSOLE_SCREEN_BUFFER_INFO https://docs.microsoft.com/en-us/windows/console/console-screen-buffer-info-str
    ws_col u16
    // Ws row of `C`. win: CONSOLE_SCREEN_BUFFER_INFO https://docs.microsoft.com/en-us/windows/console/console-screen-buffer-info-str
    ws_row u16
    // Ws xpixel of `C`. win: CONSOLE_SCREEN_BUFFER_INFO https://docs.microsoft.com/en-us/windows/console/console-screen-buffer-info-str
    ws_xpixel u16
    // Ws ypixel of `C`. win: CONSOLE_SCREEN_BUFFER_INFO https://docs.microsoft.com/en-us/windows/console/console-screen-buffer-info-str
    ws_ypixel u16
  }
  // Options for color in `term`. Pass to `term.write_color()` and `term.writeln_color()`.
  pub struct ColorConfig {
  pub:
    // Set bg when constructing `ColorConfig`. Used by `write_color()`.
    bg ?BgColor
    // Set custom when constructing `ColorConfig`. Used by `write_color()`.
    custom string
    // Set fg when constructing `ColorConfig`. Used by `write_color()`.
    fg ?FgColor
    // Set styles when constructing `ColorConfig`. Used by `write_color()`.
    styles []TextStyle
  }

  // Coord - used by term.get_cursor_position and term.set_cursor_position.
  pub struct Coord {
  pub:
    // X of `Coord`. Used by `set_cursor_position()`.
    x int
    // Y of `Coord`. Used by `set_cursor_position()`.
    y int
  }

  // KeyPressedParams contains the optional parameters that you can pass to key_pressed.
  pub struct KeyPressedParams {
  pub:

    // whether to wait for a pressed key
    blocking bool

    // whether to output the pressed key to stdout
    echo bool
  }
