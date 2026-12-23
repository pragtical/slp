import std.encoding;
/// Iterate decoded Unicode scalar values, combining input code units where required.
struct CodePoints(E);
/// View the underlying code units of a string without decoding them to Unicode code points.
struct CodeUnits(E);

/// Returns true if c is a valid code point
bool isValidCodePoint(dchar c);

/// Returns true iff it is possible to represent the specified codepoint in the encoding.
bool canEncode(E)(dchar c);

/// Returns true if the code unit is legal. For example, the byte 0x80 would not be legal in ASCII, because ASCII code units must always be in the range 0x00 to 0x7F.
bool isValidCodeUnit(E)(E c);

/// Returns true if the string is encoded correctly
bool isValid(E)(const(E)[] s);

/// Returns the length of the longest possible substring, starting from the first code unit, which is validly encoded.
size_t validLength(E)(const(E)[] s);

/// Returns the length of the first encoded sequence.
size_t firstSequence(E)(const(E)[] s);

/// Returns the length of the last encoded sequence.
size_t lastSequence(E)(const(E)[] s);

/// Returns the array index at which the (n+1)th code point begins.
ptrdiff_t index(E)(const(E)[] s,int n);

/// Decodes a single code point.
dchar decode(S)(ref S s);

/// Decodes a single code point from the end of a string.
dchar decodeReverse(E)(ref const(E)[] s);

/// Decodes a single code point. The input does not have to be valid.
dchar safeDecode(S)(ref S s);

/// Returns the number of code units required to encode a single code point.
size_t encodedLength(E)(dchar c);

/// Encodes a single code point.
E[] encode(E)(dchar c);

/// Encodes a single code point into an array.
size_t encode(E)(dchar c, E[] array);
/// Encodes a single code point. `scheme.encode(chr,buffer) == 1`.
size_t encode(E, R)(dchar c, auto ref R range);

/// Encodes a single code point to a delegate.
void encode(E)(dchar c, void delegate(E) dg);

/// Encodes the contents of `s` in units of type `Tgt`, writing the result to an output range.
size_t encode(Tgt, Src, R)(in Src[] s, R range);

/// Convert a string from one encoding to another.
void transcode(Src, Dst)(Src[] s, out Dst[] r);
