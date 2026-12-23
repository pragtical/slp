// A V module for designing terminal UI apps
module ui
  // Color table in `term.ui`, defined as `init_color_table()`.
  pub const color_table
  // Select one of the direction alternatives in `term.ui`. Use the named variants when matching a value.
  pub enum Direction
  // Select one of the event type alternatives in `term.ui`. Use the named variants when matching a value.
  pub enum EventType
  // Select one of the key code alternatives in `term.ui`. Use the named variants when matching a value.
  pub enum KeyCode
  // Select one of the modifiers alternatives in `term.ui`. Use the named variants when matching a value.
  pub enum Modifiers
  // Select one of the mouse button alternatives in `term.ui`. Use the named variants when matching a value.
  pub enum MouseButton

  // hex returns `c`'s RGB color in hex format.
  pub fn (s Color) hex() string

  // bold sets the character state to bold.
  pub fn (s Context) bold()

  // clear erases the entire terminal window and any saved lines.
  pub fn (s Context) clear()

  // draw_dashed_line draws a dashed line segment, starting at point `x`,`y`, and ending at point `x2`,`y2`.
  pub fn (s Context) draw_dashed_line(x int, y int, x2 int, y2 int)

  // draw_empty_dashed_rect draws a rectangle with dashed lines, starting at top left `x`,`y`, and ending at bottom right `x2`,`y2`.
  pub fn (s Context) draw_empty_dashed_rect(x int, y int, x2 int, y2 int)

  // draw_empty_rect draws a rectangle with no fill, starting at top left `x`,`y`, and ending at bottom right `x2`,`y2`.
  pub fn (s Context) draw_empty_rect(x int, y int, x2 int, y2 int)

  // draw_line draws a line segment, starting at point `x`,`y`, and ending at point `x2`,`y2`.
  pub fn (s Context) draw_line(x int, y int, x2 int, y2 int)

  // draw_point draws a point at position `x`,`y`.
  pub fn (s Context) draw_point(x int, y int)

  // draw_rect draws a rectangle, starting at top left `x`,`y`, and ending at bottom right `x2`,`y2`.
  pub fn (s Context) draw_rect(x int, y int, x2 int, y2 int)

  // draw_text draws the string `s`, starting from position `x`,`y`.
  pub fn (s Context) draw_text(x int, y int, s string)

  // flush displays the accumulated print buffer to the screen.
  pub fn (s Context) flush()

  // hide_cursor will make the cursor invisible
  pub fn (s Context) hide_cursor()

  // horizontal_separator draws a horizontal separator, spanning the width of the screen.
  pub fn (s Context) horizontal_separator(y int)

  // reset restores the state of all colors and text formats back to their default values.
  pub fn (s Context) reset()

  // reset_bg_color sets the current background color back to it's default value.
  pub fn (s Context) reset_bg_color()

  // reset_color sets the current foreground color back to it's default value.
  pub fn (s Context) reset_color()

  // run starts the windows console or restarts if it was paused.
  pub fn (s Context) run() !

  // set_color sets the current background color used by any succeeding `draw_*` calls.
  pub fn (s Context) set_bg_color(c Color)

  // set_color sets the current foreground color used by any succeeding `draw_*` calls.
  pub fn (s Context) set_color(c Color)

  // set_cursor_position positions the cusor at the given coordinates `x`,`y`.
  pub fn (s Context) set_cursor_position(x int, y int)

  // set_window_title sets the string `s` as the window title.
  pub fn (s Context) set_window_title(s string)

  // show_cursor will make the cursor appear if it is not already visible
  pub fn (s Context) show_cursor()

  // write puts the string `s` into the print buffer.
  pub fn (s Context) write(s string)

  // init initializes the context of a windows console given the `cfg`.
  pub fn init(cfg Config) &Context
  // Represents c in `term.ui`. Refer to the type as `C` in declarations that use this module.
  pub struct C {
  }
  // Represents color in `term.ui`. Pass to `ui.Context.set_bg_color()` and `ui.Context.set_color()`.
  pub struct Color {
  pub:
    // B of `Color`. Example initializer: `b: 3`. Used by `hex()` and `set_color()`.
    b u8
    // G of `Color`. Example initializer: `g: 2`. Used by `hex()` and `set_color()`.
    g u8
    // R of `Color`. Example initializer: `r: 1`. Used by `hex()` and `set_color()`.
    r u8
  }
  // Represents config in `term.ui`. Pass to `ui.init()`.
  pub struct Config {
  pub:

    // Defaults to `256` when omitted from the `Config` initializer.
    buffer_size int
    // Controls capture events for `Config`. Pass to `ui.init()`.
    capture_events bool
    // Set cleanup function when constructing `Config`. Match the option or use `or { ... }` when the field is absent.
    cleanup_fn ?fn (voidptr)
    // Set event function when constructing `Config`. Match the option or use `or { ... }` when the field is absent.
    event_fn ?fn (&Event, voidptr)
    // Set fail function when constructing `Config`. Match the option or use `or { ... }` when the field is absent.
    fail_fn ?fn (string)
    // Set frame function when constructing `Config`. Match the option or use `or { ... }` when the field is absent.
    frame_fn ?fn (voidptr)

    // Defaults to `30` when omitted from the `Config` initializer.
    frame_rate int
    // Controls hide cursor for `Config`. Used by `init()`.
    hide_cursor bool
    // Set init function when constructing `Config`. Match the option or use `or { ... }` when the field is absent.
    init_fn ?fn (voidptr)
    // Controls mouse enabled for `Config`. Example initializer: `mouse_enabled: true`. Used by `init()`.
    mouse_enabled bool

    // All kill signals to set up exit listeners on:
    reset []os.Signal
    // Controls skip init checks for `Config`. Pass to `ui.init()`.
    skip_init_checks bool

    // Defaults to `true` when omitted from the `Config` initializer.
    use_alternate_buffer bool
    // Controls use x11 for `Config`. Pass to `ui.init()`.
    use_x11 bool
    // Set user data when constructing `Config`. Pass to `ui.init()`.
    user_data voidptr
    // Set window title when constructing `Config`. Used by `init()`.
    window_title string
  }
  // Represents context in `term.ui`. Returned by `ui.init()`.
  pub struct Context {
  pub:

    // the initial configuration, passed to ui.init()
    cfg Config
    // Frame count of `Context`. Used by `run()`.
    frame_count u64
    // Window height of `Context`. Returned by `ui.init()`.
    window_height int
    // Window width of `Context`. Used by `horizontal_separator()`.
    window_width int
  }
  // Represents event in `term.ui`. Inspect `ascii`, `button` and `code` on an instance.
  pub struct Event {
  pub:
    // ASCII of `Event`.
    ascii u8
    // Button stored as `MouseButton` on `Event`.
    button MouseButton

    // Keyboard event info
    code KeyCode
    // Direction stored as `Direction` on `Event`.
    direction Direction
    // Height of `Event`.
    height int
    // Modifiers of `Event`. Example initializer: `modifiers: .ctrl`.
    modifiers Modifiers
    // Typ stored as `EventType` on `Event`.
    typ EventType
    // UTF8 of `Event`.
    utf8 string

    // Resized event info
    width int

    // Mouse event info
    x int
    // Y of `Event`.
    y int
  }
