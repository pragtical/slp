import std.uni;
/// Copy from the end toward the beginning to avoid overwriting unread elements when the destination overlaps on the right.
void copyBackwards(T,U)(T[] src, U[] dest);
/// Copy from the beginning toward the end. For overlap on the right use backward copying.
void copyForward(T,U)(T[] src, U[] dest);
/// Force evaluation of the supplied lazy value before continuing with Unicode table generation.
auto force(T, F)(F from);
/// Force evaluation of the supplied lazy value before continuing with Unicode table generation.
auto force(T, F)(F from);
/// Force evaluation of the supplied lazy value before continuing with Unicode table generation.
auto force(T, F)(F from);
/// Repeat the low-order bit pattern to fill the specified width.
size_t replicateBits(size_t times, size_t bits)(size_t val);
/// Represent several indexed arrays in a combined storage layout for Unicode lookup data.
struct MultiArray(Types...);
/// Calculate storage requirements for the chosen packed element width and count.
size_t spaceFor(size_t _bits)(size_t new_len);
/// Address bit-packed table entries without expanding them to full-width integers.
struct PackedPtrImpl(T, size_t bits);
/// Address bit-packed table entries without expanding them to full-width integers.
struct PackedArrayViewImpl(T, size_t bits);
/// Generate an unrolled lookup over a bounded set of Unicode table entries at compile time.
string genUnrolledSwitchSearch(size_t size);
/// Return true for zero and for positive integers with exactly one set bit.
bool isPow2OrZero(size_t sz);
/// Locate the first ordered entry that is not less than the requested key.
size_t uniformLowerBound(alias pred, Range, T)(Range range, T needle);
/// Locate the first ordered entry that is not less than the requested key.
size_t switchUniformLowerBound(alias pred, Range, T)(Range range, T needle);
/// Share array storage until a write requires a private copy.
struct CowArray(SP=GcPolicy);
/// Render the stored entries as an array literal for generated Unicode data.
auto arrayRepr(T)(T x);
/// Restrict the requested value to the supported table or index bounds.
struct clamp(size_t bits);
/// Restrict the requested value to the supported table or index bounds.
struct clampIdx(size_t idx, size_t bits);
/// $(P Opaque wrapper around unsigned built-in integers and code unit (char/wchar/dchar) types. Parameter `sz` indicates that the value is confined to the range of [0, 2^^sz$(RPAREN). With this knowledge it can be packed more tightly when stored in certain data-structures like trie. )
struct BitPacked(T, size_t sz);
/// Wrapper, used in definition of custom data structures from `Trie` template. Applying it to a unary lambda function indicates that the returned value always fits within `bits` of bits.
struct assumeSize(alias Fn, size_t bits);
/// A helper for defining lambda function that yields a slice of certain bits from an unsigned integral value. The resulting lambda is wrapped in assumeSize and can be used directly with `Trie` template.
struct sliceBits(size_t from, size_t to);
/// Compare two Unicode property names for use in an ordered lookup table.
bool propertyNameLess(Char1, Char2)(const(Char1)[] a, const(Char2)[] b);
/// Resolve a Unicode property expression to its corresponding set of code points.
ptrdiff_t findUnicodeSet(alias table, C)(const scope C[] name);
/// Populate a Unicode set from the named property’s ranges.
bool loadUnicodeSet(alias table, Set, C)(const scope C[] name, ref Set dest);
/// Populate a Unicode set from the named property’s ranges.
bool loadProperty(Set=CodepointSet, C);
/// Expand the character set to include its corresponding case variants.
auto caseEnclose(CodepointSet set);
/// Resolve a Unicode property expression to its corresponding set of code points.
CodepointSet getUnicodeSet(const scope char[] name, bool negated,  bool casefold);
/// Parse character ranges, properties and set operations in a Unicode set expression.
struct UnicodeSetParser(Range);

/// Computes the length of grapheme cluster starting at `index`.
size_t graphemeStride(C)(const scope C[] input, size_t index);
/// Decode the next grapheme cluster, grouping combining characters with their base.
Grapheme decodeGrapheme(Input)(ref Input inp);
/// Consume one extended grapheme cluster, advancing past all code points that form it. `s.popGrapheme() == 8`.
size_t popGrapheme(Input)(ref Input inp);
/// Traverse user-perceived characters as grapheme clusters. A cluster can span multiple code points.
auto byGrapheme(Range)(Range range);
/// Decode the input into Unicode code points lazily. A code point can occupy several input code units.
auto byCodePoint(Range)(Range range);
/// Decode the input into Unicode code points lazily. A code point can occupy several input code units.
auto byCodePoint(Range)(Range range);
/// Compare Unicode text without regard to case. The sign of the result gives the lexical ordering. `sicmp("Август", "авгусТ") == 0`.
int sicmp(S1, S2)(scope S1 r1, scope S2 r2);

/// Does case insensitive comparison of `r1` and `r2`.
int icmp(S1, S2)(S1 r1, S2 r2);
/// Return the canonical combining class used to order combining marks during normalization. `combiningClass(ch) == 0`.
ubyte combiningClass(dchar ch);
/// Test for a Hangul jamo of the specified syllable class. L, V and T denote leading, vowel and trailing components.
bool isJamoL(dchar ch);
/// Test for a Hangul jamo of the specified syllable class. L, V and T denote leading, vowel and trailing components.
bool isJamoT(dchar ch);
/// Test for a Hangul jamo of the specified syllable class. L, V and T denote leading, vowel and trailing components.
bool isJamoV(dchar ch);
/// Normalize the syllable’s code point to its index in the precomposed Hangul syllable block.
int hangulSyllableIndex(dchar ch);
/// Combine a compatible sequence of Hangul jamo into a precomposed syllable.
void hangulRecompose(scope dchar[] seq);

