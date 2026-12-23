use hare::module;

// Import `hare::module` to use these exported functions.
export namespace module {

  // Gets the cache directory for a given module, given the value of 'harecache'.
  // The result is statically allocated and will be overwritten on subsequent
  // calls. An error is returned if the resulting path would be longer than
  // `path::MAX`.
  export fn get_cache(harecache: str, modpath: str) (str | error);

  // Get the list of dependencies referred to by a set of source files.
  // The list will be sorted alphabetically and deduplicated.
  export fn parse_deps(files: str...) ([]ast::ident | error);

  // Returns true if a module was requested via `gather_submodules` or
  // `gather`, and not resolved as a collateral.
  export fn gathered(mod: *module) bool;

  // Gather a `module` and by default all its dependencies, appending them to
  // an existing slice, deduplicated, in reverse topological order, returning the
  // index of the input module within the slice. Dependencies will also be written
  // to the cache.
  export fn gather(ctx: *context, out: *[]module, mod: location, required: bool = true) (size | error);

  // Gather submodules and by default all their dependencies, appending them to
  // an existing slice, deduplicated, in reverse topological order, returning the
  // number of modules added to the slice. The submodules are searched relative
  // to a parent directory that may target a module, or a source directory (for
  // example a HAREPATH component). Dependencies will also be written to the
  // cache.
  export fn gather_submodules(ctx: *context, out: *[]module, mod: location, required: bool = true) (size | error);

  // Free the resources associated with a `module`.
  export fn finish(mod: *module) void;

  // Free all the `module`s in a slice of modules, and then the slice itself.
  export fn free_slice(mods: []module) void;

  // Formats a set of tags to an `io::handle` in "+tag1-tag2" format.
  export fn format_tags(out: io::handle, tags: ([]str | []tag)) (size | io::error);

  // Loads a module configuration from a hare.ini file. Free the return value with
  // `config_finish`.
  export fn load_config(ctx: *context, buf: *path::buffer, in: io::handle) (config | error);

  // Frees resources associated with a `config`.
  export fn config_finish(conf: *config) void;

  // Frees the resources associated with a `srcset`.
  export fn finish_srcset(srcs: *srcset) void;

  // Find the on-disk path and set of source files for a given module. The path is
  // statically allocated and may be overwritten on subsequent calls.
  export fn find(ctx: *context, loc: location) ((str, srcset) | error);

  // Parses tags from a string. The tag themselves are borrowed from the input,
  // but the caller must free the slice returned.
  export fn parse_tags(s: str) ([]tag | error);

  // Checks if a set of tags are compatible with a tag requirement.
  export fn tags_compat(have: []str, want: []tag) bool;

  // Returns the original `error` that might be hidden behind more context.
  export fn unwrap_error(err: error) error;

  // Free the resources associated with an `error`.
  export fn finish_error(e: error) void;

  // Turns an `error` into a human-readable string. The result is
  // statically allocated. Consumes the error.
  export fn strerror(e: error) str;

  // Merge a new tag into a set of tags.
  export fn merge_tags(current: *[]str, new: str) (void | error);

  // Checks if the file at 'target' is out-of-date, given a list of dependency
  // files, and the last time the deps list changed. If "target" doesn't exist,
  // returns true. If any of the deps don't exist, they are skipped.
  export fn outdated(target: str, deps: []str, mtime: time::instant) bool;

  // Wrapper for `fs::next` that only returns valid submodule directories.
  export fn next(it: *fs::iterator) (fs::dirent | done | fs::error);

}
