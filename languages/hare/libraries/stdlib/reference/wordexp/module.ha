use wordexp;

// Import `wordexp` to use these exported functions.
export namespace wordexp {

  // Converts an `error` to a human-friendly string.
  export fn strerror(err: error) const str;

  // Performs shell expansion and word splitting on the provided string, returning
  // a list of expanded words, similar to POSIX wordexp(3). Note that this
  // function, by design, will execute arbitrary commands from the input string.
  //
  // Pass the return value to `strings::freeall` to free resources associated
  // with the return value.
  export fn wordexp(s: str, flags: flag = flag::NONE) ([]str | nomem | error);

}
