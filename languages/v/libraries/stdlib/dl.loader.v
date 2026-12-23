// `dl.loader` is an abstraction layer over `dl` that provides a more user-friendly API in the V way. It can be used to Dynamically Load a library during runtime in scenarios where the library to load does not have a determined path and can be located in different places.
module loader

  // Use `loader.dl_close_issue_code` for the declared value `3`.
  pub const dl_close_issue_code
  // Dl close issue err in `dl.loader`, defined as `error_with_code(dl_close_issue_msg, dl_close_issue_code)`.
  pub const dl_close_issue_err

  // Use `loader.dl_no_path_issue_code` for the declared value `1`.
  pub const dl_no_path_issue_code
  // Dl no path issue err in `dl.loader`, defined as `error_with_code(dl_no_path_issue_msg, dl_no_path_issue_code)`.
  pub const dl_no_path_issue_err

  // Use `loader.dl_open_issue_code` for the declared value `1`.
  pub const dl_open_issue_code
  // Dl open issue err in `dl.loader`, defined as `error_with_code(dl_open_issue_msg, dl_open_issue_code)`.
  pub const dl_open_issue_err

  // Use `loader.dl_register_issue_code` for the declared value `4`.
  pub const dl_register_issue_code
  // Dl register issue err in `dl.loader`, defined as `error_with_code(dl_register_issue_msg, dl_register_issue_code)`.
  pub const dl_register_issue_err

  // Use `loader.dl_sym_issue_code` for the declared value `2`.
  pub const dl_sym_issue_code
  // Dl sym issue err in `dl.loader`, defined as `error_with_code(dl_sym_issue_msg, dl_sym_issue_code)`.
  pub const dl_sym_issue_err

  // close closes the dynamic library.
  pub fn (s DynamicLibLoader) close() !

  // get_sym gets a symbol from the dynamic library.
  pub fn (s DynamicLibLoader) get_sym(name string) !voidptr

  // load loads the dynamic library.
  pub fn (s DynamicLibLoader) open() !voidptr

  // unregister unregisters the DynamicLibLoader.
  pub fn (s DynamicLibLoader) unregister()

  // get_or_create_dynamic_lib_loader returns a DynamicLibLoader.
  // If the DynamicLibLoader is not registered, it creates a new DynamicLibLoader.
  pub fn get_or_create_dynamic_lib_loader(conf DynamicLibLoaderConfig) !&DynamicLibLoader

  // registered_dl_loader_keys returns the keys of registered DynamicLibLoader.
  pub fn registered_dl_loader_keys() []string

  // DynamicLibLoader is a wrapper around dlopen, dlsym and dlclose.
  pub struct DynamicLibLoader {
  pub:
    // Flags of `DynamicLibLoader`. Defaults to `dl.rtld_lazy`. Used by `open()`.
    flags int
    // Lookup key identifying the entry in `DynamicLibLoader`. Used by `unregister()`.
    key string
    // Paths of `DynamicLibLoader`. Used by `open()`.
    paths []string
  }

  // DynamicLibLoaderConfig is a configuration for DynamicLibLoader.
  pub struct DynamicLibLoaderConfig {
  pub:

    // env_path is the environment variable name that contains the path to the dynamic library.
    env_path string

    // flags is the flags for dlopen.
    flags int

    // key is the key to register the DynamicLibLoader.
    key string

    // paths is the list of paths to the dynamic library.
    paths []string
  }
