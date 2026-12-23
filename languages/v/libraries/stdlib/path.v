// `path` implements lexical manipulation of slash-separated paths. Only `/` is a separator, on every platform. Backslashes and drive letters have no special meaning to the path manipulation functions. Use the path helpers in `os` for native filesystem paths.
module path

  // base returns the last element of p after removing trailing slashes.
  // It returns '.' for an empty path and '/' for a path consisting only of slashes.
  pub fn base(p string) string

  // clean returns the shortest path name equivalent to p by purely lexical
  // processing, using '/' as separator. It collapses redundant separators and
  // removes '.' elements and resolves '..' against preceding ordinary elements.
  // Leading '..' elements are preserved in relative paths and discarded at the root.
  pub fn clean(p string) string

  // dir returns all but the last element of p.
  pub fn dir(p string) string

  // ext returns the suffix starting at the final dot in p's final slash-separated element.
  // Leading dots count as extensions; a trailing slash or an element without a dot yields ''.
  pub fn ext(p string) string

  // is_abs reports whether p is an absolute path (starts with '/').
  pub fn is_abs(p string) bool

  // join joins any number of path elements into a single path, cleaning the
  // result.
  pub fn join(elem ...string) string

  // match reports whether the entire name matches pattern.
  // '*' matches any sequence without '/', and '?' matches one non-'/' UTF-8 character.
  // Nonempty '[...]' classes support character ranges and leading '^' or '!' negation.
  // A backslash escapes the following character, including inside a class.
  // Malformed patterns return an error even if the name does not match their prefix.
  pub fn match(pattern string, name string) !bool

  // split splits p into dir and file. If p has no slash, dir is ''.
  pub fn split(p string) (string, string)
