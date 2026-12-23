// The `readline` module lets you await and read user input from a terminal in an easy and structured manner.
module readline

  // disable_raw_mode disables the raw mode of the terminal.
  // For a description of raw mode please see the `enable_raw_mode` method.
  pub fn (s Readline) disable_raw_mode()

  // enable_raw_mode enables the raw mode of the terminal.
  // In raw mode all key presses are directly sent to the program and no interpretation is done.
  // Please note that `enable_raw_mode` catches the `SIGUSER` (CTRL + C) signal.
  // For a method that does please see `enable_raw_mode_nosig`.
  pub fn (s Readline) enable_raw_mode()

  // enable_raw_mode_nosig enables the raw mode of the terminal.
  // In raw mode all key presses are directly sent to the program and no interpretation is done.
  // Please note that `enable_raw_mode_nosig` does not catch the `SIGUSER` (CTRL + C) signal
  // as opposed to `enable_raw_mode`.
  pub fn (s Readline) enable_raw_mode_nosig()

  // read_char reads a single character.
  pub fn (s Readline) read_char() !int

  // read_line does the same as `read_line_utf8` but returns user input as a `string`.
  // (As opposed to `[]rune` returned by `read_line_utf8`).
  pub fn (s Readline) read_line(prompt string) !string

  // Only use standard os.get_line
  // Need implementation for readline capabilities
  //
  // read_line_utf8 blocks execution in a loop and awaits user input
  // characters from a terminal until `EOF` or `Enter` key is encountered
  // in the input stream.
  // read_line_utf8 returns the complete UTF-8 input line as an UTF-32 encoded `[]rune` or
  // an error if the line is empty.
  // The `prompt` `string` is output as a prefix text for the input capturing.
  // read_line_utf8 is the main method of the `readline` module and `Readline` struct.
  pub fn (s Readline) read_line_utf8(prompt string) ![]rune

  // read_line does the same as `read_line_utf8` but returns user input as a `string`.
  // (As opposed to `[]rune` as returned by `read_line_utf8`).
  // NOTE that this version of `read_line` is a standalone function without
  // persistent functionalities (e.g. history).
  pub fn read_line(prompt string) !string

  // read_line_utf8 blocks execution in a loop and awaits user input
  // characters from a terminal until `EOF` or `Enter` key is encountered
  // in the input stream.
  // read_line_utf8 returns the complete UTF-8 input line as an UTF-32 encoded `[]rune` or
  // an error if the line is empty.
  // The `prompt` `string` is output as a prefix text for the input capturing.
  // read_line_utf8 is the main method of the `readline` module and `Readline` struct.
  // NOTE that this version of `read_line_utf8` is a standalone function without
  // persistent functionalities (e.g. history).
  pub fn read_line_utf8(prompt string) ![]rune

  // Readline is the key struct for reading and holding user input via a terminal.
  pub struct Readline {
  pub:
    // Completion callback of `Readline`. Defaults to `unsafe { nil }`.
    completion_callback fn (string) []string
    // Completion list of `Readline`. Iterate over `obj.completion_list` or inspect `obj.completion_list.len` before indexing.
    completion_list []string

    // Line being edited
    current []rune

    // Cursor position
    cursor int
    // Cursor row offset of `Readline`. Readline is the key struct for reading and holding user input via a terminal.
    cursor_row_offset int
    // Whether `Readline` is raw. Example initializer: `is_raw: true`. Used by `enable_raw_mode()` and `enable_raw_mode_nosig()`.
    is_raw bool
    // Whether `Readline` is tty. Used by `enable_raw_mode()` and `enable_raw_mode_nosig()`.
    is_tty bool
    // Last completion offset of `Readline`. Readline is the key struct for reading and holding user input via a terminal.
    last_completion_offset int
    // Last prefix completion of `Readline`. Iterate over `obj.last_prefix_completion` or inspect `obj.last_prefix_completion.len` before indexing.
    last_prefix_completion []rune

    // Linux
    orig_termios termios.Termios
    // Flag indicating overwrite for `Readline`.
    overwrite bool
    // Previous lines of `Readline`. Used by `read_line_utf8()`.
    previous_lines [][]rune
    // Prompt of `Readline`. Used by `read_line_utf8()`.
    prompt string
    // Prompt offset of `Readline`. Used by `read_line_utf8()`.
    prompt_offset int
    // Search index of `Readline`. Used by `read_line_utf8()`.
    search_index int

    // skip the empty lines when calling .history_previous()
    skip_empty bool
  }
