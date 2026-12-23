import "core:sys/kqueue"

// Use `import "core:sys/kqueue"` for kqueue support. The module provides `kevent` and `kqueue`.
package kqueue
  // Kevent for `sys.kqueue`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/kqueue/kqueue.odin#L25)
  kevent :: proc(kq: KQ, change_list: []KEvent, event_list: []KEvent, timeout: ^posix.timespec) -> (n_events: c.int, err: posix.Errno)
  // Kqueue for `sys.kqueue`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/kqueue/kqueue.odin#L17)
  kqueue :: proc() -> (kq: KQ, err: posix.Errno)
