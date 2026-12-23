import std.algorithm.setops;

/// Lazily computes the Cartesian product of two or more ranges. The product is a range of tuples of elements from each respective range.
auto cartesianProduct(R1, R2)(R1 range1, R2 range2);

/// Lazily computes the Cartesian product of two or more ranges. The product is a range of tuples of elements from each respective range.
auto cartesianProduct(RR...)(RR ranges);

/// Lazily computes the Cartesian product of two or more ranges. The product is a range of tuples of elements from each respective range.
auto cartesianProduct(R1, R2, RR...)(R1 range1, R2 range2, RR otherRanges);

/// Merges multiple sets.
struct MultiwayMerge(alias less, RangeOfRanges);

/// Computes the union of multiple ranges.
auto multiwayUnion(alias less = "a < b", RangeOfRanges)(RangeOfRanges ror);

/// Lazily computes the difference of `r1` and `r2`. The two ranges are assumed to be sorted by `less`. The element types of the two ranges must have a common type.
struct SetDifference(alias less = "a < b", R1, R2);
/// Iterate over elements shared by sorted input ranges. The ranges must use the same ordering predicate.
struct SetIntersection(alias less = "a < b", Rs...);

/// Lazily computes the symmetric difference of `r1` and `r2`, i.e. the elements that are present in exactly one of `r1` and `r2`. The two ranges are assumed to be sorted by `less`, and the output is also sorted by `less`. The element types of the two ranges must have a common type.
struct SetSymmetricDifference(alias less = "a < b", R1, R2);

/// Lazily computes the union of two or more ranges `rs`. The ranges are assumed to be sorted by `less`. Elements in the output are unique. The element types of all ranges must have a common type.
auto setUnion(alias less = "a < b", Rs...);
