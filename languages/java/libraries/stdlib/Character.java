/**
 * The `Character` class is the `wrapper class` for values of the primitive type `char`.
 */
public class Character extends Serializable, Comparable, Constable {

  /**
   * The minimum radix available for conversion to and from strings.
   */
  public static final int MIN_RADIX;

  /**
   * The maximum radix available for conversion to and from strings.
   */
  public static final int MAX_RADIX;

  /**
   * The constant value of this field is the smallest value of type `char`, `'\u0000'`.
   */
  public static final char MIN_VALUE;

  /**
   * The constant value of this field is the largest value of type `char`, `'\uFFFF'`.
   */
  public static final char MAX_VALUE;

  /**
   * The `Class` instance representing the primitive type `char`.
   */
  public static final Class<Character> TYPE;

  /**
   * General category "Cn" in the Unicode specification.
   */
  public static final byte UNASSIGNED;

  /**
   * General category "Lu" in the Unicode specification.
   */
  public static final byte UPPERCASE_LETTER;

  /**
   * General category "Ll" in the Unicode specification.
   */
  public static final byte LOWERCASE_LETTER;

  /**
   * General category "Lt" in the Unicode specification.
   */
  public static final byte TITLECASE_LETTER;

  /**
   * General category "Lm" in the Unicode specification.
   */
  public static final byte MODIFIER_LETTER;

  /**
   * General category "Lo" in the Unicode specification.
   */
  public static final byte OTHER_LETTER;

  /**
   * General category "Mn" in the Unicode specification.
   */
  public static final byte NON_SPACING_MARK;

  /**
   * General category "Me" in the Unicode specification.
   */
  public static final byte ENCLOSING_MARK;

  /**
   * General category "Mc" in the Unicode specification.
   */
  public static final byte COMBINING_SPACING_MARK;

  /**
   * General category "Nd" in the Unicode specification.
   */
  public static final byte DECIMAL_DIGIT_NUMBER;

  /**
   * General category "Nl" in the Unicode specification.
   */
  public static final byte LETTER_NUMBER;

  /**
   * General category "No" in the Unicode specification.
   */
  public static final byte OTHER_NUMBER;

  /**
   * General category "Zs" in the Unicode specification.
   */
  public static final byte SPACE_SEPARATOR;

  /**
   * General category "Zl" in the Unicode specification.
   */
  public static final byte LINE_SEPARATOR;

  /**
   * General category "Zp" in the Unicode specification.
   */
  public static final byte PARAGRAPH_SEPARATOR;

  /**
   * General category "Cc" in the Unicode specification.
   */
  public static final byte CONTROL;

  /**
   * General category "Cf" in the Unicode specification.
   */
  public static final byte FORMAT;

  /**
   * General category "Co" in the Unicode specification.
   */
  public static final byte PRIVATE_USE;

  /**
   * General category "Cs" in the Unicode specification.
   */
  public static final byte SURROGATE;

  /**
   * General category "Pd" in the Unicode specification.
   */
  public static final byte DASH_PUNCTUATION;

  /**
   * General category "Ps" in the Unicode specification.
   */
  public static final byte START_PUNCTUATION;

  /**
   * General category "Pe" in the Unicode specification.
   */
  public static final byte END_PUNCTUATION;

  /**
   * General category "Pc" in the Unicode specification.
   */
  public static final byte CONNECTOR_PUNCTUATION;

  /**
   * General category "Po" in the Unicode specification.
   */
  public static final byte OTHER_PUNCTUATION;

  /**
   * General category "Sm" in the Unicode specification.
   */
  public static final byte MATH_SYMBOL;

  /**
   * General category "Sc" in the Unicode specification.
   */
  public static final byte CURRENCY_SYMBOL;

  /**
   * General category "Sk" in the Unicode specification.
   */
  public static final byte MODIFIER_SYMBOL;

  /**
   * General category "So" in the Unicode specification.
   */
  public static final byte OTHER_SYMBOL;

  /**
   * General category "Pi" in the Unicode specification.
   */
  public static final byte INITIAL_QUOTE_PUNCTUATION;

  /**
   * General category "Pf" in the Unicode specification.
   */
  public static final byte FINAL_QUOTE_PUNCTUATION;

  /**
   * Undefined bidirectional character type.
   */
  public static final byte DIRECTIONALITY_UNDEFINED;

