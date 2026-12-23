use std::collections::HashMap;

/// Associate keys with values. Look up a borrowed key with `get` and match the resulting
/// `Option`.
impl HashMap {
  /// Borrow the value for a key. Handle a missing key with `if let Some(v) = map.get(&key)`.
  pub fn get(&self, key: &Q) -> Option<&V> { unimplemented!() }

  /// Associate a value with a key, returning the previous value if replaced.
  pub fn insert(&mut self, key: K, value: V) -> Option<V> { unimplemented!() }
}
