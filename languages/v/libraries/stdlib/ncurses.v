// Thin bindings for the system `ncurses` or `curses` library.
module ncurses

  // addstr writes a string to the default screen at the current cursor position.
  pub fn addstr(text string) int

  // attroff disables an attribute on the default screen.
  pub fn attroff(attr int) int

  // attron enables an attribute on the default screen.
  pub fn attron(attr int) int

  // box draws a border around a window. Pass `0` for the default border characters.
  pub fn box(win Window, vertical int, horizontal int) int

  // cbreak disables line buffering while keeping signal keys active.
  pub fn cbreak() int

  // clear clears the default screen buffer.
  pub fn clear() int

  // color_pair returns the attribute mask for a color pair number.
  pub fn color_pair(pair int) int

  // curs_set changes cursor visibility using the module cursor constants.
  pub fn curs_set(visibility int) int

  // delwin destroys a window created by `newwin`.
  pub fn delwin(win Window) int

  // echo enables terminal echo for characters typed by the user.
  pub fn echo() int

  // endwin restores the terminal after `initscr`.
  pub fn endwin() int

  // getch reads one key code from the default screen.
  pub fn getch() int

  // getmaxx returns the width of a window in columns.
  pub fn getmaxx(win Window) int

  // getmaxy returns the height of a window in rows.
  pub fn getmaxy(win Window) int

  // has_colors reports whether the terminal supports colors.
  pub fn has_colors() bool

  // init_pair defines a foreground/background color pair for use with `color_pair`.
  pub fn init_pair(pair int, fg int, bg int) int

  // initscr initializes the curses screen and returns the default window handle.
  pub fn initscr() Window

  // is_supported reports whether this target has an ncurses backend in the standard library.
  pub fn is_supported() bool

  // key_f returns the key code for function keys like F1, F2, and so on.
  pub fn key_f(n int) int

  // keypad enables or disables keypad processing for a window.
  pub fn keypad(win Window, enabled bool) int

  // mvaddstr moves the cursor on the default screen and writes a string there.
  pub fn mvaddstr(y int, x int, text string) int

  // mvwaddstr moves the cursor in a window and writes a string there.
  pub fn mvwaddstr(win Window, y int, x int, text string) int

  // newwin creates a new curses window.
  pub fn newwin(lines int, cols int, begin_y int, begin_x int) Window

  // nocbreak restores normal line buffering after `cbreak`.
  pub fn nocbreak() int

  // nodelay enables or disables nonblocking reads for a window.
  pub fn nodelay(win Window, enabled bool) int

  // noecho disables terminal echo for characters typed by the user.
  pub fn noecho() int

  // noraw disables raw input mode.
  pub fn noraw() int

  // raw enables raw input mode.
  pub fn raw() int

  // refresh flushes pending changes for the default screen.
  pub fn refresh() int

  // start_color enables ncurses color support.
  pub fn start_color() int

  // stdscr returns the current default screen window handle.
  pub fn stdscr() Window

  // timeout sets the blocking behavior for `getch` on the default screen.
  pub fn timeout(delay int)

  // waddstr writes a string to a specific window at its current cursor position.
  pub fn waddstr(win Window, text string) int

  // wattroff disables an attribute on a specific window.
  pub fn wattroff(win Window, attr int) int

  // wattron enables an attribute on a specific window.
  pub fn wattron(win Window, attr int) int

  // wclear clears a specific window.
  pub fn wclear(win Window) int

  // wgetch reads one key code from a specific window.
  pub fn wgetch(win Window) int

  // wmove moves the cursor inside a specific window.
  pub fn wmove(win Window, y int, x int) int

  // wrefresh flushes pending changes for a specific window.
  pub fn wrefresh(win Window) int

  // wtimeout sets the blocking behavior for `wgetch` on a specific window.
  pub fn wtimeout(win Window, delay int)

  // Window is an opaque handle to an ncurses window.
  pub type Window
