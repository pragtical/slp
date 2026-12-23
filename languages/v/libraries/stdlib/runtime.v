// Use `import runtime` for runtime support. The module provides `free_memory`, `is_32bit`, `is_64bit` and `is_big_endian`.
module runtime

  // free_memory returns free physical memory found on the system.
  // Note: implementation available only on Darwin, FreeBSD, Linux, OpenBSD and
  // Windows. Otherwise, returns 'free_memory: not implemented'.
  pub fn free_memory() !uint

  // is_32bit returns true if the current executable is running on a 32 bit system.
  pub fn is_32bit() bool

  // is_64bit returns true if the current executable is running on a 64 bit system.
  pub fn is_64bit() bool

  // is_big_endian returns true if the current executable is running on a big-endian system.
  pub fn is_big_endian() bool

  // is_little_endian returns true if the current executable is running on a little-endian system.
  pub fn is_little_endian() bool

  // nr_cpus returns the number of virtual CPU cores found on the system.
  pub fn nr_cpus() int

  // nr_jobs returns the same as `nr_cpus`, but influenced by the env variable `VJOBS`.
  // If the environment variable `VJOBS` is set, and has a value > 0,
  // then `nr_jobs` will return that number instead.
  // This is useful for runtime tweaking of e.g. threaded or concurrent code.
  pub fn nr_jobs() int

  // total_memory returns total physical memory found on the system.
  pub fn total_memory() !uint

  // used_memory retrieves the current physical memory usage of the process.
  // Note: implementation available only on FreeBSD, macOS, Linux, OpenBSD and
  // Windows. Otherwise, returns 'used_memory: not implemented'.
  pub fn used_memory() !u64
  // Represents c in `runtime`. Refer to the type as `C` in declarations that use this module.
  pub struct C {
  }
