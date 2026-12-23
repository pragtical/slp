use hare::ast;

// Import `hare::ast` to use these exported functions.
export namespace ast {

  // Frees resources associated with a declaration.
  export fn decl_finish(d: decl) void;

  // Frees resources associated with a Hare `expr`ession.
  export fn expr_finish(e: nullable *expr) void;

  // Frees resources associated with an `ident`ifier.
  export fn ident_free(ident: ident) void;

  // Returns true if two `ident`s are identical.
  export fn ident_eq(a: ident, b: ident) bool;

  // Duplicates an `ident`.
  export fn ident_dup(id: ident) ident;

  // Frees resources associated with an `import`.
  export fn import_finish(import: import) void;

  // Frees resources associated with each `import` in a slice, and then
  // frees the slice itself.
  export fn imports_finish(imports: []import) void;

  // Frees resources associated with a `_type`.
  export fn type_finish(t: nullable *_type) void;

  // Frees resources associated with a `subunit`.
  export fn subunit_finish(u: subunit) void;

}
