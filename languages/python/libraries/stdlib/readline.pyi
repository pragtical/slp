"""
GNU readline interface.
"""

def parse_and_bind(string: str, /) -> None:
  """
  Execute the init line provided in the *string* argument. This calls
  """
  ...

def read_init_file(filename: StrOrBytesPath | None=None, /) -> None:
  """
  Execute a readline initialization file. The default filename is the last filename used. This calls !rl_read_init_file` in the underlying library. It raises an `auditing event `open` with the file name if given, and `"<readline_init_file>"` otherwise, regardless of which file the library resolves.
  """
  ...

def get_line_buffer() -> str:
  """
  Return the current contents of the line buffer (`!rl_line_buffer` in the underlying library).
  """
  ...

def insert_text(string: str, /) -> None:
  """
  Insert text into the line buffer at the cursor position.  This calls
  """
  ...

def redisplay() -> None:
  """
  Change what's displayed on the screen to reflect the current contents of the line buffer.  This calls `!rl_redisplay` in the underlying library.
  """
  ...

def read_history_file(filename: StrOrBytesPath | None=None, /) -> None:
  """
  Load a readline history file, and append it to the history list. The default filename is `/.history`.  This calls
  """
  ...

def write_history_file(filename: StrOrBytesPath | None=None, /) -> None:
  """
  Save the history list to a readline history file, overwriting any existing file.  The default filename is `/.history`.  This calls
  """
  ...

def append_history_file(nelements: int, filename: StrOrBytesPath | None=None, /) -> None:
  """
  Append the last *nelements* items of history to a file.  The default filename is
  """
  ...

def get_history_length() -> int:
  """
  Set or return the desired number of lines to save in the history file. The `write_history_file` function uses this value to truncate the history file, by calling `!history_truncate_file` in the underlying library.  Negative values imply unlimited history file size.
  """
  ...

def set_history_length(length: int, /) -> None:
  """
  Set or return the desired number of lines to save in the history file. The `write_history_file` function uses this value to truncate the history file, by calling `!history_truncate_file` in the underlying library. Negative values imply unlimited history file size.
  """
  ...

def clear_history() -> None:
  """
  Clear the current history.  This calls `!clear_history` in the underlying library.  The Python function only exists if Python was compiled for a version of the library that supports it.
  """
  ...

def get_current_history_length() -> int:
  """
  Return the number of items currently in the history.  (This is different from
  """
  ...

def get_history_item(index: int, /) -> str:
  """
  Return the current contents of history item at *index*.  The item index is one-based.  This calls `!history_get` in the underlying library.
  """
  ...

def remove_history_item(pos: int, /) -> None:
  """
  Remove history item specified by its position from the history. The position is zero-based.  This calls `!remove_history` in the underlying library.
  """
  ...

def replace_history_item(pos: int, line: str, /) -> None:
  """
  Replace history item specified by its position with *line*. The position is zero-based.  This calls `!replace_history_entry` in the underlying library.
  """
  ...

def add_history(string: str, /) -> None:
  """
  Append *line* to the history buffer, as if it was the last line typed. This calls `!add_history` in the underlying library.
  """
  ...

def set_auto_history(enabled: bool, /) -> None:
  """
  Enable or disable automatic calls to `!add_history` when reading input via readline.  The *enabled* argument should be a Boolean value that when true, enables auto history, and that when false, disables auto history.
  """
  ...

def set_startup_hook(function: Callable[[], object] | None=None, /) -> None:
  """
  Set or remove the function invoked by the `!rl_startup_hook` callback of the underlying library.  If *function* is specified, it will be used as the new hook function; if omitted or `None`, any function already installed is removed.  The hook is called with no arguments just before readline prints the first prompt.
  """
  ...

def set_pre_input_hook(function: Callable[[], object] | None=None, /) -> None:
  """
  Set or remove the function invoked by the `!rl_pre_input_hook` callback of the underlying library.  If *function* is specified, it will be used as the new hook function; if omitted or `None`, any function already installed is removed.  The hook is called with no arguments after the first prompt has been printed and just before readline starts reading input characters.  This function only exists if Python was compiled for a version of the library that supports it.
  """
  ...

def set_completer(function: _Completer | None=None, /) -> None:
  """
  Set or remove the completer function.  If *function* is specified, it will be used as the new completer function; if omitted or `None`, any completer function already installed is removed.  The completer function is called as `function(text, state)`, for *state* in `0`, `1`, `2`, ..., until it returns a non-string value.  It should return the next possible completion starting with *text*.
  """
  ...

def get_completer() -> _Completer | None:
  """
  Get the completer function, or `None` if no completer function has been set.
  """
  ...

def get_completion_type() -> int:
  """
  Get the type of completion being attempted.  This returns the
  """
  ...

def get_begidx() -> int:
  """
  Get the beginning or ending index of the completion scope. These indexes are the *start* and *end* arguments passed to the
  """
  ...

def get_endidx() -> int:
  """
  Get the beginning or ending index of the completion scope. These indexes are the *start* and *end* arguments passed to the `!rl_attempted_completion_function` callback of the underlying library. The values may be different in the same input editing scenario based on the underlying C readline implementation. Ex: libedit is known to behave differently than libreadline.
  """
  ...

def set_completer_delims(string: str, /) -> None:
  """
  Set or get the word delimiters for completion.  These determine the start of the word to be considered for completion (the completion scope). These functions access the `!rl_completer_word_break_characters` variable in the underlying library.
  """
  ...

def get_completer_delims() -> str:
  """
  Set or get the word delimiters for completion. These determine the start of the word to be considered for completion (the completion scope). These functions access the `!rl_completer_word_break_characters` variable in the underlying library.
  """
  ...

def set_completion_display_matches_hook(function: _CompDisp | None=None, /) -> None:
  """
  Set or remove the completion display function.  If *function* is specified, it will be used as the new completion display function; if omitted or `None`, any completion display function already installed is removed.  This sets or clears the
  """
  ...

backend: Literal['readline', 'editline']
"""
The name of the underlying Readline library being used, either `"readline"` or `"editline"`.
"""
