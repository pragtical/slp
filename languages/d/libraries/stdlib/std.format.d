import std.format;
/// Render a single value to the output sink according to a parsed format specification.
void formatElement(Writer, T, Char)(auto ref Writer w, T val, scope const ref FormatSpec!Char f);
/// Render a single value to the output sink according to a parsed format specification.
void formatElement(Writer, T, Char)(auto ref Writer w, T val, scope const ref FormatSpec!Char f);
/// Render a single value to the output sink according to a parsed format specification.
void formatElement(Writer, T, Char)(auto ref Writer w, auto ref T val, scope const ref FormatSpec!Char f);
/// Parse a single value from the input range under the given format specification.
T unformatElement(T, Range, Char)(ref Range input, scope const ref FormatSpec!Char spec);

/// Converts its arguments according to a format string into a buffer. The buffer has to be large enough to hold the formatted string.
char[] sformat(Char, Args...)(return scope char[] buf, scope const(Char)[] fmt, Args args);

/// Converts its arguments according to a format string into a buffer. The buffer has to be large enough to hold the formatted string.
char[] sformat(alias fmt, Args...)(char[] buf, Args args);
