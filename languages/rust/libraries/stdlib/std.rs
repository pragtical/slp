/// Runtime facilities provided by the Rust standard library. Use a fully qualified path or
/// a `use` declaration.
pub mod std {
  /// Read and write streams through the `Read`, `Write` and `BufRead` traits.
  pub mod io {
    /// Obtain a handle to standard input. Lock the handle while repeatedly reading lines.
    pub fn stdin() -> Stdin { unimplemented!() }
  }
}
