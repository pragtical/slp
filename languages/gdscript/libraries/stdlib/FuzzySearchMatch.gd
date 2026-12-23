## Result returned by `FuzzySearch` containing match information.
class FuzzySearchMatch extends RefCounted:

  ## Returns each matched substring interval of `target`. The `Vector2i.x` component is the start of the interval and the `Vector2i.y` component is the length, corresponding to the arguments for `String.substr`.
  func get_matched_substrings() -> Vector2i[]: pass

  ## The original index of `target` in the provided array of targets when using `FuzzySearch.search_all` otherwise `-1`.
  var original_index: int

  ## Match score determined by `FuzzySearch`. Scores are not normalized and generally should not be directly compared between different queries.
  var score: int

  ## Target string which was matched against.
  var target: String
