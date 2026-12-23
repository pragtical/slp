-doc """
Erlang/OTP stdlib module. Call its exports as `io_ansi:Function(Args)`.
""".
-module(io_ansi).

  -doc """
  Enable the alternate characters set mode
  """.
  -spec alternate_character_set_mode() -> unicode:chardata().

  -doc """
  Disable the alternate characters set mode
  """.
  -spec alternate_character_set_mode_off() -> unicode:chardata().

  -doc """
  Activate the alternate screen buffer.
  """.
  -spec alternate_screen() -> unicode:chardata().

  -doc """
  Deactivate the alternate screen.
  """.
  -spec alternate_screen_off() -> unicode:chardata().

  -doc """
  Change background color to index color. Index 0-15 are equivilant to the named colors in background_color/0 in the order that they are listed.
  """.
  -spec background(Index :: 0..255 | 0..87 | color_atom()) -> unicode:chardata().

  -doc """
  Change background color to RGB color.
  """.
  -spec background(0..255, 0..255, 0..255) -> unicode:chardata().

  -doc """
  Change foreground (aka text) color to black.
  """.
  -spec black() -> unicode:chardata().

  -doc """
  Change background color to black.
  """.
  -spec black_background() -> unicode:chardata().

  -doc """
  Change underline color to black. Not widely supported.
  """.
  -spec black_underline() -> unicode:chardata().

  -doc """
  Turn on blink text style. Not widely supported.
  """.
  -spec blink() -> unicode:chardata().

  -doc """
  Turn off blink text style.
  """.
  -spec blink_off() -> unicode:chardata().

  -doc """
  Change foreground (aka text) color to blue.
  """.
  -spec blue() -> unicode:chardata().

  -doc """
  Change background color to blue.
  """.
  -spec blue_background() -> unicode:chardata().

  -doc """
  Change underline color to blue. Not widely supported.
  """.
  -spec blue_underline() -> unicode:chardata().

  -doc """
  Turn on bold text style.
  """.
  -spec bold() -> unicode:chardata().

  -doc """
  Turn off bold text style.
  """.
  -spec bold_off() -> unicode:chardata().

  -doc """
  Clear screen and set cursor to home.
  """.
  -spec clear() -> unicode:chardata().

  -doc """
  Change foreground (aka text) color to index color. Index 0-15 are equivalent to the named colors in foreground_color/0 in the order that they are listed.
  """.
  -spec color(Index :: 0..255 | 0..87 | color_atom()) -> unicode:chardata().

  -doc """
  Change foreground (aka text) color to RGB color.
  """.
  -spec color(0..255, 0..255, 0..255) -> unicode:chardata().

  -doc """
  Convert a color atom to its corresponding index (0-15).
  """.
  -spec color_name_to_index(Color :: color_atom()) -> 0..15.

  -doc """
  Turn on curly underline text style. Not widely supported.
  """.
  -spec curly_underline() -> unicode:chardata().

  -doc """
  Move the cursor to the given position. Position 0,0 is at the top left of the terminal.
  """.
  -spec cursor(Line :: integer(), Column :: integer()) -> unicode:chardata().

  -doc """
  Move the cursor backward N characters.
  """.
  -spec cursor_backward() -> unicode:chardata().

  -doc """
  Move the cursor backward N characters.
  """.
  -spec cursor_backward(N :: integer()) -> unicode:chardata().

  -doc """
  Move the cursor down one line.
  """.
  -spec cursor_down() -> unicode:chardata().

  -doc """
  Move the cursor down N lines.
  """.
  -spec cursor_down(N :: integer()) -> unicode:chardata().

  -doc """
  Move the cursor forward one character.
  """.
  -spec cursor_forward() -> unicode:chardata().

  -doc """
  Move the cursor forward N characters.
  """.
  -spec cursor_forward(N :: integer()) -> unicode:chardata().

  -doc """
  Get the current cursor position as {Row, Column}. Example:
  """.
  -spec cursor_get_position() -> {Row :: non_neg_integer(), Column :: non_neg_integer()} | {error, string()}.

  -doc """
  Hide the cursor.
  """.
  -spec cursor_hide() -> unicode:chardata().

  -doc """
  Move the cursor to the start of the current line.
  """.
  -spec cursor_home() -> unicode:chardata().

  -doc """
  Move the cursor to column X.
  """.
  -spec cursor_horizontal_absolute(X :: integer()) -> unicode:chardata().

  -doc """
  Move the cursor to line X and column Y. Position 1,1 is at the top left of the terminal.
  """.
  -spec cursor_horizontal_vertical(X :: integer(), Y :: integer()) -> unicode:chardata().

  -doc """
  Move the cursor relative to its current position.
  """.
  -spec cursor_move(DeltaLine :: integer(), DeltaColumn :: integer()) -> unicode:chardata().

  -doc """
  Move the cursor down one line and then returns it to home.
  """.
  -spec cursor_next_line() -> unicode:chardata().

  -doc """
  Move the cursor up one line and then returns it to home.
  """.
  -spec cursor_previous_line() -> unicode:chardata().

  -doc """
  Instruct the terminal to report the current cursor position.
  """.
  -spec cursor_report_position() -> unicode:chardata().

  -doc """
  Restore a saved cursor position.
  """.
  -spec cursor_restore() -> unicode:chardata().

  -doc """
  Save the current cursor position.
  """.
  -spec cursor_save() -> unicode:chardata().

  -doc """
  Show the cursor.
  """.
  -spec cursor_show() -> unicode:chardata().

  -doc """
  Move the cursor up one line.
  """.
  -spec cursor_up() -> unicode:chardata().

  -doc """
  Move the cursor up N lines.
  """.
  -spec cursor_up(N :: integer()) -> unicode:chardata().

  -doc """
  Move the cursor to line X.
  """.
  -spec cursor_vertical_absolute(X :: integer()) -> unicode:chardata().

  -doc """
  Change foreground (aka text) color to cyan.
  """.
  -spec cyan() -> unicode:chardata().

  -doc """
  Change background color to cyan.
  """.
  -spec cyan_background() -> unicode:chardata().

  -doc """
  Change underline color to cyan. Not widely supported.
  """.
  -spec cyan_underline() -> unicode:chardata().

  -doc """
  Turn on dashed underline text style. Not widely supported.
  """.
  -spec dashed_underline() -> unicode:chardata().

  -doc """
  Change background color to the default color.
  """.
  -spec default_background() -> unicode:chardata().

  -doc """
  Change foreground (aka text) color to the default color.
  """.
  -spec default_color() -> unicode:chardata().

  -doc """
  Reset underline color to the default.
  """.
  -spec default_underline_color() -> unicode:chardata().

  -doc """
  Delete 1 character at cursor.
  """.
  -spec delete_character() -> unicode:chardata().

  -doc """
  Delete Chars characters at cursor by shifting the text Chars characters to the left.
  """.
  -spec delete_character(Chars :: integer()) -> unicode:chardata().

  -doc """
  Delete 1 line at cursor.
  """.
  -spec delete_line() -> unicode:chardata().

  -doc """
  Delete Lines lines at cursor.
  """.
  -spec delete_line(Lines :: integer()) -> unicode:chardata().

  -doc """
  Tell the terminal emulator to report its device attributes.
  """.
  -spec device_report_attributes() -> unicode:chardata().

  -doc """
  Turn on dim text style. Not widely supported.
  """.
  -spec dim() -> unicode:chardata().

  -doc """
  Turn off dim text style.
  """.
  -spec dim_off() -> unicode:chardata().

  -doc """
  Turn on dotted underline text style. Not widely supported.
  """.
  -spec dotted_underline() -> unicode:chardata().

  -doc """
  Turn on double underline text style. Not widely supported.
  """.
  -spec double_underline() -> unicode:chardata().

  -doc """
  Check if io:user/0 can interpret ANSI escape sequences.
  """.
  -spec enabled() -> boolean().

  -doc """
  Check if Device can interpret ANSI escape sequences.
  """.
  -spec enabled(io:device()) -> boolean().

  -doc """
  Erase Chars characters at cursor by making Chars characters before the cursor blank.
  """.
  -spec erase_character(Chars :: integer()) -> unicode:chardata().

  -doc """
  Clear screen after cursor.
  """.
  -spec erase_display() -> unicode:chardata().

  -doc """
  Erase line at cursor.
  """.
  -spec erase_line() -> unicode:chardata().

  -doc """
  Equivalent to format(Format, []).
  """.
  -spec format(format()) -> unicode:unicode_binary().

  -doc """
  Equivalent to format(Format, Data, []).
  """.
  -spec format(format(), Data :: [term()]) -> unicode:unicode_binary().

  -doc """
  Returns a character list that represents Data formatted in accordance with Format.
  """.
  -spec format(format(), Data :: [term()], options()) -> unicode:unicode_binary().

  -doc """
  Equivalent to fwrite(standard_io, Format, [], []).
  """.
  -spec fwrite(Format :: format()) -> ok.

  -doc """
  Equivalent to fwrite(standard_io, Format, Data, []).
  """.
  -spec fwrite(Format :: format(), [term()]) -> ok.

  -doc """
  Equivalent to fwrite(standard_io, Format, Data, Options).
  """.
  -spec fwrite(Format :: format(), [term()], options()) -> ok.

  -doc """
  Writes the items in Data on the IoDevice in accordance with Format.
  """.
  -spec fwrite(IODevice :: io:device(), Format :: format(), [term()], options()) -> ok.

  -doc """
  Change foreground (aka text) color to green.
  """.
  -spec green() -> unicode:chardata().

  -doc """
  Change background color to green.
  """.
  -spec green_background() -> unicode:chardata().

  -doc """
  Change underline color to green. Not widely supported.
  """.
  -spec green_underline() -> unicode:chardata().

  -doc """
  Stop emitting a hyperlink.
  """.
  -spec hyperlink_reset() -> unicode:chardata().

  -doc """
  Equivalent to hyperlink_start(URL, []).
  """.
  -spec hyperlink_start(uri_string:uri_string()) -> unicode:chardata().

  -doc """
  Start a hyperlink pointing to the given URL using Params.
  """.
  -spec hyperlink_start(uri_string:uri_string(), [{Key :: unicode:chardata(), Value :: unicode:chardata()}]) -> unicode:chardata().

  -doc """
  Insert Chars at cursor.
  """.
  -spec insert_character(Chars :: integer()) -> unicode:chardata().

  -doc """
  Insert 1 line at cursor.
  """.
  -spec insert_line() -> unicode:chardata().

  -doc """
  Insert Lines lines at cursor.
  """.
  -spec insert_line(Lines :: integer()) -> unicode:chardata().

  -doc """
  Turn on inverse text style.
  """.
  -spec inverse() -> unicode:chardata().

  -doc """
  Turn off inverse text style.
  """.
  -spec inverse_off() -> unicode:chardata().

  -doc """
  Turn on invisible text style. Not widely supported.
  """.
  -spec invisible() -> unicode:chardata().

  -doc """
  Turn off invisible text style.
  """.
  -spec invisible_off() -> unicode:chardata().

  -doc """
  Turn on italic text style. Not widely supported.
  """.
  -spec italic() -> unicode:chardata().

  -doc """
  Turn off italic text style.
  """.
  -spec italic_off() -> unicode:chardata().

  -doc """
  Enable keypad transmit mode.
  """.
  -spec keypad_transmit_mode() -> unicode:chardata().

  -doc """
  Disable keypad transmit mode.
  """.
  -spec keypad_transmit_mode_off() -> unicode:chardata().

  -doc """
  Change foreground (aka text) color to light black.
  """.
  -spec light_black() -> unicode:chardata().

  -doc """
  Change background color to light black.
  """.
  -spec light_black_background() -> unicode:chardata().

  -doc """
  Change underline color to light black. Not widely supported.
  """.
  -spec light_black_underline() -> unicode:chardata().

  -doc """
  Change foreground (aka text) color to light blue.
  """.
  -spec light_blue() -> unicode:chardata().

  -doc """
  Change background color to light blue.
  """.
  -spec light_blue_background() -> unicode:chardata().

  -doc """
  Change underline color to light blue. Not widely supported.
  """.
  -spec light_blue_underline() -> unicode:chardata().

  -doc """
  Change foreground (aka text) color to light cyan.
  """.
  -spec light_cyan() -> unicode:chardata().

  -doc """
  Change background color to light cyan.
  """.
  -spec light_cyan_background() -> unicode:chardata().

  -doc """
  Change underline color to light cyan. Not widely supported.
  """.
  -spec light_cyan_underline() -> unicode:chardata().

  -doc """
  Change foreground (aka text) color to light green.
  """.
  -spec light_green() -> unicode:chardata().

  -doc """
  Change background color to light green.
  """.
  -spec light_green_background() -> unicode:chardata().

  -doc """
  Change underline color to light green. Not widely supported.
  """.
  -spec light_green_underline() -> unicode:chardata().

  -doc """
  Change foreground (aka text) color to light magenta.
  """.
  -spec light_magenta() -> unicode:chardata().

  -doc """
  Change background color to light magenta.
  """.
  -spec light_magenta_background() -> unicode:chardata().

  -doc """
  Change underline color to light magenta. Not widely supported.
  """.
  -spec light_magenta_underline() -> unicode:chardata().

  -doc """
  Change foreground (aka text) color to light red.
  """.
  -spec light_red() -> unicode:chardata().

  -doc """
  Change background color to light red.
  """.
  -spec light_red_background() -> unicode:chardata().

  -doc """
  Change underline color to light red. Not widely supported.
  """.
  -spec light_red_underline() -> unicode:chardata().

  -doc """
  Change foreground (aka text) color to light white.
  """.
  -spec light_white() -> unicode:chardata().

  -doc """
  Change background color to light white.
  """.
  -spec light_white_background() -> unicode:chardata().

  -doc """
  Change underline color to light white. Not widely supported.
  """.
  -spec light_white_underline() -> unicode:chardata().

  -doc """
  Change foreground (aka text) color to light yellow.
  """.
  -spec light_yellow() -> unicode:chardata().

  -doc """
  Change background color to light yellow.
  """.
  -spec light_yellow_background() -> unicode:chardata().

  -doc """
  Change underline color to light yellow. Not widely supported.
  """.
  -spec light_yellow_underline() -> unicode:chardata().

  -doc """
  Change foreground (aka text) color to magenta.
  """.
  -spec magenta() -> unicode:chardata().

  -doc """
  Change background color to magenta.
  """.
  -spec magenta_background() -> unicode:chardata().

  -doc """
  Change underline color to magenta. Not widely supported.
  """.
  -spec magenta_underline() -> unicode:chardata().

  -doc """
  Modify the color referenced by Index to be RGB.
  """.
  -spec modify_color(Index :: 0..255, R :: 0..255, G :: 0..255, B :: 0..255) -> unicode:chardata().

  -doc """
  Turn on overline text style.
  """.
  -spec overline() -> unicode:chardata().

  -doc """
  Turn off overline text style.
  """.
  -spec overline_off() -> unicode:chardata().

  -doc """
  Change foreground (aka text) color to red.
  """.
  -spec red() -> unicode:chardata().

  -doc """
  Change background color to red.
  """.
  -spec red_background() -> unicode:chardata().

  -doc """
  Change underline color to red. Not widely supported.
  """.
  -spec red_underline() -> unicode:chardata().

  -doc """
  Equivalent to render(Data, []).
  """.
  -spec render([vts() | unicode:chardata()]) -> unicode:chardata().

  -doc """
  Renders terminal sequences in Data.
  """.
  -spec render([vts() | unicode:chardata()], options()) -> unicode:chardata().

  -doc """
  Reset virtual terminal sequences to their original state.
  """.
  -spec reset() -> unicode:chardata().

  -doc """
  Move the cursor up one line, but keeps the cursor on the same location on the screen by scrolling the screen down.
  """.
  -spec reverse_index() -> unicode:chardata().

  -doc """
  Scan the string for virtial terminal sequences.
  """.
  -spec scan(unicode:chardata()) -> [unicode:unicode_binary() | vts() | {csi, unicode:unicode_binary()}].

  -doc """
  Scroll the screen backward 1 step.
  """.
  -spec scroll_backward() -> unicode:chardata().

  -doc """
  Scroll the screen backward N step.
  """.
  -spec scroll_backward(Steps :: integer()) -> unicode:chardata().

  -doc """
  Change the scolling region to be from Line1 to Line2.
  """.
  -spec scroll_change_region(Line1 :: integer(), Line2 :: integer()) -> unicode:chardata().

  -doc """
  Scroll the screen forward 1 step.
  """.
  -spec scroll_forward() -> unicode:chardata().

  -doc """
  Scroll the screen forward N step.
  """.
  -spec scroll_forward(N :: integer()) -> unicode:chardata().

  -doc """
  Turn on strikethrough text style. Not widely supported.
  """.
  -spec strikethrough() -> unicode:chardata().

  -doc """
  Turn off strikethrough text style.
  """.
  -spec strikethrough_off() -> unicode:chardata().

  -doc """
  Move cursor one tab forward.
  """.
  -spec tab() -> unicode:chardata().

  -doc """
  Move cursor one tab backward.
  """.
  -spec tab_backward() -> unicode:chardata().

  -doc """
  Clear any tab location at the current cursor location.
  """.
  -spec tab_clear() -> unicode:chardata().

  -doc """
  Clear all tab locations.
  """.
  -spec tab_clear_all() -> unicode:chardata().

  -doc """
  Set a new tab location at the current cursor location.
  """.
  -spec tab_set() -> unicode:chardata().

  -doc """
  Returns true if the terminfo capability is available, otherwise false.
  """.
  -spec tigetflag(TermInfoCapName :: string()) -> boolean().

  -doc """
  Returns the number representing a terminfo capability.
  """.
  -spec tigetnum(TermInfoCapName :: string()) -> -1 | non_neg_integer().

  -doc """
  Returns information about all available terminfo capabilities. See the terminfo documentation for details on each.
  """.
  -spec tinfo() -> #{bool := [#{code := string(), name := string(), full_name := string()}]}.

  -doc """
  Equivalent to tput(TermInfoCap, []).
  """.
  -spec tput(TermInfoCap :: string()) -> unicode:unicode_binary().

  -doc """
  Returns the string representing the action taken by the given terminal capability.
  """.
  -spec tput(TermInfoCapName :: string(), Args :: [integer()]) -> unicode:unicode_binary().

  -doc """
  Turn on underline text style.
  """.
  -spec underline() -> unicode:chardata().

  -doc """
  Set underline color to a named color or index color. Not widely supported.
  """.
  -spec underline_color(Index :: 0..255 | color_atom()) -> unicode:chardata().

  -doc """
  Set underline color to RGB color. Not widely supported.
  """.
  -spec underline_color(0..255, 0..255, 0..255) -> unicode:chardata().

  -doc """
  Turn off underline text style.
  """.
  -spec underline_off() -> unicode:chardata().

  -doc """
  Change foreground (aka text) color to white.
  """.
  -spec white() -> unicode:chardata().

  -doc """
  Change background color to white.
  """.
  -spec white_background() -> unicode:chardata().

  -doc """
  Change underline color to white. Not widely supported.
  """.
  -spec white_underline() -> unicode:chardata().

  -doc """
  Change foreground (aka text) color to yellow.
  """.
  -spec yellow() -> unicode:chardata().

  -doc """
  Change background color to yellow.
  """.
  -spec yellow_background() -> unicode:chardata().

  -doc """
  Change underline color to yellow. Not widely supported.
  """.
  -spec yellow_underline() -> unicode:chardata().
