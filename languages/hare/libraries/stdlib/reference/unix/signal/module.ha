use unix::signal;

// Import `unix::signal` to use these exported functions.
export namespace signal {

  // Requests that `sig::ALRM` is delivered to the calling process in (about)
  // "sec" seconds. Returns the number of seconds until the previously scheduled
  // alarm, or zero if none was scheduled.
  export fn alarm(sec: uint) uint;

  // Configures a new signal handler, returning the old details (which can be
  // passed to `restore` to restore its behavior).
  export fn handle(signum: sig, handler: *handler, flags: flag = flag::NONE, mask: nullable *sigset = null) sigaction;

  // Restores previous signal behavior following `handle`.
  export fn restore(signum: sig, action: *sigaction) void;

  // Unregisters signal handlers for the specified signal.
  export fn reset(signum: sig) void;

  // Unregisters all signal handlers.
  export fn resetall() void;

  // Prevents given signal from arriving to the current process.
  // One common use case is to ignore SIGCHLD to avoid zombie child processes.
  export fn ignore(signum: sig) void;

  // Adds the given list of signals to the process's current signal mask,
  // returning the old signal mask. This is a convenience function around
  // `setprocmask`.
  export fn block(signals: sig...) sigset;

  // Removes the given list of signals from the process's current signal mask,
  // returning the old signal mask. This is a convenience function around
  // `setprocmask`.
  export fn unblock(signals: sig...) sigset;

  // Sets the process's signal mask, returning the previous mask.
  export fn setprocmask(how: how, mask: *sigset) sigset;

  // Gets the current process's signal mask.
  export fn getprocmask() sigset;

  // Creates a new signal set filled in with the provided signals (or empty if
  // none are provided).
  export fn newsigset(items: sig...) sigset;

  // Sets a `sigset` to empty.
  export fn sigset_empty(set: *sigset) void;

  // Adds signals to a `sigset`.
  export fn sigset_add(set: *sigset, items: sig...) void;

  // Removes signals from a `sigset`.
  export fn sigset_del(set: *sigset, items: sig...) void;

  // Adds all platform-defined signals to a `sigset`.
  export fn sigset_fill(set: *sigset) void;

  // Returns true if the given signal is a member of this `sigset`.
  export fn sigset_member(set: *sigset, item: sig) bool;

  // Waits for a signal among the given `sigset` to be delivered, then returns
  // the signal number.
  //
  // If a signal is received while waiting, `errors::interrupted` is returned.
  // Most consumers of this function will likely wish to block all signals and
  // handle them exclusively through `wait` et al, in which case this error
  // cannot occur.
  //
  // See also `waitinfo` and `timedwait`.
  export fn wait(set: *sigset) (sig | errors::interrupted);

  // Waits for a signal among the given `sigset` to be delivered, then returns
  // the corresponding `siginfo` data.
  //
  // See notes on `wait` regarding the `errors::interrupted` case.
  //
  // This function is designed to provide the portable subset of the semantics of
  // sigwaitinfo(3) as defined by POSIX.1-2008. To access the complete siginfo_t
  // structure provided by the underlying platform, use `sys::sigwaitinfo` and
  // `sys::siginfo_t` directly.
  //
  // Note that this function is not supported on OpenBSD.
  export fn waitinfo(set: *sigset) (siginfo | errors::interrupted);

  // Waits for a signal among the given `sigset` to be delivered, then returns
  // the corresponding `siginfo` data.
  //
  // Returns a `siginfo` if a signal is successfully processed through this
  // function, or `errors::again` if the timeout expired. See notes on `wait`
  // regarding the `errors::interrupted` case.
  //
  // This function is designed to provide the portable subset of the semantics of
  // sigtimedwait(3) as defined by POSIX.1-2008. To access the complete siginfo_t
  // structure provided by the underlying platform, use `sys::sigtimedwait` and
  // `sys::siginfo_t` directly.
  //
  // Note that this function is not supported on OpenBSD.
  export fn timedwait(set: *sigset, timeout: time::duration) (siginfo | errors::interrupted | errors::again);

  // Returns the human friendly name of a given signal.
  export fn signame(sig: sig) const str;

  // Creates a signal file that handles the given set of signals.
  export fn signalfd(signals: sig...) (io::file | errors::error);

  // Updates a signalfd with a new set of signals. The signal set is overwritten,
  // rather than appended to, with the provided set of signals.
  export fn update(fd: io::file, signals: sig...) (void | errors::error);

  // Reads pending signal info from a signalfd.
  export fn read(fd: io::file) (siginfo | errors::error);

}
