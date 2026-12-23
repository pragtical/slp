import std.windows.charset;
/// Convert a NUL-terminated multibyte string in the current encoding to a D string.
string fromMBSz(return scope immutable(char)* s, int codePage = 0);
