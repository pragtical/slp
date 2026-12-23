use time;

// Import `time` to use these exported functions.
export namespace time {

  // Converts a `duration` to an `sys::timespec`. This function is
  // non-portable.
  // Build selector `+dragonfly`.
  export fn duration_to_timespec(n: duration) sys::timespec;

  // Converts a `sys::timespec` to a `duration`. This function is non-portable.
  // Build selector `+dragonfly`.
  export fn timespec_to_duration(spec: sys::timespec) duration;

  // Converts a `duration` to an `sys::timeval`. This function is
  // non-portable.
  // Build selector `+dragonfly`.
  export fn duration_to_timeval(d: duration) sys::timeval;

  // Converts an `instant` to an `sys::timespec`. This function is
  // non-portable.
  // Build selector `+dragonfly`.
  export fn instant_to_timespec(t: instant) sys::timespec;

  // Converts a `sys::timespec` to an `instant`. This function is
  // non-portable.
  // Build selector `+dragonfly`.
  export fn timespec_to_instant(ts: sys::timespec) instant;

  // Yields the process to the kernel and returns after the requested duration.
  // Build selector `+dragonfly`.
  export fn sleep(d: duration) void;

  // Returns the current time for a given clock.
  // Build selector `+dragonfly`.
  export fn now(clock: clock) instant;

  // Sets system clock to given time.
  // Build selector `+dragonfly`.
  export fn set(clock: clock, t: instant) (void | errors::noaccess);

}