  /**
   * Strong bidirectional character type "L" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_LEFT_TO_RIGHT;

  /**
   * Strong bidirectional character type "R" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_RIGHT_TO_LEFT;

  /**
   * Strong bidirectional character type "AL" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_RIGHT_TO_LEFT_ARABIC;

  /**
   * Weak bidirectional character type "EN" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_EUROPEAN_NUMBER;

  /**
   * Weak bidirectional character type "ES" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_EUROPEAN_NUMBER_SEPARATOR;

  /**
   * Weak bidirectional character type "ET" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_EUROPEAN_NUMBER_TERMINATOR;

  /**
   * Weak bidirectional character type "AN" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_ARABIC_NUMBER;

  /**
   * Weak bidirectional character type "CS" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_COMMON_NUMBER_SEPARATOR;

  /**
   * Weak bidirectional character type "NSM" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_NONSPACING_MARK;

  /**
   * Weak bidirectional character type "BN" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_BOUNDARY_NEUTRAL;

  /**
   * Neutral bidirectional character type "B" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_PARAGRAPH_SEPARATOR;

  /**
   * Neutral bidirectional character type "S" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_SEGMENT_SEPARATOR;

  /**
   * Neutral bidirectional character type "WS" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_WHITESPACE;

  /**
   * Neutral bidirectional character type "ON" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_OTHER_NEUTRALS;

  /**
   * Strong bidirectional character type "LRE" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_LEFT_TO_RIGHT_EMBEDDING;

  /**
   * Strong bidirectional character type "LRO" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_LEFT_TO_RIGHT_OVERRIDE;

  /**
   * Strong bidirectional character type "RLE" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_RIGHT_TO_LEFT_EMBEDDING;

  /**
   * Strong bidirectional character type "RLO" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_RIGHT_TO_LEFT_OVERRIDE;

  /**
   * Weak bidirectional character type "PDF" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_POP_DIRECTIONAL_FORMAT;

  /**
   * Weak bidirectional character type "LRI" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_LEFT_TO_RIGHT_ISOLATE;

  /**
   * Weak bidirectional character type "RLI" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_RIGHT_TO_LEFT_ISOLATE;

  /**
   * Weak bidirectional character type "FSI" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_FIRST_STRONG_ISOLATE;

  /**
   * Weak bidirectional character type "PDI" in the Unicode specification.
   */
  public static final byte DIRECTIONALITY_POP_DIRECTIONAL_ISOLATE;

  /**
   * The minimum value of a Unicode high-surrogate code unit in the UTF-16 encoding, constant `'\uD800'`.
   */
  public static final char MIN_HIGH_SURROGATE;

  /**
   * The maximum value of a Unicode high-surrogate code unit in the UTF-16 encoding, constant `'\uDBFF'`.
   */
  public static final char MAX_HIGH_SURROGATE;

  /**
   * The minimum value of a Unicode low-surrogate code unit in the UTF-16 encoding, constant `'\uDC00'`.
   */
  public static final char MIN_LOW_SURROGATE;

  /**
   * The maximum value of a Unicode low-surrogate code unit in the UTF-16 encoding, constant `'\uDFFF'`.
   */
  public static final char MAX_LOW_SURROGATE;

  /**
   * The minimum value of a Unicode surrogate code unit in the UTF-16 encoding, constant `'\uD800'`.
   */
  public static final char MIN_SURROGATE;

  /**
   * The maximum value of a Unicode surrogate code unit in the UTF-16 encoding, constant `'\uDFFF'`.
   */
  public static final char MAX_SURROGATE;

  /**
   * The minimum value of a Unicode supplementary code point, constant `U+10000`.
   */
  public static final int MIN_SUPPLEMENTARY_CODE_POINT;

  /**
   * The minimum value of a Unicode code point, constant `U+0000`.
   */
  public static final int MIN_CODE_POINT;

  /**
   * The maximum value of a Unicode code point, constant `U+10FFFF`.
   */
  public static final int MAX_CODE_POINT;

  /**
   * Returns an `Optional` containing the nominal descriptor for this instance.
   * @return an `Optional` describing the `Character` instance
   */
  public Optional<DynamicConstantDesc<Character>> describeConstable();

  /**
   * Constructs a newly allocated `Character` object that represents the specified `char` value.
   * @param value the value to be represented by the `Character` object.
   */
  public Character(char value);

