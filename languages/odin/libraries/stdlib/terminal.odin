import "core:terminal"

// Use `import "core:terminal"` for terminal support. The module provides `fini_terminal`, `get_environment_color`, `get_is_dumb` and `get_no_color`.
package terminal
  // Fini terminal for `terminal`. [Source](https://github.com/odin-lang/Odin/blob/master/core/terminal/internal_os.odin#L89)
  fini_terminal :: proc()
  // Read environment color for `terminal`.
  get_environment_color :: proc() -> Color_Depth
  // Read is dumb for `terminal`.
  get_is_dumb :: proc() -> bool
  // Read no color for `terminal`.
  get_no_color :: proc() -> bool

  // Returns the width(columns) and height(rows) of the current terminal window.
  get_terminal_size :: proc() -> (width, height: int, ok: bool)
  // Init terminal for `terminal`. [Source](https://github.com/odin-lang/Odin/blob/master/core/terminal/internal_os.odin#L74)
  init_terminal :: proc()

  // Returns true if the `File` is attached to a terminal.
  is_terminal :: proc(f: $T) -> bool

  // Sets a termination handler to handle CTRL+C like signals.
  set_termination_handler :: proc(handler: Termination_Handler, user_data: rawptr) -> bool
