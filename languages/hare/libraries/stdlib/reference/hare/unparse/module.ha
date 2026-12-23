use hare::unparse;

// Import `hare::unparse` to use these exported functions.
export namespace unparse {

  // Unparses a `hare::ast::decl`.
  export fn decl(out: io::handle, syn: *synfunc, d: *ast::decl) (size | io::error);

  // Unparses a `hare::ast::expr`.
  export fn expr(out: io::handle, syn: *synfunc, e: *ast::expr) (size | io::error);

  // Unparses an identifier.
  export fn ident(out: io::handle, id: ast::ident) (size | io::error);

  // Unparses an identifier into a string. The caller must free the return value.
  export fn identstr(id: ast::ident) str;

  // Unparses an identifier into a string, using the supplied buffer for storage
  // (overwriting any existing contents). nomem is returned if the buffer's
  // capacity is too small to fit the unparsed string.
  //
  // A buffer with a capacity of at least `ast::IDENT_MAX` / 2 + 1 is guaranteed
  // to be large enough to unparse any identifier parsed by `hare::parse::`.
  export fn identstr_buf(id: ast::ident, buf: []u8) (str | nomem);

  // Unparses a `hare::ast::import`.
  export fn import(out: io::handle, syn: *synfunc, import: *ast::import) (size | io::error);

  // A `synfunc` implementation which unparses without additional styling, and
  // without wrapping any long lines.
  export fn syn_nowrap(ctx: *context, s: str, kind: synkind) (size | io::error);

  // A `synfunc` implementation which unparses without additional styling, but
  // which wraps some long lines at 80 columns, in accordance with the style
  // guide.
  export fn syn_wrap(ctx: *context, s: str, kind: synkind) (size | io::error);

  // Returns a builtin type as a string.
  export fn builtin_type(b: ast::builtin_type) str;

  // Unparses a `hare::ast::_type`.
  export fn _type(out: io::handle, syn: *synfunc, t: *ast::_type) (size | io::error);

  // Unparses a `hare::ast::subunit`.
  export fn subunit(out: io::handle, syn: *synfunc, s: ast::subunit) (size | io::error);

}