  /**
   * Returns a `Character` instance representing the specified `char` value.
   * @param c a char value.
   * @return a `Character` instance representing `c`.
   */
  public static Character valueOf(char c);

  /**
   * Returns the value of this `Character` object.
   * @return the primitive `char` value represented by this object.
   */
  public char charValue();

  /**
   * Returns a hash code for this `Character`; equal to the result of invoking `charValue()`.
   * @return a hash code value for this `Character`
   */
  public int hashCode();

  /**
   * Returns a hash code for a `char` value; compatible with `Character.hashCode()`.
   * @param value The `char` for which to return a hash code.
   * @return a hash code value for a `char` value.
   */
  public static int hashCode(char value);

  /**
   * Compares this object against the specified object.
   * @param obj the object to compare with.
   * @return `true` if the objects are the same; `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns a `String` object representing this `Character`'s value.
   * @return a string representation of this object.
   */
  public String toString();

  /**
   * Returns a `String` object representing the specified `char`.
   * @param c the `char` to be converted
   * @return the string representation of the specified `char`
   */
  public static String toString(char c);

  /**
   * Returns a `String` object representing the specified character (Unicode code point).
   * @param codePoint the `codePoint` to be converted
   * @return the string representation of the specified `codePoint`
   * @throws IllegalArgumentException if the specified `codePoint` is not a `valid Unicode code point`.
   */
  public static String toString(int codePoint);

  /**
   * Determines whether the specified code point is a valid Unicode code point value.
   * @param codePoint the Unicode code point to be tested
   * @return `true` if the specified code point value is between `#MIN_CODE_POINT` and `#MAX_CODE_POINT` inclusive; `false` otherwise.
   */
  public static boolean isValidCodePoint(int codePoint);

  /**
   * Determines whether the specified character (Unicode code point) is in the Basic Multilingual Plane (BMP).
   * @param codePoint the character (Unicode code point) to be tested
   * @return `true` if the specified code point is between `#MIN_VALUE` and `#MAX_VALUE` inclusive; `false` otherwise.
   */
  public static boolean isBmpCodePoint(int codePoint);

  /**
   * Determines whether the specified character (Unicode code point) is in the supplementary character range.
   * @param codePoint the character (Unicode code point) to be tested
   * @return `true` if the specified code point is between `#MIN_SUPPLEMENTARY_CODE_POINT` and `#MAX_CODE_POINT` inclusive; `false` otherwise.
   */
  public static boolean isSupplementaryCodePoint(int codePoint);

  /**
   * Determines if the given `char` value is a Unicode high-surrogate code unit (also known as leading-surrogate code unit).
   * @param ch the `char` value to be tested.
   * @return `true` if the `char` value is between `#MIN_HIGH_SURROGATE` and `#MAX_HIGH_SURROGATE` inclusive; `false` otherwise.
   */
  public static boolean isHighSurrogate(char ch);

  /**
   * Determines if the given `char` value is a Unicode low-surrogate code unit (also known as trailing-surrogate code unit).
   * @param ch the `char` value to be tested.
   * @return `true` if the `char` value is between `#MIN_LOW_SURROGATE` and `#MAX_LOW_SURROGATE` inclusive; `false` otherwise.
   */
  public static boolean isLowSurrogate(char ch);

  /**
   * Determines if the given `char` value is a Unicode surrogate code unit.
   * @param ch the `char` value to be tested.
   * @return `true` if the `char` value is between `#MIN_SURROGATE` and `#MAX_SURROGATE` inclusive; `false` otherwise.
   */
  public static boolean isSurrogate(char ch);

  /**
   * Determines whether the specified pair of `char` values is a valid Unicode surrogate pair.
   * @param high the high-surrogate code value to be tested
   * @param low the low-surrogate code value to be tested
   * @return `true` if the specified high and low-surrogate code values represent a valid surrogate pair; `false` otherwise.
   */
  public static boolean isSurrogatePair(char high, char low);

  /**
   * Determines the number of `char` values needed to represent the specified character (Unicode code point).
   * @param codePoint the character (Unicode code point) to be tested.
   * @return 2 if the character is a valid supplementary character; 1 otherwise.
   */
  public static int charCount(int codePoint);

