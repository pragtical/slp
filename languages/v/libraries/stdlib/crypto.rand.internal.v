// Use `import crypto.rand.internal` for internal support. The module provides `bytes` and `read`.
module internal
  // C constant used by `crypto.rand.internal`. Refer to the named constant so the value follows the selected target.
  pub const C

  // msg returns the error message.
  pub fn (s ReadError) msg() string

  // bytes returns an array filled from the operating system's random source.
  pub fn bytes(bytes_needed int) ![]u8

  // read fills `buffer` with random bytes from the OS.
  // Android requires kernel getrandom support (Linux 3.17 or a backport), not the
  // API-28 bionic wrapper. Unavailable or denied syscalls return an error.
  pub fn read(mut buffer []u8) !
