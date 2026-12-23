use time;

// Import `time` to use these exported functions.
export namespace time {

  // Converts a `duration` to an `sys::timespec`. This function is
  // non-portable.
  // Build selector `+openbsd`.
  export fn duration_to_timespec(n: duration) sys::timespec;

  // Converts a `sys::timespec` to a `duration`. This function is non-portable.
  // Build selector `+openbsd`.
  export fn timespec_to_duration(spec: sys::timespec) duration;

  // Converts a `duration` to an `sys::timeval`. This function is
  // non-portable.
  // Build selector `+openbsd`.
  export fn duration_to_timeval(d: duration) sys::timeval;

  // Converts an `instant` to an `sys::timespec`. This function is
  // non-portable.
  // Build selector `+openbsd`.
  export fn instant_to_timespec(t: instant) sys::timespec;

  // Converts a `sys::timespec` to an `instant`. This function is
  // non-portable.
  // Build selector `+openbsd`.
  export fn timespec_to_instant(ts: sys::timespec) instant;

  // Yields the process to the kernel and returns after the requested duration.
  // Build selector `+openbsd`.
  export fn sleep(d: duration) void;

  // Yields the process to the kernel and returns when `clock` c reaches
  // `instant` i. WARNING: In openbsd, this function has a flaw, which
  // occasionally causes it to sleep for much longer than intended. This is
  // unavoidable because openbsd is missing clock_nanosleep() and TIMER_ABSTIME.
  // This is a temporary version until this function is implemented in openbsd.
  // Build selector `+openbsd`.
  export fn sleep_until(i: instant, c: clock = clock::MONOTONIC) void;

  // Returns the current time for a given clock.
  // Build selector `+openbsd`.
  export fn now(clock: clock) instant;

  // Sets system clock to given time.
  // Build selector `+openbsd`.
  export fn set(clock: clock, t: instant) (void | errors::noaccess);

}
