import std.regex;

/// A range that lazily produces a string output escaped to be used inside of a regular expression.
auto escaper(Range)(Range r);