  /**
   * Converts the specified surrogate pair to its supplementary code point value.
   * @param high the high-surrogate code unit
   * @param low the low-surrogate code unit
   * @return the supplementary code point composed from the specified surrogate pair.
   */
  public static int toCodePoint(char high, char low);

  /**
   * Returns the code point at the given index of the `CharSequence`.
   * @param seq a sequence of `char` values (Unicode code units)
   * @param index the index to the `char` values (Unicode code units) in `seq` to be converted
   * @return the Unicode code point at the given index
   * @throws NullPointerException if `seq` is null.
   * @throws IndexOutOfBoundsException if the value `index` is negative or not less than `seq.length()`.
   */
  public static int codePointAt(CharSequence seq, int index);

  /**
   * Returns the code point at the given index of the `char` array.
   * @param a the `char` array
   * @param index the index to the `char` values (Unicode code units) in the `char` array to be converted
   * @return the Unicode code point at the given index
   * @throws NullPointerException if `a` is null.
   * @throws IndexOutOfBoundsException if the value `index` is negative or not less than the length of the `char` array.
   */
  public static int codePointAt(char[] a, int index);

  /**
   * Returns the code point at the given index of the `char` array, where only array elements with `index` less than `limit` can be used.
   * @param a the `char` array
   * @param index the index to the `char` values (Unicode code units) in the `char` array to be converted
   * @param limit the index after the last array element that can be used in the `char` array
   * @return the Unicode code point at the given index
   * @throws NullPointerException if `a` is null.
   * @throws IndexOutOfBoundsException if the `index` argument is negative or not less than the `limit` argument, or if the `limit` argument is negative or greater than the length of the `char` array.
   */
  public static int codePointAt(char[] a, int index, int limit);

  /**
   * Returns the code point preceding the given index of the `CharSequence`.
   * @param seq the `CharSequence` instance
   * @param index the index following the code point that should be returned
   * @return the Unicode code point value before the given index.
   * @throws NullPointerException if `seq` is null.
   * @throws IndexOutOfBoundsException if the `index` argument is less than 1 or greater than `seq.length()`.
   */
  public static int codePointBefore(CharSequence seq, int index);

  /**
   * Returns the code point preceding the given index of the `char` array.
   * @param a the `char` array
   * @param index the index following the code point that should be returned
   * @return the Unicode code point value before the given index.
   * @throws NullPointerException if `a` is null.
   * @throws IndexOutOfBoundsException if the `index` argument is less than 1 or greater than the length of the `char` array
   */
  public static int codePointBefore(char[] a, int index);

  /**
   * Returns the code point preceding the given index of the `char` array, where only array elements with `index` greater than or equal to `start` can be used.
   * @param a the `char` array
   * @param index the index following the code point that should be returned
   * @param start the index of the first array element in the `char` array
   * @return the Unicode code point value before the given index.
   * @throws NullPointerException if `a` is null.
   * @throws IndexOutOfBoundsException if the `index` argument is not greater than the `start` argument or is greater than the length of the `char` array, or if the `start` argument is negative or not less than the length of the `char` array.
   */
  public static int codePointBefore(char[] a, int index, int start);

  /**
   * Returns the leading surrogate (a high surrogate code unit) of the surrogate pair representing the specified supplementary character (Unicode code point) in the UTF-16 encoding.
   * @param codePoint a supplementary character (Unicode code point)
   * @return the leading surrogate code unit used to represent the character in the UTF-16 encoding
   */
  public static char highSurrogate(int codePoint);

  /**
   * Returns the trailing surrogate (a low surrogate code unit) of the surrogate pair representing the specified supplementary character (Unicode code point) in the UTF-16 encoding.
   * @param codePoint a supplementary character (Unicode code point)
   * @return the trailing surrogate code unit used to represent the character in the UTF-16 encoding
   */
  public static char lowSurrogate(int codePoint);

  /**
   * Converts the specified character (Unicode code point) to its UTF-16 representation.
   * @param codePoint the character (Unicode code point) to be converted.
   * @param dst an array of `char` in which the `codePoint`'s UTF-16 value is stored.
   * @param dstIndex the start index into the `dst` array where the converted value is stored.
   * @return 1 if the code point is a BMP code point, 2 if the code point is a supplementary code point.
   * @throws IllegalArgumentException if the specified `codePoint` is not a valid Unicode code point.
   * @throws NullPointerException if the specified `dst` is null.
   */
  public static int toChars(int codePoint, char[] dst, int dstIndex);

