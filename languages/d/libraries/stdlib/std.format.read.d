import std.format.read;

/// Reads an input range according to a format string and stores the read values into its arguments.
uint formattedRead(Range, Char, Args...)(auto ref Range r, const(Char)[] fmt, auto ref Args args);

/// Reads an input range according to a format string and stores the read values into its arguments.
uint formattedRead(alias fmt, Range, Args...)(auto ref Range r, auto ref Args args);

/// Reads a value from the given _input range and converts it according to a format specifier.
T unformatValue(T, Range, Char)(ref Range input, scope const ref FormatSpec!Char spec);
