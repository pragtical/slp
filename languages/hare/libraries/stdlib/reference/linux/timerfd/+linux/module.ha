use linux::timerfd;

// Import `linux::timerfd` to use these exported functions.
export namespace timerfd {

  // Creates a new timerfd. The timer is initially configured without an
  // expiration; see `set` to configure it.
  // Build selector `+linux`.
  export fn new(clockid: time::clock, flags: new_flag) (io::file | errors::error);

  // Sets the expiration configuration for a timerfd, overwriting any
  // previously set expiration.
  // Build selector `+linux`.
  export fn set(t: io::file, exp: expiration, flags: set_flag) (void | errors::error);

  // Unsets any expiration that was previously set on the given timer.
  // Build selector `+linux`.
  export fn unset(t: io::file) (void | errors::error);

  // Reading from the timerfd returns the number of times the timer has expired
  // since the last call to `set` or `read`. This call can be blocking or not
  // depending on the flags passed to `new`. Reading from a blocking unset
  // timerfd will block forever.
  // Build selector `+linux`.
  export fn read(t: io::file) (u64 | errors::error);

}