  /**
   * Converts the specified character (Unicode code point) to its UTF-16 representation stored in a `char` array.
   * @param codePoint a Unicode code point
   * @return a `char` array having `codePoint`'s UTF-16 representation.
   * @throws IllegalArgumentException if the specified `codePoint` is not a valid Unicode code point.
   */
  public static char[] toChars(int codePoint);

  /**
   * Returns the number of Unicode code points in the text range of the specified char sequence.
   * @param seq the char sequence
   * @param beginIndex the index to the first `char` of the text range.
   * @param endIndex the index after the last `char` of the text range.
   * @return the number of Unicode code points in the specified text range
   * @throws NullPointerException if `seq` is null.
   * @throws IndexOutOfBoundsException if the `beginIndex` is negative, or `endIndex` is larger than the length of the given sequence, or `beginIndex` is larger than `endIndex`.
   */
  public static int codePointCount(CharSequence seq, int beginIndex, int endIndex);

  /**
   * Returns the number of Unicode code points in a subarray of the `char` array argument.
   * @param a the `char` array
   * @param offset the index of the first `char` in the given `char` array
   * @param count the length of the subarray in `char`s
   * @return the number of Unicode code points in the specified subarray
   * @throws NullPointerException if `a` is null.
   * @throws IndexOutOfBoundsException if `offset` or `count` is negative, or if `offset + count` is larger than the length of the given array.
   */
  public static int codePointCount(char[] a, int offset, int count);

  /**
   * Returns the index within the given char sequence that is offset from the given `index` by `codePointOffset` code points.
   * @param seq the char sequence
   * @param index the index to be offset
   * @param codePointOffset the offset in code points
   * @return the index within the char sequence
   * @throws NullPointerException if `seq` is null.
   */
  public static int offsetByCodePoints(CharSequence seq, int index, int codePointOffset);

  /**
   * Returns the index within the given `char` subarray that is offset from the given `index` by `codePointOffset` code points.
   * @param a the `char` array
   * @param start the index of the first `char` of the subarray
   * @param count the length of the subarray in `char`s
   * @param index the index to be offset
   * @param codePointOffset the offset in code points
   * @return the index within the subarray
   * @throws NullPointerException if `a` is null.
   */
  public static int offsetByCodePoints(char[] a, int start, int count, int index, int codePointOffset);

  /**
   * Determines if the specified character is a lowercase character.
   * @param ch the character to be tested.
   * @return `true` if the character is lowercase; `false` otherwise.
   */
  public static boolean isLowerCase(char ch);

  /**
   * Determines if the specified character (Unicode code point) is a lowercase character.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character is lowercase; `false` otherwise.
   */
  public static boolean isLowerCase(int codePoint);

  /**
   * Determines if the specified character is an uppercase character.
   * @param ch the character to be tested.
   * @return `true` if the character is uppercase; `false` otherwise.
   */
  public static boolean isUpperCase(char ch);

  /**
   * Determines if the specified character (Unicode code point) is an uppercase character.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character is uppercase; `false` otherwise.
   */
  public static boolean isUpperCase(int codePoint);

  /**
   * Determines if the specified character is a titlecase character.
   * @param ch the character to be tested.
   * @return `true` if the character is titlecase; `false` otherwise.
   */
  public static boolean isTitleCase(char ch);

  /**
   * Determines if the specified character (Unicode code point) is a titlecase character.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character is titlecase; `false` otherwise.
   */
  public static boolean isTitleCase(int codePoint);

  /**
   * Determines if the specified character is a digit.
   * @param ch the character to be tested.
   * @return `true` if the character is a digit; `false` otherwise.
   */
  public static boolean isDigit(char ch);

  /**
   * Determines if the specified character (Unicode code point) is a digit.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character is a digit; `false` otherwise.
   */
  public static boolean isDigit(int codePoint);

  /**
   * Determines if a character is defined in Unicode.
   * @param ch the character to be tested
   * @return `true` if the character has a defined meaning in Unicode; `false` otherwise.
   */
  public static boolean isDefined(char ch);

  /**
   * Determines if a character (Unicode code point) is defined in Unicode.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character has a defined meaning in Unicode; `false` otherwise.
   */
  public static boolean isDefined(int codePoint);

