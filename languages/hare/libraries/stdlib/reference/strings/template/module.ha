use strings::template;

// Import `strings::template` to use these exported functions.
export namespace template {

  // Returns a human-friendly string for `invalid`.
  export fn strerror(err: invalid) str;

  // Compiles a template string. The return value must be freed with `finish`
  // after use.
  export fn compile(input: str) (template | invalid | nomem);

  // Frees resources associated with a `template`.
  export fn finish(tmpl: *template) void;

  // Executes a template, writing the output to the given `io::handle`. If the
  // template calls for a parameter which is not provided, an assertion will be
  // fired.
  export fn execute(tmpl: *template, out: io::handle, params: param...) (size | io::error);

}
