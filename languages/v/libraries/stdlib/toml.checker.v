// Use `import toml.checker` for checker support. The module provides `Checker`.
module checker
  // Allowed basic escape chars constant used by `toml.checker`. Refer to the named constant so the value follows the selected target.
  pub const allowed_basic_escape_chars

  // check checks the `ast.Value` and all it's children
  // for common errors.
  pub fn (s Checker) check(n &ast.Value) !

  // check_comment returns an error if the contents of `comment` isn't
  // a valid TOML comment.
  pub fn (s Checker) check_comment(comment ast.Comment) !

  // check_quoted returns an error if `q` is not a valid quoted TOML string.
  pub fn (s Checker) check_quoted(q ast.Quoted) !

  // Checker checks a tree of TOML `ast.Value`'s for common errors.
  pub struct Checker {
  pub:
    // Scanner referenced by `Checker`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    scanner &scanner.Scanner
  }
