use unix::poll;

// Import `unix::poll` to use these exported functions.
export namespace poll {

  // Polls for the desired events on a slice of `pollfd`s, blocking until an
  // event is available, or the timeout expires. Set the timeout to `INDEF` to
  // block forever, or `NONBLOCK` to return immediately if no events are
  // available. Returns the number of `pollfd` items which have events, i.e.
  // those which have revents set to a nonzero value.
  export fn poll(fds: []pollfd, timeout: time::duration = INDEF) (uint | error);

  // Converts an `error` into a human-friendly string representation.
  export fn strerror(err: error) const str;

}
