// `cmp` provides generic comparison, range, and default-value helpers. Ordered helpers accept numbers, strings, and types with suitable comparison operators. `coalesce` requires equality comparison with the type's default value.
module cmp

  // clamp restricts x to the range [lo, hi].
  // The caller must supply lo <= hi, with neither bound NaN.
  // A NaN x is returned unchanged, as in math.clamp.
  pub fn clamp(x T, lo T, hi T) T

  // coalesce returns the first of vals that differs from the default value T{},
  // or T{} when all values are default or no values are supplied.
  // Struct defaults apply. NaN is non-default; either floating point zero is default.
  pub fn coalesce(vals ...T) T

  // compare returns -1 if a < b, 0 if a == b, and 1 if a > b.
  // For floating point types, NaN sorts before all non-NaN values and compares
  // equal to NaN. Negative and positive zero compare equal.
  pub fn compare(a T, b T) int

  // less reports whether a sorts before b, using the same ordering as compare.
  pub fn less(a T, b T) bool

  // max returns the larger of a and b.
  // For floating point types, either NaN argument produces NaN, as in math.max.
  // Equal non-NaN values return b, including negative and positive zero.
  pub fn max(a T, b T) T

  // min returns the smaller of a and b.
  // For floating point types, either NaN argument produces NaN, as in math.min.
  // Equal non-NaN values return b, including negative and positive zero.
  pub fn min(a T, b T) T
