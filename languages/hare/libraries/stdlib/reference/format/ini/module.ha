use format::ini;

// Import `format::ini` to use these exported functions.
export namespace ini {

  // Creates an INI file scanner. The supplied handle need not be buffered, since
  // the returned `scanner` manages its own internal `bufio::scanner`. Use
  // `next` to read entries. The caller must call `finish` once they're done
  // with the INI scanner.
  export fn scan(in: io::handle) scanner;

  // Frees resources associated with a `scanner`.
  export fn finish(sc: *scanner) void;

  // Duplicates an `entry`. Use `entry_finish` to free it.
  export fn entry_dup(ent: entry) (entry | nomem);

  // Frees an `entry` previously duplicated with `entry_dup`.
  export fn entry_finish(ent: entry) void;

  // Returns the next entry from an INI file. The return value is borrowed from
  // the `scanner`. Use `entry_dup` to retain a copy.
  export fn next(sc: *scanner) (entry | io::EOF | error | nomem);

  // Returns a user-friendly representation of `error`. The result may be
  // statically allocated.
  export fn strerror(err: error) const str;

}
