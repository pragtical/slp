import std.format.write;

/// Converts its arguments according to a format string and writes the result to an output range.
uint formattedWrite(Writer, Char, Args...)(auto ref Writer w, const scope Char[] fmt, Args args);

/// Converts its arguments according to a format string and writes the result to an output range.
uint formattedWrite(alias fmt, Writer, Args...)(auto ref Writer w, Args args);

/// Formats a value of any type according to a format specifier and writes the result to an output range.
void formatValue(Writer, T, Char)(auto ref Writer w, auto ref T val, scope const ref FormatSpec!Char f);
