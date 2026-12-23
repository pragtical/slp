// `clipboard` provides access to the platform's clipboard mechanism. You can use it to read from the system clipboard, and write to it from your applications.
module clipboard

  // check_availability returns true if the clipboard is ready to be used.
  pub fn (s Clipboard) check_availability() bool

  // check_ownership returns `true` if the `Clipboard` has the content ownership.
  pub fn (s Clipboard) check_ownership() bool

  // clear empties the clipboard contents.
  pub fn (s Clipboard) clear()

  // clear_all clears the clipboard.
  pub fn (s Clipboard) clear_all()

  // copy copies `text` into the clipboard.
  pub fn (s Clipboard) copy(text string) bool

  // destroy destroys the clipboard and frees its resources.
  pub fn (s Clipboard) destroy()

  // free releases all memory associated with the clipboard instance.
  pub fn (s Clipboard) free()

  // get_text retrieves the contents of the system clipboard.
  // This is often associated with a *paste* action (`Ctrl` + `V`).
  pub fn (s Clipboard) get_text() string

  // has_ownership returns true if the contents of the clipboard were created by this clipboard instance.
  pub fn (s Clipboard) has_ownership() bool

  // is_available returns `true` if the clipboard is available for use.
  pub fn (s Clipboard) is_available() bool

  // paste returns current entry as a `string` from the clipboard.
  pub fn (s Clipboard) paste() string

  // set_text transfers `text` to the system clipboard.
  // This is often associated with a *copy* action (`Ctrl` + `C`).
  pub fn (s Clipboard) set_text(text string) bool

  // new returns a new `Clipboard` instance allocated on the heap.
  // The `Clipboard` resources can be released with `free()`
  pub fn new() &Clipboard

  // new_primary returns a new X11 `PRIMARY` type `Clipboard` instance allocated on the heap.
  // Please note: new_primary only works on X11 based systems.
  pub fn new_primary() &Clipboard

  // Clipboard represents a system clipboard.
  //
  // System "copy" and "paste" actions utilize the clipboard for temporary storage.
  pub struct Clipboard {
  }

  // Clipboard represents a system clipboard.
  //
  // System "copy" and "paste" actions utilize the clipboard for temporary storage.
  pub type Clipboard
