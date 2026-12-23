// `picoev` is a V implementation of picoev, which in turn is "A tiny, lightning fast event loop for network applications".
module picoev

  // max_fds is the maximum number of file descriptors that can be managed.
  // Many sizes depend on it, and some internal arrays are also iterated based on it,
  // so increasing it a lot can slow down looping :-| .
  // It is higher on windows, because if you start a veb/picoev webservice in a thread,
  // the returned file descriptors can be higher than 1024 in value, especially if you
  // also have a webview running in another thread, that also opens its own file descriptors.
  // Note: this works, because on windows we use select, and select on win32,
  // is not limited to polling on only 1024 fds.
  pub const max_fds

  // maximum size of the event queue.
  pub const max_queue

  // flag for adding a file descriptor to the event loop.
  pub const picoev_add

  // flag for removing a file descriptor from the event loop.
  pub const picoev_del

  // event for incoming data ready to be read on a socket.
  pub const picoev_read

  // event read/write.
  pub const picoev_readwrite

  // event indicating a timeout has occurred.
  pub const picoev_timeout

  // event for socket ready for writing.
  pub const picoev_write

  // add a file descriptor to the event loop.
  pub fn (s Picoev) add(fd int, events int, timeout int, callback voidptr) int

  // close_conn closes the socket `fd` and removes it from the loop.
  pub fn (s Picoev) close_conn(fd int)

  // remove a file descriptor from the event loop.
  pub fn (s Picoev) delete(fd int) int

  // ev_set sets a new `kevent` with file descriptor `index`.
  pub fn (s Picoev) ev_set(index int, operation int, events int)

  // init fills the `file_descriptors` array.
  pub fn (s Picoev) init()

  // serve starts the event loop for accepting new connections.
  // See also picoev.new().
  pub fn (s Picoev) serve()

  // create_epoll_loop creates a new epoll instance and returns an `EpollLoop` struct with `id`.
  pub fn create_epoll_loop(id int) !&EpollLoop

  // create_kqueue_loop creates a new kernel event queue with loop_id=`id`.
  pub fn create_kqueue_loop(id int) !&KqueueLoop

  // create_select_loop creates a new `SelectLoop` struct with the given `id`.
  pub fn create_select_loop(id int) !&SelectLoop

  // new creates a `Picoev` struct and initializes the main loop.
  pub fn new(config Config) !&Picoev
  // Represents c in `picoev`. Inspect `data`, `fflags` and `filter` on an instance.
  pub struct C {
  pub:
    // Data of `C`.
    data int
    // Data of `C`.
    data voidptr
    // Fflags of `C`.
    fflags u32

    // uintptr_t
    filter i16
    // Flags stored as `u16` on `C`.
    flags u16
    // Ident of `C`.
    ident int
    // Ident stored as `uint` on `C`.
    ident uint

    // intptr_t
    udata voidptr
  }

  // Config configures the Picoev instance with server settings and callbacks.
  pub struct Config {
  pub:
    // Set cb when constructing `Config`. Defaults to `unsafe { nil }`. Used by `new()`.
    cb fn (voidptr, pico_http_parser.Request, mut pico_http_parser.Response)
    // Set error cb when constructing `Config`. Defaults to `default_error_callback`. Used by `new()`.
    err_cb fn (voidptr, pico_http_parser.Request, mut pico_http_parser.Response, IError)
    // Set family when constructing `Config`. Defaults to `.ip6`.
    family net.AddrFamily
    // Network host to contact. Supply the port separately when the configuration has a `port` field. Pass to `picoev.new()`.
    host string

    // Defaults to `100` when omitted from the `Config` initializer.
    max_headers int

    // Defaults to `4096` when omitted from the `Config` initializer.
    max_read int

    // Defaults to `8192` when omitted from the `Config` initializer.
    max_write int

    // Defaults to `8080` when omitted from the `Config` initializer.
    port int
    // Set raw cb when constructing `Config`. Defaults to `unsafe { nil }`. Used by `new()`.
    raw_cb fn (mut Picoev, int, int)

    // Defaults to `8` when omitted from the `Config` initializer.
    timeout_secs int
    // Set user data when constructing `Config`. Defaults to `unsafe { nil }`. Used by `new()`.
    user_data voidptr
  }
  // Represents epoll loop in `picoev`. Returned by `picoev.create_epoll_loop()`.
  pub struct EpollLoop {
  }
  // Represents kqueue loop in `picoev`. Returned by `picoev.create_kqueue_loop()`.
  pub struct KqueueLoop {
  }

  // Core structure for managing the event loop and connections.
  // Contains event loop, file descriptor table, timeouts, buffers, and configuration.
  pub struct Picoev {
  pub:
    // User data of `Picoev`. Defaults to `unsafe { nil }`.
    user_data voidptr
  }
  // Represents select loop in `picoev`. Returned by `picoev.create_select_loop()`.
  pub struct SelectLoop {
  }

  // Target is a data representation of everything that needs to be associated with a single file descriptor (connection).
  pub struct Target {
  pub:

    // used internally by the kqueue implementation
    backend int
    // Cb of `Target`. Defaults to `unsafe { nil }`.
    cb fn (int, int, voidptr)
    // Events of `Target`. Target is a data representation of everything that needs to be associated with a single file descriptor (connection).
    events u32

    // file descriptor
    fd int

    // Defaults to `-1` when omitted from the `Target` initializer.
    loop_id int
  }
