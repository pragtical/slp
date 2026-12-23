/// Growable contiguous storage. Use `Vec::with_capacity(n)` if the initial size is known.
impl Vec {
  /// Append one value. The vector grows its allocation when capacity runs out.
  /// After `let mut v = Vec::new()`, use `v.push(3)` to infer `Vec<i32>`.
  pub fn push(&mut self, value: T) -> () { unimplemented!() }

  /// Borrow elements in order without consuming the vector. Use `iter_mut`
  /// if the loop needs to modify them.
  pub fn iter(&self) -> Iter<'_, T> { unimplemented!() }
}

/// Owned, growable UTF-8 text. Borrow as `&str` to pass it without copying.
impl String {
  /// Build an owned string from a borrowed string slice.
  pub fn from(value: &str) -> String { unimplemented!() }

  /// Borrow the part between the leading and trailing Unicode whitespace.
  /// Use `trim().to_owned()` when the result must outlive the original.
  pub fn trim(&self) -> &str { unimplemented!() }
}