  /**
   * Determines if the specified character is a letter.
   * @param ch the character to be tested.
   * @return `true` if the character is a letter; `false` otherwise.
   */
  public static boolean isLetter(char ch);

  /**
   * Determines if the specified character (Unicode code point) is a letter.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character is a letter; `false` otherwise.
   */
  public static boolean isLetter(int codePoint);

  /**
   * Determines if the specified character is a letter or digit.
   * @param ch the character to be tested.
   * @return `true` if the character is a letter or digit; `false` otherwise.
   */
  public static boolean isLetterOrDigit(char ch);

  /**
   * Determines if the specified character (Unicode code point) is a letter or digit.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character is a letter or digit; `false` otherwise.
   */
  public static boolean isLetterOrDigit(int codePoint);

  /**
   * Determines if the specified character is permissible as the first character in a Java identifier.
   * @param ch the character to be tested.
   * @return `true` if the character may start a Java identifier; `false` otherwise.
   */
  public static boolean isJavaLetter(char ch);

  /**
   * Determines if the specified character may be part of a Java identifier as other than the first character.
   * @param ch the character to be tested.
   * @return `true` if the character may be part of a Java identifier; `false` otherwise.
   */
  public static boolean isJavaLetterOrDigit(char ch);

  /**
   * Determines if the specified character (Unicode code point) is alphabetic.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character is a Unicode alphabet character, `false` otherwise.
   */
  public static boolean isAlphabetic(int codePoint);

  /**
   * Determines if the specified character (Unicode code point) is a CJKV (Chinese, Japanese, Korean and Vietnamese) ideograph, as defined by the Unicode Standard.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character is a Unicode ideograph character, `false` otherwise.
   */
  public static boolean isIdeographic(int codePoint);

  /**
   * Determines if the specified character is permissible as the first character in a Java identifier.
   * @param ch the character to be tested.
   * @return `true` if the character may start a Java identifier; `false` otherwise.
   */
  public static boolean isJavaIdentifierStart(char ch);

  /**
   * Determines if the character (Unicode code point) is permissible as the first character in a Java identifier.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character may start a Java identifier; `false` otherwise.
   */
  public static boolean isJavaIdentifierStart(int codePoint);

  /**
   * Determines if the specified character may be part of a Java identifier as other than the first character.
   * @param ch the character to be tested.
   * @return `true` if the character may be part of a Java identifier; `false` otherwise.
   */
  public static boolean isJavaIdentifierPart(char ch);

  /**
   * Determines if the character (Unicode code point) may be part of a Java identifier as other than the first character.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character may be part of a Java identifier; `false` otherwise.
   */
  public static boolean isJavaIdentifierPart(int codePoint);

  /**
   * Determines if the specified character is permissible as the first character in a Unicode identifier.
   * @param ch the character to be tested.
   * @return `true` if the character may start a Unicode identifier; `false` otherwise.
   */
  public static boolean isUnicodeIdentifierStart(char ch);

  /**
   * Determines if the specified character (Unicode code point) is permissible as the first character in a Unicode identifier.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character may start a Unicode identifier; `false` otherwise.
   */
  public static boolean isUnicodeIdentifierStart(int codePoint);

  /**
   * Determines if the specified character may be part of a Unicode identifier as other than the first character.
   * @param ch the character to be tested.
   * @return `true` if the character may be part of a Unicode identifier; `false` otherwise.
   */
  public static boolean isUnicodeIdentifierPart(char ch);

  /**
   * Determines if the specified character (Unicode code point) may be part of a Unicode identifier as other than the first character.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character may be part of a Unicode identifier; `false` otherwise.
   */
  public static boolean isUnicodeIdentifierPart(int codePoint);

  /**
   * Determines if the specified character should be regarded as an ignorable character in a Java identifier or a Unicode identifier.
   * @param ch the character to be tested.
   * @return `true` if the character is an ignorable control character that may be part of a Java or Unicode identifier; `false` otherwise.
   */
  public static boolean isIdentifierIgnorable(char ch);

  /**
   * Determines if the specified character (Unicode code point) should be regarded as an ignorable character in a Java identifier or a Unicode identifier.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character is an ignorable control character that may be part of a Java or Unicode identifier; `false` otherwise.
   */
  public static boolean isIdentifierIgnorable(int codePoint);

