import "core:c/libc"


// Declares the commonly used things in `libc` (`C` standard library).
package libc
  // Returns `runtime.memset(s, c, auto_cast n)`.
  memset :: proc(s: rawptr, c: int, n: size_t) -> rawptr
  // Thrd start t for `c.libc`. [Source](https://github.com/odin-lang/Odin/blob/master/core/c/libc/threads.odin#L5)
  thrd_start_t :: proc(rawptr) -> int
  // Convert the input to stream.
  to_stream :: proc(file: ^FILE) -> io.Stream
  // Tss dtor t for `c.libc`. [Source](https://github.com/odin-lang/Odin/blob/master/core/c/libc/threads.odin#L6)
  tss_dtor_t :: proc(rawptr)
