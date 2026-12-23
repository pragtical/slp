use unix::tty;

// Import `unix::tty` to use these exported functions.
export namespace tty {

  // Converts an `error` to a human-friendly string.
  export fn strerror(err: error) str;

}
