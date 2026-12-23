use std::str::pattern::ReverseSearcher;

/// A reverse searcher for a string pattern.
impl ReverseSearcher {

  /// Performs the next search step starting from the back.
  pub fn next_back(&mut self) -> SearchStep { unimplemented!() }

  /// Finds the next Match result. See next_back().
  pub fn next_match_back(&mut self) -> Option<(usize, usize)> { unimplemented!() }

  /// Finds the next Reject result. See next_back().
  pub fn next_reject_back(&mut self) -> Option<(usize, usize)> { unimplemented!() }

}
