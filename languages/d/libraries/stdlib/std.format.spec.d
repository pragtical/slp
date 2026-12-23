import std.format.spec;

/// A general handler for format strings.
struct FormatSpec(Char);
/// Check the parsed flags and conversion type before formatting a value. Invalid combinations raise a formatting error.
void enforceValidFormatSpec(T, Char)(scope const ref FormatSpec!Char f);
