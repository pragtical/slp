// `bytes` provides manipulation helpers for raw byte arrays (`[]u8`). All searches, offsets, separators, and cutsets operate on bytes. NUL bytes and invalid UTF-8 are preserved. Functions that return arrays make independent copies of their results.
module bytes

  // clone returns a copy of b.
  pub fn clone(b []u8) []u8

  // compare returns -1 if a < b, 0 if equal, 1 if a > b (lexicographic).
  pub fn compare(a []u8, b []u8) int

  // contains reports whether subslice is within b.
  pub fn contains(b []u8, subslice []u8) bool

  // count counts non-overlapping instances of sep in s.
  // An empty sep matches at every byte boundary, including both ends.
  // It panics if the count does not fit in an int.
  pub fn count(s []u8, sep []u8) int

  // equal reports whether a and b are the same length and contain the same bytes.
  pub fn equal(a []u8, b []u8) bool

  // has_prefix reports whether s begins with prefix.
  pub fn has_prefix(s []u8, prefix []u8) bool

  // has_suffix reports whether s ends with suffix.
  pub fn has_suffix(s []u8, suffix []u8) bool

  // index returns the index of the first occurrence of sep in s, or -1.
  pub fn index(s []u8, sep []u8) int

  // index_byte returns the index of the first occurrence of c in s, or -1.
  pub fn index_byte(s []u8, c u8) int

  // join concatenates elems with sep between them into a new array.
  // It panics if the result length does not fit in an int.
  pub fn join(elems [][]u8, sep []u8) []u8

  // repeat returns a new array with b repeated count times.
  // A nonpositive count returns an empty array.
  // It panics if the result length does not fit in an int.
  pub fn repeat(b []u8, count int) []u8

  // replace returns a copy of s with the first n (or all if n < 0) non-overlapping
  // instances of old replaced by new.
  // An empty old matches at every byte boundary, including both ends.
  // It panics if the result length does not fit in an int.
  pub fn replace(s []u8, old []u8, new []u8, n int) []u8

  // split returns copies of the parts of s separated by sep.
  // An empty sep splits into individual bytes; an empty s then yields no parts.
  pub fn split(s []u8, sep []u8) [][]u8

  // split_n returns at most n copied parts, with the unsplit remainder in the last part.
  // A zero n returns no parts; a negative n returns all parts.
  // An empty sep splits into individual bytes; an empty s then yields no parts.
  pub fn split_n(s []u8, sep []u8, n int) [][]u8

  // to_lower returns a copy with ASCII letters lowercased.
  pub fn to_lower(s []u8) []u8

  // to_upper returns a copy with ASCII letters uppercased.
  pub fn to_upper(s []u8) []u8

  // trim removes leading/trailing bytes that are in cutset.
  pub fn trim(s []u8, cutset []u8) []u8

  // trim_prefix removes prefix from s if present.
  pub fn trim_prefix(s []u8, prefix []u8) []u8

  // trim_space trims leading/trailing ASCII whitespace.
  pub fn trim_space(s []u8) []u8

  // trim_suffix removes suffix from s if present.
  pub fn trim_suffix(s []u8, suffix []u8) []u8
