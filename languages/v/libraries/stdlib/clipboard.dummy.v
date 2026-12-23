// Use `import clipboard.dummy` for dummy support. The module provides `new_clipboard`, `new_primary` and `Clipboard`.
module dummy

  // check_availability returns true if the clipboard is ready to be used.
  pub fn (s Clipboard) check_availability() bool

  // clear empties the clipboard contents.
  pub fn (s Clipboard) clear()

  // free releases all memory associated with the clipboard instance.
  pub fn (s Clipboard) free()

  // get_text retrieves the contents of the system clipboard.
  // This is often associated with a *paste* action (`Ctrl` + `V`).
  pub fn (s Clipboard) get_text() string

  // has_ownership returns true if the contents of the clipboard were created by this clipboard instance.
  pub fn (s Clipboard) has_ownership() bool

  // set_text transfers `text` to the system clipboard.
  // This is often associated with a *copy* action (`Ctrl` + `C`).
  pub fn (s Clipboard) set_text(text string) bool

  // new_clipboard returns a new `Clipboard` instance allocated on the heap.
  // The `Clipboard` resources can be released with `free()`
  pub fn new_clipboard() &Clipboard

  // new_primary returns a new X11 `PRIMARY` type `Clipboard` instance allocated on the heap.
  // Please note: new_primary only works on X11 based systems.
  pub fn new_primary() &Clipboard

  // Clipboard represents a system clipboard.
  //
  // System "copy" and "paste" actions utilize the clipboard for temporary storage.
  pub struct Clipboard {
  }
