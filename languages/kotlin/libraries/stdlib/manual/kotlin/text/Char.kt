package kotlin.text

/** Returns the Unicode general category of this character.
 * @see kotlin.text.category */
val Char.category: CharCategory

/** Returns the numeric value of the decimal digit that this Char represents. Throws an exception if this Char is not a valid decimal digit.
 * @see kotlin.text.digitToInt */
fun Char.digitToInt(): Int

/** Returns the numeric value of the digit that this Char represents in the specified radix. Throws an exception if the radix is not in the range 2..36 or if this Char is not a valid digit in the specified radix.
 * @see kotlin.text.digitToInt */
fun Char.digitToInt(radix: Int): Int

/** Returns the numeric value of the decimal digit that this Char represents, or null if this Char is not a valid decimal digit.
 * @see kotlin.text.digitToIntOrNull */
fun Char.digitToIntOrNull(): Int?

/** Returns the numeric value of the digit that this Char represents in the specified radix, or null if this Char is not a valid digit in the specified radix. Throws an exception if the radix is not in the range 2..36.
 * @see kotlin.text.digitToIntOrNull */
fun Char.digitToIntOrNull(radix: Int): Int?

/** Returns the Unicode directionality property for the given character.
 * @see kotlin.text.directionality */
val Char.directionality: CharDirectionality

/** Returns true if this character is equal to the other character, optionally ignoring character case.
 * @see kotlin.text.equals */
fun Char.equals(other: Char, ignoreCase: Boolean = false): Boolean

/** Returns true if this character (Unicode code point) is defined in Unicode.
 * @see kotlin.text.isDefined */
fun Char.isDefined(): Boolean

/** Returns true if this character is a digit.
 * @see kotlin.text.isDigit */
fun Char.isDigit(): Boolean

/** Returns true if this character is a Unicode high-surrogate code unit (also known as leading-surrogate code unit).
 * @see kotlin.text.isHighSurrogate */
fun Char.isHighSurrogate(): Boolean

/** Returns true if this character (Unicode code point) should be regarded as an ignorable character in a Java identifier or a Unicode identifier.
 * @see kotlin.text.isIdentifierIgnorable */
fun Char.isIdentifierIgnorable(): Boolean

/** Returns true if this character is an ISO control character.
 * @see kotlin.text.isISOControl */
fun Char.isISOControl(): Boolean

/** Returns true if this character (Unicode code point) may be part of a Java identifier as other than the first character.
 * @see kotlin.text.isJavaIdentifierPart */
fun Char.isJavaIdentifierPart(): Boolean

/** Returns true if this character is permissible as the first character in a Java identifier.
 * @see kotlin.text.isJavaIdentifierStart */
fun Char.isJavaIdentifierStart(): Boolean

/** Returns true if this character is a letter.
 * @see kotlin.text.isLetter */
fun Char.isLetter(): Boolean

/** Returns true if this character is a letter or digit.
 * @see kotlin.text.isLetterOrDigit */
fun Char.isLetterOrDigit(): Boolean

/** Returns true if this character is lower case.
 * @see kotlin.text.isLowerCase */
fun Char.isLowerCase(): Boolean

/** Returns true if this character is a Unicode low-surrogate code unit (also known as trailing-surrogate code unit).
 * @see kotlin.text.isLowSurrogate */
fun Char.isLowSurrogate(): Boolean

/** Returns true if this character is a Unicode surrogate code unit.
 * @see kotlin.text.isSurrogate */
fun Char.isSurrogate(): Boolean

/** Returns true if this character is a title case letter.
 * @see kotlin.text.isTitleCase */
fun Char.isTitleCase(): Boolean

/** Returns true if this character is upper case.
 * @see kotlin.text.isUpperCase */
fun Char.isUpperCase(): Boolean

/** Determines whether a character is whitespace.
 * @see kotlin.text.isWhitespace */
fun Char.isWhitespace(): Boolean

/** Converts this character to lower case using Unicode mapping rules of the invariant locale.
 * @see kotlin.text.lowercase */
fun Char.lowercase(): String

/** Converts this character to lower case using Unicode mapping rules of the specified locale.
 * @see kotlin.text.lowercase */
fun Char.lowercase(locale: Locale): String

/** Converts this character to lower case using Unicode mapping rules of the invariant locale.
 * @see kotlin.text.lowercaseChar */
fun Char.lowercaseChar(): Char

/** Concatenates this Char and a String.
 * @see kotlin.text.plus */
fun Char.plus(other: String): String

/** Converts this character to title case using Unicode mapping rules of the invariant locale.
 * @see kotlin.text.titlecase */
fun Char.titlecase(): String

/** Converts this character to title case using Unicode mapping rules of the specified locale.
 * @see kotlin.text.titlecase */
fun Char.titlecase(locale: Locale): String

/** Converts this character to title case using Unicode mapping rules of the invariant locale.
 * @see kotlin.text.titlecaseChar */
fun Char.titlecaseChar(): Char

/** Warning since 1.5
 * @see kotlin.text.toLowerCase */
fun Char.toLowerCase(): Char

/** Warning since 1.5
 * @see kotlin.text.toTitleCase */
fun Char.toTitleCase(): Char

/** Warning since 1.5
 * @see kotlin.text.toUpperCase */
fun Char.toUpperCase(): Char

/** Converts this character to upper case using Unicode mapping rules of the invariant locale.
 * @see kotlin.text.uppercase */
fun Char.uppercase(): String

/** Converts this character to upper case using Unicode mapping rules of the specified locale.
 * @see kotlin.text.uppercase */
fun Char.uppercase(locale: Locale): String

/** Converts this character to upper case using Unicode mapping rules of the invariant locale.
 * @see kotlin.text.uppercaseChar */
fun Char.uppercaseChar(): Char
