// Use `import os.notify` for notify support. The module provides `FdConfigFlags`, `FdEventType`, `new` and `FdEvent`.
module notify
  // Select one of the fd config flags alternatives in `os.notify`. Use the named variants when matching a value.
  pub enum FdConfigFlags
  // Select one of the fd event type alternatives in `os.notify`. Use the named variants when matching a value.
  pub enum FdEventType

  // new creates a new KqueueNotifier.
  // The FdNotifier interface is returned to allow OS specific
  // implementations without exposing the concrete type
  pub fn new() !FdNotifier
  // Implement this contract for fd event operations.
  pub interface FdEvent

  // Backends should provide a `new()?FdNotifier` function
  pub interface FdNotifier
  // Represents c in `os.notify`. Refer to the type as `C` in declarations that use this module.
  pub struct C {
  }
