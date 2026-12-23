use std::str::pattern::Pattern;

/// A string pattern.
impl Pattern {

  /// Returns the pattern as UTF-8 if possible.
  pub fn as_utf8_pattern(&self) -> Option<Utf8Pattern<'_>> { unimplemented!() }

  /// Constructs the associated searcher from self and the haystack to search in.
  pub fn into_searcher(self, haystack: &str) -> Self::Searcher<'_> { unimplemented!() }

  /// Checks whether the pattern matches anywhere in the haystack
  pub fn is_contained_in(self, haystack: &str) -> bool { unimplemented!() }

  /// Checks whether the pattern matches at the front of the haystack
  pub fn is_prefix_of(self, haystack: &str) -> bool { unimplemented!() }

  /// Checks whether the pattern matches at the back of the haystack
  pub fn is_suffix_of(self, haystack: &'a str) -> boolwhere Self::Searcher<'a>: ReverseSearcher<'a>, { unimplemented!() }

  /// Removes the pattern from the front of haystack, if it matches.
  pub fn strip_prefix_of(self, haystack: &str) -> Option<&str> { unimplemented!() }

  /// Removes the pattern from the back of haystack, if it matches.
  pub fn strip_suffix_of(self, haystack: &'a str) -> Option<&'a str>where Self::Searcher<'a>: ReverseSearcher<'a>, { unimplemented!() }

}
