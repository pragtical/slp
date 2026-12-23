use path;

// Import `path` to use these exported functions.
export namespace path {

  // Initializes a new path buffer.
  export fn init(items: str...) (buffer | error);

  // Sets the value of a path buffer to a list of components, overwriting any
  // previous value. Returns the new string value of the path.
  export fn set(buf: *buffer, items: str...) (str | error);

  // Returns the current path stored in this buffer.
  // The return value is borrowed from the buffer. Use `strings::dup` to
  // extend the lifetime of the string.
  export fn string(buf: *buffer) str;

  // Check if a path is an absolute path.
  export fn abs(path: (*buffer | str)) bool;

  // Check if a path is the root directory.
  export fn isroot(path: (*buffer | str)) bool;

  // Replaces all instances of '/' in a string with `SEP`. The result is
  // statically-allocated.
  export fn local(path: str) (str | too_long);

  // Convert an `error` into a descriptive string.
  export fn strerror(e: error) str;

  // Add extensions onto the end of the final path segment. The separating '.'
  // will be inserted for you. If the final path segment consists entirely of dots
  // or the path is root, this function will return `cant_extend`.
  export fn push_ext(buf: *buffer, exts: str...) (str | error);

  // Remove and return the final extension in a path. The result will not
  // include the leading '.'. The result is borrowed from the buffer. Leading dots
  // will be ignored when looking for extensions, such that ".ssh" isn't
  // considered to have any extensions.
  export fn pop_ext(buf: *buffer) (str | void);

  // Examine the final extension in a path. The result will not
  // include the leading '.'. The result is borrowed from the buffer. Leading dots
  // will be ignored when looking for extensions, such that ".ssh" isn't
  // considered to have any extensions.
  export fn peek_ext(buf: *buffer) (str | void);

  // Remove and return all the extensions in a path. The result will not
  // include the leading '.', but will include separating dots. Leading dots
  // will be ignored when looking for extensions, such that ".ssh" isn't
  // considered to have any extensions. The result is borrowed from the buffer.
  export fn pop_exts(buf: *buffer) (str | void);

  // Examine all the extensions in a path. The result will not include the
  // leading '.', but will include separating dots. Leading dots will
  // be ignored when looking for extensions, such that ".ssh" isn't considered
  // to have any extensions. The result is borrowed from the buffer.
  export fn peek_exts(buf: *buffer) (str | void);

  // Returns an `iterator` which yields each component of a path, moving down
  // through child dirs. If the path is absolute, the first component will be
  // the root. The iterator can be copied to save its state.
  export fn iter(buf: *buffer) iterator;

  // Returns an `iterator` which yields each component of a path, moving up
  // through parent dirs. If the path is absolute, the last component will be
  // the root. The iterator can be copied to save its state.
  export fn riter(buf: *buffer) iterator;

  // Returns the next path component from an `iterator`, or void if none
  // remain. Does not advance the iterator.
  export fn peekiter(it: *iterator) (str | void);

  // Returns the next path component from an `iterator`, or done if none
  // remain. Advances the iterator.
  export fn nextiter(it: *iterator) (str | done);

  // Gets the remaining path from an iterator, without advancing the iterator.
  export fn iterrem(it: *iterator) str;

  // A POSIX-compliant implementation of dirname. See the POSIX specification
  // for more information. Note that this function does *not* normalize the
  // input. The return value is either borrowed from the input or statically
  // allocated; use `strings::dup` to extend its lifetime.
  export fn dirname(path: const str) const str;

  // A POSIX-compliant implementation of basename. See the POSIX specification
  // for more information. Note that this function does *not* normalize the
  // input. The return value is borrowed from the input string.
  export fn basename(path: const str) const str;

  // Add a prefix to a buffer. The buffer will be modified, and it will
  // remain normalized, so any ".." components in the original buffer may be
  // collapsed.
  export fn prepend(buf: *buffer, prefix: str...) (str | error);

  // Returns a buffer without a prefix. The prefix is normalized before
  // processing, and this function will return `too_long` if the prefix is
  // longer than `MAX`. If the prefix is not present, returns `not_prefix`.
  // The resulting path will always be relative.
  //
  // This function does not modify the buffer. See `popprefix`.
  export fn trimprefix(buf: *buffer, prefix: str) (str | error);

  // Equivalent to `trimprefix`, but modifies the buffer in the process.
  export fn popprefix(buf: *buffer, prefix: str) (str | error);

  // Appends path elements onto the end of a path buffer.
  // Returns the new string value of the path.
  export fn push(buf: *buffer, items: str...) (str | error);

  // Examine the final path segment in a buffer.
  // Returns void if the path is empty or is the root dir.
  export fn peek(buf: *const buffer) (str | void);

  // Remove and return the final path segment in a buffer.
  // Returns void if the path is empty or is the root dir.
  export fn pop(buf: *buffer) (str | void);

  // Returns the parent directory for a given path, without modifying the buffer.
  // If the path is the root directory, the root directory is returned. The value
  // is either borrowed from the input or statically allocated; use
  // `strings::dup` to extend its lifetime or modify it.
  export fn parent(buf: *const buffer) (str | error);

}
