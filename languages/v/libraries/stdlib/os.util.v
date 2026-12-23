// Use `import os.util` for util support. The module provides `exec_with_timeout`.
module util

  // exec_with_timeout runs literal arguments, returning none when the timeout elapses.
  // The timeout is in milliseconds and does not terminate the child process.
  pub fn exec_with_timeout(args []string, timeout i64) ?os.Result
