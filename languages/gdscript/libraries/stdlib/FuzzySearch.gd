## Provides fuzzy string searching and matching capabilities.
class FuzzySearch extends RefCounted:

  ## Searches the `target` for `query`, returning a `FuzzySearchMatch` instance on success or `null` otherwise.
  func search(query: String, target: String) -> FuzzySearchMatch: pass

  ## Searches all of `targets` for `query` and returns up to the top `max_results` scoring values. The results are sorted by score in descending order. Low quality results are removed if `filter_low_scores` is `true`.
  func search_all(query: String, targets: PackedStringArray) -> FuzzySearchMatch[]: pass

  ## Whether the query character casing should be matched exactly or not.
  var case_sensitive: bool

  ## Minimum score for filtering results returned by `search_all`.
  var filter_cutoff: float

  ## Biases the filtering cutoff score between the average score and max score. Value should be between `0` and `1`.
  var filter_factor: float

  ## If `true`, lower quality matches are not returned by `search_all`. The default filtering behavior is tuned to keep exact matches and reject significantly broken up matches. Setting this to `false` can potentially improve results when searching a small number of items.
  var filter_low_scores: bool

  ## Maximum number of non-matched characters in the query before skipping a target as non-matching. This option is ignored if `use_exact_tokens` is `true`.
  var max_misses: int

  ## Maximum number of results which can be returned by `search_all`.
  var max_results: int

  ## Number of leading characters to omit from matching. For example, this can be used to skip a common prefix such as `res://`.
  var start_offset: int

  ## If `true`, only targets which contain each token as a non-overlapping substring are returned. Gaps and missed characters are not considered valid matches, but `case_sensitive` is still used.
  var use_exact_tokens: bool
