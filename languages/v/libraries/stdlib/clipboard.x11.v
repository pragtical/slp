// Use `import clipboard.x11` for x11 support. The module provides `new_clipboard`, `new_primary`, `C` and `Clipboard`.
module x11

  // X11 property/selection constants
  pub const C

  // check_availability returns `true` if the clipboard is available for use.
  pub fn (s Clipboard) check_availability() bool

  // clear clears the clipboard (sets it to an empty string).
  pub fn (s Clipboard) clear()

  // free releases the clipboard resources.
  pub fn (s Clipboard) free()

  // get_text returns the current entry as a `string` from the clipboard.
  pub fn (s Clipboard) get_text() string

  // has_ownership returns `true` if the `Clipboard` has the content ownership.
  pub fn (s Clipboard) has_ownership() bool

  // set_text stores `text` in the system clipboard.
  pub fn (s Clipboard) set_text(text string) bool

  // new_clipboard returns a new `Clipboard` instance allocated on the heap.
  // The `Clipboard` resources can be released with `free()`
  pub fn new_clipboard() &Clipboard

  // new_primary returns a new X11 `PRIMARY` type `Clipboard` instance allocated on the heap.
  // Please note: new_primary only works on X11 based systems.
  pub fn new_primary() &Clipboard

  // X11 types are defined by X11 headers
  // For V check mode, we need to define C.Display
  pub struct C {
  pub:

    // opaque - actual definition from X11 headers
    _ int
    // Display associated with `C`. Defaults to `unsafe { nil }`.
    display &C.Display
    // Owner of `C`. X11 types are defined by X11 headers For V check mode, we need to define C.Display
    owner Window
    // Property of `C`. X11 types are defined by X11 headers For V check mode, we need to define C.Display
    property Atom
    // Requestor of `C`. X11 types are defined by X11 headers For V check mode, we need to define C.Display
    requestor Window
    // Selection of `C`. X11 types are defined by X11 headers For V check mode, we need to define C.Display
    selection Atom
    // Target of `C`. X11 types are defined by X11 headers For V check mode, we need to define C.Display
    target Atom
    // Time of `C`. X11 types are defined by X11 headers For V check mode, we need to define C.Display
    time Time
    // Type of `C`. X11 types are defined by X11 headers For V check mode, we need to define C.Display
    type int
    // Window of `C`. X11 types are defined by X11 headers For V check mode, we need to define C.Display
    window Window
  }
  // Represents clipboard in `clipboard.x11`. Returned by `x11.new_clipboard()` and `x11.new_primary()`.
  pub struct Clipboard {
  }