/// Decomposes a Hangul syllable. If `ch` is not a composed syllable then this function returns `Grapheme` containing only `ch` as is.
Grapheme decomposeHangul(dchar ch);

/// Try to compose hangul syllable out of a leading consonant (`lead`), a `vowel` and optional `trailing` consonant jamos.
dchar composeJamo(dchar lead, dchar vowel, dchar trailing=dchar.init);
/// Test whether a Unicode code point belongs to the lower category. `low == ch || isLower(low), format("%s -> %s", ch, low)`.
bool isLower(dchar c);
/// Test whether a Unicode code point belongs to the upper category. `up == ch || isUpper(up) || title[up],`.
bool isUpper(dchar c);
/// Iterate over a Unicode case-converted view without allocating a complete new string.
auto asLowerCase(Range)(Range str);
/// Iterate over a Unicode case-converted view without allocating a complete new string.
auto asUpperCase(Range)(Range str);
/// Iterate over a Unicode case-converted view without allocating a complete new string.
auto asLowerCase(Range)(auto ref Range str);
/// Iterate over a Unicode case-converted view without allocating a complete new string.
auto asUpperCase(Range)(auto ref Range str);
/// Iterate over a Unicode case-converted view without allocating a complete new string.
auto asCapitalized(Range)(Range str);
/// Iterate over a Unicode case-converted view without allocating a complete new string.
auto asCapitalized(Range)(auto ref Range str);

/// Converts `s` to lowercase (by performing Unicode lowercase mapping) in place. For a few characters string length may increase after the transformation, in such a case the function reallocates exactly once. If `s` does not have any uppercase characters, then `s` is unaltered.
void toLowerInPlace(C)(ref C[] s);

/// Converts `s` to uppercase (by performing Unicode uppercase mapping) in place. For a few characters string length may increase after the transformation, in such a case the function reallocates exactly once. If `s` does not have any lowercase characters, then `s` is unaltered.
void toUpperInPlace(C)(ref C[] s);
/// Map the code point to its corresponding lowercase or uppercase form where the Unicode mapping permits it. `sy == toLower(upper[i])`.
dchar toLower(dchar c);
/// Map the code point to its corresponding lowercase or uppercase form where the Unicode mapping permits it. `sx == toUpper(slwr)`.
dchar toUpper(dchar c);
/// Test whether a Unicode code point belongs to the alpha category. `(ch in alpha) == isAlpha(ch)`.
bool isAlpha(dchar c);
/// Test whether a Unicode code point belongs to the mark category. `(ch in mark) == isMark(ch)`.
bool isMark(dchar c);
/// Test whether a Unicode code point belongs to the number category. `(ch in n) == isNumber(ch)`.
bool isNumber(dchar c);
/// Test whether a Unicode code point belongs to the alpha num category. `((ch in n) || (ch in alpha)) == isAlphaNum(ch)`.
bool isAlphaNum(dchar c);
/// Test whether a Unicode code point belongs to the punctuation category.
bool isPunctuation(dchar c);
/// Test whether a Unicode code point belongs to the symbol category.
bool isSymbol(dchar c);
/// Test whether a Unicode code point belongs to the space category. `isSpace(ch) == space[ch]`.
bool isSpace(dchar c);
/// Test whether a Unicode code point belongs to the graphical category. `(ch in set) == isGraphical(ch)`.
bool isGraphical(dchar c);
/// Test whether a Unicode code point belongs to the control category. `isControl(ch) == cc[ch]`.
bool isControl(dchar c);
/// Test whether a Unicode code point belongs to the format category.
bool isFormat(dchar c);
/// Test whether a Unicode code point belongs to the private use category.
bool isPrivateUse(dchar c);
/// Test whether a Unicode code point belongs to the surrogate category.
bool isSurrogate(dchar c);
/// Test whether a Unicode code point belongs to the surrogate hi category.
bool isSurrogateHi(dchar c);
/// Test whether a Unicode code point belongs to the surrogate lo category.
bool isSurrogateLo(dchar c);
/// Test whether a Unicode code point belongs to the non character category.
bool isNonCharacter(dchar c);

/// Converts `s` to lowercase using locale-aware special casing rules from Unicode 3.13 Section 3.13. Unlike `toLower`, this function handles conditional casing rules that depend on surrounding context and language, such as:
string toLowerSpecial(string s, CasingLanguage lang);

/// Converts `s` to uppercase using locale-aware special casing rules from Unicode 3.13 Section 3.13. Unlike `toUpper`, this function handles conditional casing rules that depend on surrounding context and language, such as:
string toUpperSpecial(string s, CasingLanguage lang);

/// Converts `s` to titlecase using locale-aware special casing rules from Unicode 3.13 Section 3.13. Unlike the existing titlecase conversion, this function handles conditional casing rules that depend on surrounding context and language.
string toTitleSpecial(string s, CasingLanguage lang);

/// Look up special casing for a codepoint in a given language context. Returns SpecialCasing with empty dstrings if no mapping exists.
SpecialCasing getSpecialCasing(dchar c, CasingLanguage lang);

/// Evaluate a SpecialCasingCondition given the current position in a UTF-8 string. Works directly on raw bytes with on-the-fly decoding, avoiding any allocation. Returns true if the condition is satisfied.
bool evalCondition(SpecialCasingCondition cond, scope const(char)[] s, size_t bytePos);
