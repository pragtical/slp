import std.utf;

/// Check whether the given Unicode code point is valid.
bool isValidDchar(dchar c);

/// Checks if a single character forms a valid code point.
bool isValidCodepoint(Char)(Char c);

/// Calculate the length of the UTF sequence starting at `index` in `str`.
uint stride(S)(auto ref S str, size_t index);

/// Calculate the length of the UTF sequence starting at `index` in `str`.
uint stride(S)(auto ref S str);

/// Calculate the length of the UTF sequence starting at `index` in `str`.
uint stride(S)(auto ref S str, size_t index);

/// Calculate the length of the UTF sequence starting at `index` in `str`.
uint stride(S)(auto ref S str);

/// Calculate the length of the UTF sequence starting at `index` in `str`.
uint stride(S)(auto ref S str);

/// Calculate the length of the UTF sequence starting at `index` in `str`.
uint stride(S)(auto ref S str, size_t index = 0);

/// Calculate the length of the UTF sequence ending one code unit before `index` in `str`.
uint strideBack(S)(auto ref S str, size_t index);

/// Calculate the length of the UTF sequence ending one code unit before `index` in `str`.
uint strideBack(S)(auto ref S str);

/// Calculate the length of the UTF sequence ending one code unit before `index` in `str`.
uint strideBack(S)(auto ref S str);

/// Calculate the length of the UTF sequence ending one code unit before `index` in `str`.
uint strideBack(S)(auto ref S str, size_t index);

/// Calculate the length of the UTF sequence ending one code unit before `index` in `str`.
uint strideBack(S)(auto ref S str);

/// Calculate the length of the UTF sequence ending one code unit before `index` in `str`.
uint strideBack(S)(auto ref S str, size_t index);

/// Calculate the length of the UTF sequence ending one code unit before `index` in `str`.
uint strideBack(S)(auto ref S str);

/// Given `index` into `str` and assuming that `index` is at the start of a UTF sequence, `toUCSindex` determines the number of UCS characters up to `index`. So, `index` is the index of a code unit at the beginning of a code point, and the return value is how many code points into the string that that code point is.
size_t toUCSindex(C)(const(C)[] str, size_t index);

/// Given a UCS index `n` into `str`, returns the UTF index. So, `n` is how many code points into the string the code point is, and the array index of the code unit is returned.
size_t toUTFindex(C)(const(C)[] str, size_t n);

/// Decodes and returns the code point starting at `str[index]`. `index` is advanced to one past the decoded code point. If the code point is not well-formed, then a `UTFException` is thrown and `index` remains unchanged.
dchar decode(UseReplacementDchar useReplacementDchar = No.useReplacementDchar, S)(auto ref S str, ref size_t index);

/// Decodes and returns the code point starting at `str[index]`. `index` is advanced to one past the decoded code point. If the code point is not well-formed, then a `UTFException` is thrown and `index` remains unchanged.
dchar decode(UseReplacementDchar useReplacementDchar = No.useReplacementDchar, S);

/// `decodeFront` is a variant of `decode` which specifically decodes the first code point.
dchar decodeFront(UseReplacementDchar useReplacementDchar = No.useReplacementDchar, S);

/// `decodeFront` is a variant of `decode` which specifically decodes the first code point.
dchar decodeFront(UseReplacementDchar useReplacementDchar = No.useReplacementDchar, S);

/// `decodeFront` is a variant of `decode` which specifically decodes the first code point.
dchar decodeFront(UseReplacementDchar useReplacementDchar = No.useReplacementDchar, S)(ref S str);

/// `decodeBack` is a variant of `decode` which specifically decodes the last code point. Unlike `decode`, `decodeBack` accepts any bidirectional range of code units (rather than just a string or random access range). It also takes the range by `ref` and pops off the elements as it decodes them. If `numCodeUnits` is passed in, it gets set to the number of code units which were in the code point which was decoded.
dchar decodeBack(UseReplacementDchar useReplacementDchar = No.useReplacementDchar, S);

/// `decodeBack` is a variant of `decode` which specifically decodes the last code point. Unlike `decode`, `decodeBack` accepts any bidirectional range of code units (rather than just a string or random access range). It also takes the range by `ref` and pops off the elements as it decodes them. If `numCodeUnits` is passed in, it gets set to the number of code units which were in the code point which was decoded.
dchar decodeBack(UseReplacementDchar useReplacementDchar = No.useReplacementDchar, S);

/// `decodeBack` is a variant of `decode` which specifically decodes the last code point. Unlike `decode`, `decodeBack` accepts any bidirectional range of code units (rather than just a string or random access range). It also takes the range by `ref` and pops off the elements as it decodes them. If `numCodeUnits` is passed in, it gets set to the number of code units which were in the code point which was decoded.
dchar decodeBack(UseReplacementDchar useReplacementDchar = No.useReplacementDchar, S)(ref S str);

/// Encodes `c` into the static array, `buf`, and returns the actual length of the encoded character (a number between `1` and `4` for `char[4]` buffers and a number between `1` and `2` for `wchar[2]` buffers).
size_t encode(UseReplacementDchar useReplacementDchar = No.useReplacementDchar);

/// Encodes `c` into the static array, `buf`, and returns the actual length of the encoded character (a number between `1` and `4` for `char[4]` buffers and a number between `1` and `2` for `wchar[2]` buffers).
size_t encode(UseReplacementDchar useReplacementDchar = No.useReplacementDchar);

/// Encodes `c` into the static array, `buf`, and returns the actual length of the encoded character (a number between `1` and `4` for `char[4]` buffers and a number between `1` and `2` for `wchar[2]` buffers).
size_t encode(UseReplacementDchar useReplacementDchar = No.useReplacementDchar);

/// Encodes `c` in `str`'s encoding and appends it to `str`.
void encode(UseReplacementDchar useReplacementDchar = No.useReplacementDchar);

/// Encodes `c` in `str`'s encoding and appends it to `str`.
void encode(UseReplacementDchar useReplacementDchar = No.useReplacementDchar);

/// Encodes `c` in `str`'s encoding and appends it to `str`.
void encode(UseReplacementDchar useReplacementDchar = No.useReplacementDchar);

/// Returns the number of code units that are required to encode the code point `c` when `C` is the character type used to encode it.
ubyte codeLength(C)(dchar c);

/// Returns the number of code units that are required to encode `str` in a string whose character type is `C`. This is particularly useful when slicing one string with the length of another and the two string types use different character types.
size_t codeLength(C, InputRange)(InputRange input);

/// Returns whether the given string is well-formed Unicode or not.
bool isValidUTF(S)(S str);

/// Checks to see if `str` is well-formed unicode or not.
void validate(S)(in S str);

/// Encodes the elements of `s` to UTF-8 and returns a newly allocated string of the elements.
string toUTF8(S)(S s);

/// Encodes the elements of `s` to UTF-16 and returns a newly GC allocated `wstring` of the elements.
wstring toUTF16(S)(S s);

/// Encodes the elements of `s` to UTF-32 and returns a newly GC allocated `dstring` of the elements.
dstring toUTF32(S)(scope S s);

/// Returns the total number of code points encoded in `str`.
size_t count(C)(const(C)[] str);

/// Iterate a range of characters by `https://en.wikipedia.org/wiki/Code_unit, code unit`.
auto byCodeUnit(R)(R r);