  /**
   * Determines if the specified character (Unicode code point) is an Emoji.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character is an Emoji; `false` otherwise.
   */
  public static boolean isEmoji(int codePoint);

  /**
   * Determines if the specified character (Unicode code point) has the Emoji Presentation property by default.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character has the Emoji Presentation property; `false` otherwise.
   */
  public static boolean isEmojiPresentation(int codePoint);

  /**
   * Determines if the specified character (Unicode code point) is an Emoji Modifier.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character is an Emoji Modifier; `false` otherwise.
   */
  public static boolean isEmojiModifier(int codePoint);

  /**
   * Determines if the specified character (Unicode code point) is an Emoji Modifier Base.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character is an Emoji Modifier Base; `false` otherwise.
   */
  public static boolean isEmojiModifierBase(int codePoint);

  /**
   * Determines if the specified character (Unicode code point) is an Emoji Component.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character is an Emoji Component; `false` otherwise.
   */
  public static boolean isEmojiComponent(int codePoint);

  /**
   * Determines if the specified character (Unicode code point) is an Extended Pictographic.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character is an Extended Pictographic; `false` otherwise.
   */
  public static boolean isExtendedPictographic(int codePoint);

  /**
   * Converts the character argument to lowercase using case mapping information from the UnicodeData file.
   * @param ch the character to be converted.
   * @return the lowercase equivalent of the character, if any; otherwise, the character itself.
   */
  public static char toLowerCase(char ch);

  /**
   * Converts the character (Unicode code point) argument to lowercase using case mapping information from the UnicodeData file.
   * @param codePoint the character (Unicode code point) to be converted.
   * @return the lowercase equivalent of the character (Unicode code point), if any; otherwise, the character itself.
   */
  public static int toLowerCase(int codePoint);

  /**
   * Converts the character argument to uppercase using case mapping information from the UnicodeData file.
   * @param ch the character to be converted.
   * @return the uppercase equivalent of the character, if any; otherwise, the character itself.
   */
  public static char toUpperCase(char ch);

  /**
   * Converts the character (Unicode code point) argument to uppercase using case mapping information from the UnicodeData file.
   * @param codePoint the character (Unicode code point) to be converted.
   * @return the uppercase equivalent of the character, if any; otherwise, the character itself.
   */
  public static int toUpperCase(int codePoint);

  /**
   * Converts the character argument to titlecase using case mapping information from the UnicodeData file.
   * @param ch the character to be converted.
   * @return the titlecase equivalent of the character, if any; otherwise, the character itself.
   */
  public static char toTitleCase(char ch);

  /**
   * Converts the character (Unicode code point) argument to titlecase using case mapping information from the UnicodeData file.
   * @param codePoint the character (Unicode code point) to be converted.
   * @return the titlecase equivalent of the character, if any; otherwise, the character itself.
   */
  public static int toTitleCase(int codePoint);

  /**
   * Returns the numeric value of the character `ch` in the specified radix.
   * @param ch the character to be converted.
   * @param radix the radix.
   * @return the numeric value represented by the character in the specified radix.
   */
  public static int digit(char ch, int radix);

  /**
   * Returns the numeric value of the specified character (Unicode code point) in the specified radix.
   * @param codePoint the character (Unicode code point) to be converted.
   * @param radix the radix.
   * @return the numeric value represented by the character in the specified radix.
   */
  public static int digit(int codePoint, int radix);

  /**
   * Returns the `int` value that the specified Unicode character represents.
   * @param ch the character to be converted.
   * @return the numeric value of the character, as a nonnegative `int` value; -2 if the character has a numeric value but the value can not be represented as a nonnegative `int` value; -1 if the character has no numeric value.
   */
  public static int getNumericValue(char ch);

  /**
   * Returns the `int` value that the specified character (Unicode code point) represents.
   * @param codePoint the character (Unicode code point) to be converted.
   * @return the numeric value of the character, as a nonnegative `int` value; -2 if the character has a numeric value but the value can not be represented as a nonnegative `int` value; -1 if the character has no numeric value.
   */
  public static int getNumericValue(int codePoint);

  /**
   * Determines if the specified character is ISO-LATIN-1 white space.
   * @param ch the character to be tested.
   * @return `true` if the character is ISO-LATIN-1 white space; `false` otherwise.
   */
  public static boolean isSpace(char ch);

