import std.algorithm.comparison;

/// Find `value` _among `values`, returning the 1-based index of the first matching value in `values`, or `0` if `value` is not _among `values`. The predicate `pred` is used to compare values, and uses equality by default.
uint among(alias pred = (a, b) => a == b, Value, Values...);

/// Executes one of a series of handlers based on the dynamic type of a class instance.
auto castSwitch(choices...)(Object switchObject);

/// Clamps `val` into the given bounds. Result has the same type as `val`.
T1 clamp(T1, T2, T3)(T1 val, T2 lower, T3 upper);
/// Compare two ranges lexicographically, returning a negative, zero or positive result according to their ordering.
auto cmp(R1, R2)(R1 r1, R2 r2);
/// Compare two ranges lexicographically, returning a negative, zero or positive result according to their ordering.
int cmp(alias pred, R1, R2)(R1 r1, R2 r2);

/// Returns the Levenshtein distance between `s` and `t`.
size_t levenshteinDistance(alias equals = (a,b) => a == b, Range1, Range2);

/// Returns the Levenshtein distance between `s` and `t`.
size_t levenshteinDistance(alias equals = (a,b) => a == b, Range1, Range2);

/// Iterates the passed arguments and returns the maximum value.
auto max(T...)(T args);

/// Iterates the passed arguments and returns the maximum value.
T max(T, U)(T a, U b);

/// Iterates the passed arguments and returns the minimum value.
auto min(T...)(T args);

/// Iterates the passed arguments and returns the minimum value.
T min(T, U)(T a, U b);

/// Returns one of a collection of expressions based on the value of the switch expression.
auto predSwitch(alias pred = "a == b", T, R ...)(T switchExpression, lazy R choices);

/// Checks if two or more ranges have the same number of elements. This function is optimized to always take advantage of the `length` member of either range if it exists.
bool isSameLength(Ranges...)(Ranges rs);

/// Checks if both ranges are permutations of each other.
bool isPermutation(Flag!"allocateGC" allocateGC, Range1, Range2);

/// Checks if both ranges are permutations of each other.
bool isPermutation(alias pred = "a == b", Range1, Range2);
