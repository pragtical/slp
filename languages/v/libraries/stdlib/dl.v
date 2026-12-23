// `dl` can be used to Dynamically Load a library during runtime. It is a thin wrapper over `LoadLibrary` on Windows, and `dlopen` on Unix.
module dl
  // Dl ext in `dl`, defined as `get_shared_library_extension()`.
  pub const dl_ext

  // Use `dl.rtld_global` for the declared value `0`.
  pub const rtld_global

  // Use `dl.rtld_lazy` for the declared value `0`.
  pub const rtld_lazy

  // Use `dl.rtld_local` for the declared value `0`.
  pub const rtld_local
  // Rtld next in `dl`, defined as `voidptr(-1)`.
  pub const rtld_next

  // Use `dl.rtld_nodelete` for the declared value `0`.
  pub const rtld_nodelete

  // Use `dl.rtld_noload` for the declared value `0`.
  pub const rtld_noload

  // Use `dl.rtld_now` for the declared value `0`.
  pub const rtld_now

  // Use `dl.version` for the declared value `1`.
  pub const version

  // close frees the loaded a given module.
  pub fn close(handle voidptr) bool

  // dlerror provides a text error diagnostic message for functions in `dl`.
  // It returns a human-readable string, describing the most recent error
  // that occurred from a call to one of the `dl` functions, since the last
  // call to dlerror().
  pub fn dlerror() string

  // get_libname returns a library name with the operating system specific extension for
  // shared libraries.
  pub fn get_libname(libname string) string

  // get_shared_library_extension returns the platform dependent shared library extension
  // i.e. .dll on windows, .so on most unixes, .dylib on macos.
  pub fn get_shared_library_extension() string

  // open loads a given module into the address space of the calling process.
  pub fn open(filename string, flags int) voidptr

  // open_opt tries to load a given dynamic shared object.
  pub fn open_opt(filename string, flags int) !voidptr

  // sym returns an address of an exported function or variable from a given module.
  pub fn sym(handle voidptr, symbol string) voidptr

  // sym_opt returns the address of a symbol in a given shared object, if found.
  // Unlike sym, sym_opt returns an option.
  pub fn sym_opt(shared_object_handle voidptr, symbol string) !voidptr