  /**
   * Determines if the specified character is a Unicode space character.
   * @param ch the character to be tested.
   * @return `true` if the character is a space character; `false` otherwise.
   */
  public static boolean isSpaceChar(char ch);

  /**
   * Determines if the specified character (Unicode code point) is a Unicode space character.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character is a space character; `false` otherwise.
   */
  public static boolean isSpaceChar(int codePoint);

  /**
   * Determines if the specified character is white space according to Java.
   * @param ch the character to be tested.
   * @return `true` if the character is a Java whitespace character; `false` otherwise.
   */
  public static boolean isWhitespace(char ch);

  /**
   * Determines if the specified character (Unicode code point) is white space according to Java.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character is a Java whitespace character; `false` otherwise.
   */
  public static boolean isWhitespace(int codePoint);

  /**
   * Determines if the specified character is an ISO control character.
   * @param ch the character to be tested.
   * @return `true` if the character is an ISO control character; `false` otherwise.
   */
  public static boolean isISOControl(char ch);

  /**
   * Determines if the referenced character (Unicode code point) is an ISO control character.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character is an ISO control character; `false` otherwise.
   */
  public static boolean isISOControl(int codePoint);

  /**
   * Returns a value indicating a character's general category.
   * @param ch the character to be tested.
   * @return a value of type `int` representing the character's general category.
   */
  public static int getType(char ch);

  /**
   * Returns a value indicating a character's general category.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return a value of type `int` representing the character's general category.
   */
  public static int getType(int codePoint);

  /**
   * Determines the character representation for a specific digit in the specified radix.
   * @param digit the number to convert to a character.
   * @param radix the radix.
   * @return the `char` representation of the specified digit in the specified radix.
   */
  public static char forDigit(int digit, int radix);

  /**
   * Returns the Unicode directionality property for the given character.
   * @param ch `char` for which the directionality property is requested.
   * @return the directionality property of the `char` value.
   */
  public static byte getDirectionality(char ch);

  /**
   * Returns the Unicode directionality property for the given character (Unicode code point).
   * @param codePoint the character (Unicode code point) for which the directionality property is requested.
   * @return the directionality property of the character.
   */
  public static byte getDirectionality(int codePoint);

  /**
   * Determines whether the character is mirrored according to the Unicode specification.
   * @param ch `char` for which the mirrored property is requested
   * @return `true` if the char is mirrored, `false` if the `char` is not mirrored or is not defined.
   */
  public static boolean isMirrored(char ch);

  /**
   * Determines whether the specified character (Unicode code point) is mirrored according to the Unicode specification.
   * @param codePoint the character (Unicode code point) to be tested.
   * @return `true` if the character is mirrored, `false` if the character is not mirrored or is not defined.
   */
  public static boolean isMirrored(int codePoint);

  /**
   * Compares two `Character` objects numerically.
   * @param anotherCharacter the `Character` to be compared.
   */
  public int compareTo(Character anotherCharacter);

  /**
   * Compares two `char` values numerically.
   * @param x the first `char` to compare
   * @param y the second `char` to compare
   * @return the value `0` if `x == y`; a value less than `0` if `x < y`; and a value greater than `0` if `x > y`
   */
  public static int compare(char x, char y);

  /**
   * The number of bits used to represent a `char` value in unsigned binary form, constant `16`.
   */
  public static final int SIZE;

  /**
   * The number of bytes used to represent a `char` value in unsigned binary form.
   */
  public static final int BYTES;

  /**
   * Returns the value obtained by reversing the order of the bytes in the specified `char` value.
   * @param ch The `char` of which to reverse the byte order.
   * @return the value obtained by reversing (or, equivalently, swapping) the bytes in the specified `char` value.
   */
  public static char reverseBytes(char ch);

  /**
   * Returns the name of the specified character `codePoint`, or null if the code point is `unassigned`.
   * @param codePoint the character (Unicode code point)
   * @return the name of the specified character, or null if the code point is unassigned.
   * @throws IllegalArgumentException if the specified `codePoint` is not a valid Unicode code point.
   */
  public static String getName(int codePoint);

  /**
   * Returns the code point value of the Unicode character specified by the given character name.
   * @param name the character name
   * @return the code point value of the character specified by its name.
   * @throws IllegalArgumentException if the specified `name` is not a valid character name.
   * @throws NullPointerException if `name` is `null`
   */
  public static int codePointOf(String name);
}
