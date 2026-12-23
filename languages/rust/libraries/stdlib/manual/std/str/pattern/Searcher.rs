use std::str::pattern::Searcher;

/// A searcher for a string pattern.
impl Searcher {

  /// Getter for the underlying string to be searched in
  pub fn haystack(&self) -> &'a str { unimplemented!() }

  /// Performs the next search step starting from the front.
  pub fn next(&mut self) -> SearchStep { unimplemented!() }

  /// Finds the next Match result. See next().
  pub fn next_match(&mut self) -> Option<(usize, usize)> { unimplemented!() }

  /// Finds the next Reject result. See next() and next_match().
  pub fn next_reject(&mut self) -> Option<(usize, usize)> { unimplemented!() }

}
