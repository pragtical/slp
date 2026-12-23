package kotlin.text

/** Warning since 1.5
 * @see kotlin.text.capitalize */
fun String.capitalize(): String

/** Warning since 1.5
 * @see kotlin.text.capitalize */
fun String.capitalize(locale: Locale): String

/** Returns the character (Unicode code point) at the specified index.
 * @see kotlin.text.codePointAt */
fun String.codePointAt(index: Int): Int

/** Returns the character (Unicode code point) before the specified index.
 * @see kotlin.text.codePointBefore */
fun String.codePointBefore(index: Int): Int

/** Returns the number of Unicode code points in the specified text range of this String.
 * @see kotlin.text.codePointCount */
fun String.codePointCount(beginIndex: Int, endIndex: Int): Int

/** Compares two strings lexicographically, optionally ignoring case differences.
 * @see kotlin.text.compareTo */
fun String.compareTo(other: String, ignoreCase: Boolean = false): Int

/** Warning since 1.6
 * @see kotlin.text.concat */
fun String.concat(str: String): String

/** Returns true if this string is equal to the contents of the specified CharSequence, false otherwise.
 * @see kotlin.text.contentEquals */
fun String.contentEquals(charSequence: CharSequence): Boolean

/** Returns true if this string is equal to the contents of the specified StringBuffer, false otherwise.
 * @see kotlin.text.contentEquals */
fun String.contentEquals(stringBuilder: StringBuffer): Boolean

/** Warning since 1.5
 * @see kotlin.text.decapitalize */
fun String.decapitalize(): String

/** Warning since 1.5
 * @see kotlin.text.decapitalize */
fun String.decapitalize(locale: Locale): String

/** Returns a string with the first n characters removed.
 * @see kotlin.text.drop */
fun String.drop(n: Int): String

/** Returns a string with the last n characters removed.
 * @see kotlin.text.dropLast */
fun String.dropLast(n: Int): String

/** Returns a string containing all characters except last characters that satisfy the given predicate.
 * @see kotlin.text.dropLastWhile */
fun String.dropLastWhile(predicate: (Char) -> Boolean): String

/** Returns a string containing all characters except first characters that satisfy the given predicate.
 * @see kotlin.text.dropWhile */
fun String.dropWhile(predicate: (Char) -> Boolean): String

/** Encodes this string to an array of bytes in UTF-8 encoding.
 * @see kotlin.text.encodeToByteArray */
fun String.encodeToByteArray(): ByteArray

/** Encodes this string or its substring to an array of bytes in UTF-8 encoding.
 * @see kotlin.text.encodeToByteArray */
fun String.encodeToByteArray(startIndex: Int = 0, endIndex: Int = this.length, throwOnInvalidSequence: Boolean = false): ByteArray

/** Returns true if this string ends with the specified suffix.
 * @see kotlin.text.endsWith */
fun String.endsWith(suffix: String, ignoreCase: Boolean = false): Boolean

/** Returns true if this string is equal to other, optionally ignoring character case.
 * @see kotlin.text.equals */
fun String?.equals(other: String?, ignoreCase: Boolean = false): Boolean

/** Returns a string containing only those characters from the original string that match the given predicate.
 * @see kotlin.text.filter */
fun String.filter(predicate: (Char) -> Boolean): String

/** Returns a string containing only those characters from the original string that match the given predicate.
 * @see kotlin.text.filterIndexed */
fun String.filterIndexed(predicate: (index: Int, Char) -> Boolean): String

/** Returns a string containing only those characters from the original string that do not match the given predicate.
 * @see kotlin.text.filterNot */
fun String.filterNot(predicate: (Char) -> Boolean): String

/** Uses this string as a format string and returns a string obtained by substituting format specifiers in the format string with the provided arguments, using the default locale.
 * @see kotlin.text.format */
fun String.format(vararg args: Any?): String

/** Uses this string as a format string and returns a string obtained by substituting format specifiers in the format string with the provided arguments, using the specified locale. If locale is null then no localization is applied.
 * @see kotlin.text.format */
fun String.format(locale: Locale?, vararg args: Any?): String

/** Parses a Byte value from this string using the specified format.
 * @see kotlin.text.hexToByte */
fun String.hexToByte(format: HexFormat = HexFormat.Default): Byte

/** Parses a byte array from this string using the specified format.
 * @see kotlin.text.hexToByteArray */
fun String.hexToByteArray(format: HexFormat = HexFormat.Default): ByteArray

/** Parses an Int value from this string using the specified format.
 * @see kotlin.text.hexToInt */
fun String.hexToInt(format: HexFormat = HexFormat.Default): Int

/** Parses a Long value from this string using the specified format.
 * @see kotlin.text.hexToLong */
fun String.hexToLong(format: HexFormat = HexFormat.Default): Long

/** Parses a Short value from this string using the specified format.
 * @see kotlin.text.hexToShort */
fun String.hexToShort(format: HexFormat = HexFormat.Default): Short

/** Parses an UByte value from this string using the specified format.
 * @see kotlin.text.hexToUByte */
fun String.hexToUByte(format: HexFormat = HexFormat.Default): UByte

/** Parses a byte array from this string using the specified format.
 * @see kotlin.text.hexToUByteArray */
fun String.hexToUByteArray(format: HexFormat = HexFormat.Default): UByteArray

/** Parses an UInt value from this string using the specified format.
 * @see kotlin.text.hexToUInt */
fun String.hexToUInt(format: HexFormat = HexFormat.Default): UInt

/** Parses an ULong value from this string using the specified format.
 * @see kotlin.text.hexToULong */
fun String.hexToULong(format: HexFormat = HexFormat.Default): ULong

/** Parses an UShort value from this string using the specified format.
 * @see kotlin.text.hexToUShort */
fun String.hexToUShort(format: HexFormat = HexFormat.Default): UShort

/** Returns a canonical representation for this string object.
 * @see kotlin.text.intern */
fun String.intern(): String

/** Returns a copy of this string converted to lower case using Unicode mapping rules of the invariant locale.
 * @see kotlin.text.lowercase */
fun String.lowercase(): String

/** Returns a copy of this string converted to lower case using the rules of the specified locale.
 * @see kotlin.text.lowercase */
fun String.lowercase(locale: Locale): String

/** Warning since 1.6
 * @see kotlin.text.match */
fun String.match(regex: String): Array<String>?

/** Warning since 1.6
 * @see kotlin.text.matches */
fun String.matches(regex: String): Boolean

/** Returns the index within this string that is offset from the given index by codePointOffset code points.
 * @see kotlin.text.offsetByCodePoints */
fun String.offsetByCodePoints(index: Int, codePointOffset: Int): Int

/** Returns the string if it is not null, or the empty string otherwise.
 * @see kotlin.text.orEmpty */
fun String?.orEmpty(): String

/** Pads the string to the specified length at the end with the specified character or space.
 * @see kotlin.text.padEnd */
fun String.padEnd(length: Int, padChar: Char = ' '): String

/** Pads the string to the specified length at the beginning with the specified character or space.
 * @see kotlin.text.padStart */
fun String.padStart(length: Int, padChar: Char = ' '): String

/** Splits the original string into a pair of strings, where first string contains characters for which predicate yielded true, while second string contains characters for which predicate yielded false.
 * @see kotlin.text.partition */
fun String.partition(predicate: (Char) -> Boolean): Pair<String, String>

/** Prepends indent to every line of the original string.
 * @see kotlin.text.prependIndent */
fun String.prependIndent(indent: String = " "): String

/** Returns true if the specified range in this string is equal to the specified range in another string.
 * @see kotlin.text.regionMatches */
fun String.regionMatches(thisOffset: Int, other: String, otherOffset: Int, length: Int, ignoreCase: Boolean = false): Boolean

/** If this string starts with the given prefix, returns a copy of this string with the prefix removed. Otherwise, returns this string.
 * @see kotlin.text.removePrefix */
fun String.removePrefix(prefix: CharSequence): String

/** Returns a String obtained by removing the specified substring from this string.
 * @see kotlin.text.removeRange */
fun String.removeRange(startIndex: Int, endIndex: Int): String

/** Returns a String obtained by removing the specified substring from this char sequence.
 * @see kotlin.text.removeRange */
fun String.removeRange(range: IntRange): String

/** If this string ends with the given suffix, returns a copy of this string with the suffix removed. Otherwise, returns this string.
 * @see kotlin.text.removeSuffix */
fun String.removeSuffix(suffix: CharSequence): String

/** Removes from a string both the given prefix and suffix if and only if it starts with the prefix and ends with the suffix. Otherwise, returns this string unchanged.
 * @see kotlin.text.removeSurrounding */
fun String.removeSurrounding(prefix: CharSequence, suffix: CharSequence): String

/** Removes the given delimiter string from both the start and the end of this string if and only if it starts with and ends with the delimiter. Otherwise, returns this string unchanged.
 * @see kotlin.text.removeSurrounding */
fun String.removeSurrounding(delimiter: CharSequence): String

/** Returns a new string with all occurrences of oldChar replaced with newChar.
 * @see kotlin.text.replace */
fun String.replace(oldChar: Char, newChar: Char, ignoreCase: Boolean = false): String

/** Returns a new string obtained by replacing all occurrences of the oldValue substring in this string with the specified newValue string.
 * @see kotlin.text.replace */
fun String.replace(oldValue: String, newValue: String, ignoreCase: Boolean = false): String

/** Use `String.replaceAfter(delimiter: Char, replacement: String, missingDelimiterValue: String = this)` to obtain `String`.
 * @see kotlin.text.replaceAfter */
fun String.replaceAfter(delimiter: Char, replacement: String, missingDelimiterValue: String = this): String

/** Replace part of string after the first occurrence of given delimiter with the replacement string. If the string does not contain the delimiter, returns missingDelimiterValue which defaults to the original string.
 * @see kotlin.text.replaceAfter */
fun String.replaceAfter(delimiter: String, replacement: String, missingDelimiterValue: String = this): String

/** Use `String.replaceAfterLast(delimiter: String, replacement: String, missingDelimiterValue: String = this)` to obtain `String`.
 * @see kotlin.text.replaceAfterLast */
fun String.replaceAfterLast(delimiter: String, replacement: String, missingDelimiterValue: String = this): String

/** Replace part of string after the last occurrence of given delimiter with the replacement string. If the string does not contain the delimiter, returns missingDelimiterValue which defaults to the original string.
 * @see kotlin.text.replaceAfterLast */
fun String.replaceAfterLast(delimiter: Char, replacement: String, missingDelimiterValue: String = this): String

/** Use `String.replaceBefore(delimiter: Char, replacement: String, missingDelimiterValue: String = this)` to obtain `String`.
 * @see kotlin.text.replaceBefore */
fun String.replaceBefore(delimiter: Char, replacement: String, missingDelimiterValue: String = this): String

/** Replace part of string before the first occurrence of given delimiter with the replacement string. If the string does not contain the delimiter, returns missingDelimiterValue which defaults to the original string.
 * @see kotlin.text.replaceBefore */
fun String.replaceBefore(delimiter: String, replacement: String, missingDelimiterValue: String = this): String

/** Use `String.replaceBeforeLast(delimiter: Char, replacement: String, missingDelimiterValue: String = this)` to obtain `String`.
 * @see kotlin.text.replaceBeforeLast */
fun String.replaceBeforeLast(delimiter: Char, replacement: String, missingDelimiterValue: String = this): String

/** Replace part of string before the last occurrence of given delimiter with the replacement string. If the string does not contain the delimiter, returns missingDelimiterValue which defaults to the original string.
 * @see kotlin.text.replaceBeforeLast */
fun String.replaceBeforeLast(delimiter: String, replacement: String, missingDelimiterValue: String = this): String

/** Returns a new string with the first occurrence of oldChar replaced with newChar.
 * @see kotlin.text.replaceFirst */
fun String.replaceFirst(oldChar: Char, newChar: Char, ignoreCase: Boolean = false): String

/** Returns a new string obtained by replacing the first occurrence of the oldValue substring in this string with the specified newValue string.
 * @see kotlin.text.replaceFirst */
fun String.replaceFirst(oldValue: String, newValue: String, ignoreCase: Boolean = false): String

/** Use `String.replaceFirstChar(transform: (Char) -> Char)` to obtain `String`.
 * @see kotlin.text.replaceFirstChar */
fun String.replaceFirstChar(transform: (Char) -> Char): String

/** Returns a copy of this string having its first character replaced with the result of the specified transform, or the original string if it's empty.
 * @see kotlin.text.replaceFirstChar */
fun String.replaceFirstChar(transform: (Char) -> CharSequence): String

/** Detects a common minimal indent like it does trimIndent and replaces it with the specified newIndent.
 * @see kotlin.text.replaceIndent */
fun String.replaceIndent(newIndent: String = ""): String

/** Detects indent by marginPrefix as it does trimMargin and replace it with newIndent.
 * @see kotlin.text.replaceIndentByMargin */
fun String.replaceIndentByMargin(newIndent: String = "", marginPrefix: String = "|"): String

/** Replaces the part of the string at the given range with the replacement char sequence.
 * @see kotlin.text.replaceRange */
fun String.replaceRange(startIndex: Int, endIndex: Int, replacement: CharSequence): String

/** Replace the part of string at the given range with the replacement string.
 * @see kotlin.text.replaceRange */
fun String.replaceRange(range: IntRange, replacement: CharSequence): String

/** Returns a string with characters in reversed order.
 * @see kotlin.text.reversed */
fun String.reversed(): String

/** Returns a string containing characters of the original string at the specified range of indices.
 * @see kotlin.text.slice */
fun String.slice(indices: IntRange): String

/** Returns a string containing characters of the original string at specified indices.
 * @see kotlin.text.slice */
fun String.slice(indices: Iterable<Int>): String

/** Returns true if this string starts with the specified prefix.
 * @see kotlin.text.startsWith */
fun String.startsWith(prefix: String, ignoreCase: Boolean = false): Boolean

/** Returns true if a substring of this string starting at the specified offset startIndex starts with the specified prefix.
 * @see kotlin.text.startsWith */
fun String.startsWith(prefix: String, startIndex: Int, ignoreCase: Boolean = false): Boolean

/** Warning since 1.0
 * @see kotlin.text.subSequence */
fun String.subSequence(start: Int, end: Int): CharSequence

/** Returns a substring specified by the given range of indices.
 * @see kotlin.text.substring */
fun String.substring(range: IntRange): String

/** Returns a substring of this string that starts at the specified startIndex and continues to the end of the string.
 * @see kotlin.text.substring */
fun String.substring(startIndex: Int): String

/** Returns the substring of this string starting at the startIndex and ending right before the endIndex.
 * @see kotlin.text.substring */
fun String.substring(startIndex: Int, endIndex: Int): String

/** Use `String.substringAfter(delimiter: Char, missingDelimiterValue: String = this)` to obtain `String`.
 * @see kotlin.text.substringAfter */
fun String.substringAfter(delimiter: Char, missingDelimiterValue: String = this): String

/** Returns a substring after the first occurrence of delimiter. If the string does not contain the delimiter, returns missingDelimiterValue which defaults to the original string.
 * @see kotlin.text.substringAfter */
fun String.substringAfter(delimiter: String, missingDelimiterValue: String = this): String

/** Use `String.substringAfterLast(delimiter: Char, missingDelimiterValue: String = this)` to obtain `String`.
 * @see kotlin.text.substringAfterLast */
fun String.substringAfterLast(delimiter: Char, missingDelimiterValue: String = this): String

/** Returns a substring after the last occurrence of delimiter. If the string does not contain the delimiter, returns missingDelimiterValue which defaults to the original string.
 * @see kotlin.text.substringAfterLast */
fun String.substringAfterLast(delimiter: String, missingDelimiterValue: String = this): String

/** Use `String.substringBefore(delimiter: Char, missingDelimiterValue: String = this)` to obtain `String`.
 * @see kotlin.text.substringBefore */
fun String.substringBefore(delimiter: Char, missingDelimiterValue: String = this): String

/** Returns a substring before the first occurrence of delimiter. If the string does not contain the delimiter, returns missingDelimiterValue which defaults to the original string.
 * @see kotlin.text.substringBefore */
fun String.substringBefore(delimiter: String, missingDelimiterValue: String = this): String

/** Use `String.substringBeforeLast(delimiter: Char, missingDelimiterValue: String = this)` to obtain `String`.
 * @see kotlin.text.substringBeforeLast */
fun String.substringBeforeLast(delimiter: Char, missingDelimiterValue: String = this): String

/** Returns a substring before the last occurrence of delimiter. If the string does not contain the delimiter, returns missingDelimiterValue which defaults to the original string.
 * @see kotlin.text.substringBeforeLast */
fun String.substringBeforeLast(delimiter: String, missingDelimiterValue: String = this): String

/** Returns a string containing the first n characters from this string, or the entire string if this string is shorter.
 * @see kotlin.text.take */
fun String.take(n: Int): String

/** Returns a string containing the last n characters from this string, or the entire string if this string is shorter.
 * @see kotlin.text.takeLast */
fun String.takeLast(n: Int): String

/** Returns a string containing last characters that satisfy the given predicate.
 * @see kotlin.text.takeLastWhile */
fun String.takeLastWhile(predicate: (Char) -> Boolean): String

/** Returns a string containing the first characters that satisfy the given predicate.
 * @see kotlin.text.takeWhile */
fun String.takeWhile(predicate: (Char) -> Boolean): String

/** Parses the string as a java.math.BigDecimal number and returns the result.
 * @see kotlin.text.toBigDecimal */
fun String.toBigDecimal(): BigDecimal

/** Parses the string as a java.math.BigDecimal number and returns the result.
 * @see kotlin.text.toBigDecimal */
fun String.toBigDecimal(mathContext: MathContext): BigDecimal

/** Parses the string as a java.math.BigDecimal number and returns the result or null if the string is not a valid representation of a number.
 * @see kotlin.text.toBigDecimalOrNull */
fun String.toBigDecimalOrNull(): BigDecimal?

/** Parses the string as a java.math.BigDecimal number and returns the result or null if the string is not a valid representation of a number.
 * @see kotlin.text.toBigDecimalOrNull */
fun String.toBigDecimalOrNull(mathContext: MathContext): BigDecimal?

/** Parses the string as a java.math.BigInteger number and returns the result.
 * @see kotlin.text.toBigInteger */
fun String.toBigInteger(): BigInteger

/** Parses the string as a java.math.BigInteger number and returns the result.
 * @see kotlin.text.toBigInteger */
fun String.toBigInteger(radix: Int): BigInteger

/** Parses the string as a java.math.BigInteger number and returns the result or null if the string is not a valid representation of a number.
 * @see kotlin.text.toBigIntegerOrNull */
fun String.toBigIntegerOrNull(): BigInteger?

/** Parses the string as a java.math.BigInteger number and returns the result or null if the string is not a valid representation of a number.
 * @see kotlin.text.toBigIntegerOrNull */
fun String.toBigIntegerOrNull(radix: Int): BigInteger?

/** Returns true if this string is not null and its content is equal to the word "true", ignoring case, and false otherwise.
 * @see kotlin.text.toBoolean */
fun String?.toBoolean(): Boolean

/** Returns true if the content of this string is equal to the word "true", false if it is equal to "false", and throws an exception otherwise.
 * @see kotlin.text.toBooleanStrict */
fun String.toBooleanStrict(): Boolean

/** Returns true if the content of this string is equal to the word "true", false if it is equal to "false", and null otherwise.
 * @see kotlin.text.toBooleanStrictOrNull */
fun String.toBooleanStrictOrNull(): Boolean?

/** Parses the string to a Byte number.
 * @see kotlin.text.toByte */
fun String.toByte(): Byte

/** Parses the string as a signed Byte number and returns the result.
 * @see kotlin.text.toByte */
fun String.toByte(radix: Int): Byte

/** Encodes the contents of this string using the specified character set and returns the resulting byte array.
 * @see kotlin.text.toByteArray */
fun String.toByteArray(charset: Charset = Charsets.UTF_8): ByteArray

/** Parses the string to a Byte number or returns null if the string is not a valid representation of a Byte.
 * @see kotlin.text.toByteOrNull */
fun String.toByteOrNull(): Byte?

/** Parses the string as a signed Byte number and returns the result or null if the string is not a valid representation of a number.
 * @see kotlin.text.toByteOrNull */
fun String.toByteOrNull(radix: Int): Byte?

/** Returns a CharArray containing characters of this string.
 * @see kotlin.text.toCharArray */
fun String.toCharArray(): CharArray

/** Returns a CharArray containing characters of this string or its substring.
 * @see kotlin.text.toCharArray */
fun String.toCharArray(startIndex: Int = 0, endIndex: Int = this.length): CharArray

/** Copies characters from this string into the destination character array and returns that array.
 * @see kotlin.text.toCharArray */
fun String.toCharArray(destination: CharArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = length): CharArray

/** Parses the string as a Double number and returns the result.
 * @see kotlin.text.toDouble */
fun String.toDouble(): Double

/** Parses the string as a Double number and returns the result or null if the string is not a valid representation of a number.
 * @see kotlin.text.toDoubleOrNull */
fun String.toDoubleOrNull(): Double?

/** Parses the string as a Float number and returns the result.
 * @see kotlin.text.toFloat */
fun String.toFloat(): Float

/** Parses the string as a Float number and returns the result or null if the string is not a valid representation of a number.
 * @see kotlin.text.toFloatOrNull */
fun String.toFloatOrNull(): Float?

/** Parses the string to an Int number.
 * @see kotlin.text.toInt */
fun String.toInt(): Int

/** Parses the string as an Int number and returns the result.
 * @see kotlin.text.toInt */
fun String.toInt(radix: Int): Int

/** Parses the string to an Int number or returns null if the string is not a valid representation of an Int.
 * @see kotlin.text.toIntOrNull */
fun String.toIntOrNull(): Int?

/** Parses the string as an Int number and returns the result or null if the string is not a valid representation of a number.
 * @see kotlin.text.toIntOrNull */
fun String.toIntOrNull(radix: Int): Int?

/** Parses the string to a Long number.
 * @see kotlin.text.toLong */
fun String.toLong(): Long

/** Parses the string as a Long number and returns the result.
 * @see kotlin.text.toLong */
fun String.toLong(radix: Int): Long

/** Parses the string to a Long number or returns null if the string is not a valid representation of a Long.
 * @see kotlin.text.toLongOrNull */
fun String.toLongOrNull(): Long?

/** Parses the string as a Long number and returns the result or null if the string is not a valid representation of a number.
 * @see kotlin.text.toLongOrNull */
fun String.toLongOrNull(radix: Int): Long?

/** Warning since 1.5
 * @see kotlin.text.toLowerCase */
fun String.toLowerCase(): String

/** Warning since 1.5
 * @see kotlin.text.toLowerCase */
fun String.toLowerCase(locale: Locale): String

/** Converts the string into a regular expression Pattern optionally with the specified flags from Pattern or'd together so that strings can be split or matched on.
 * @see kotlin.text.toPattern */
fun String.toPattern(flags: Int = 0): Pattern

/** Converts the string into a regular expression Regex with the default options.
 * @see kotlin.text.toRegex */
fun String.toRegex(): Regex

/** Converts the string into a regular expression Regex with the specified single option.
 * @see kotlin.text.toRegex */
fun String.toRegex(option: RegexOption): Regex

/** Converts the string into a regular expression Regex with the specified set of options.
 * @see kotlin.text.toRegex */
fun String.toRegex(options: Set<RegexOption>): Regex

/** Parses the string to a Short number.
 * @see kotlin.text.toShort */
fun String.toShort(): Short

/** Parses the string as a Short number and returns the result.
 * @see kotlin.text.toShort */
fun String.toShort(radix: Int): Short

/** Parses the string to a Short number or returns null if the string is not a valid representation of a Short.
 * @see kotlin.text.toShortOrNull */
fun String.toShortOrNull(): Short?

/** Parses the string as a Short number and returns the result or null if the string is not a valid representation of a number.
 * @see kotlin.text.toShortOrNull */
fun String.toShortOrNull(radix: Int): Short?

/** Parses the string as a signed UByte number and returns the result.
 * @see kotlin.text.toUByte */
fun String.toUByte(): UByte

/** Parses the string as a signed UByte number and returns the result.
 * @see kotlin.text.toUByte */
fun String.toUByte(radix: Int): UByte

/** Parses the string as an UByte number and returns the result or null if the string is not a valid representation of a number.
 * @see kotlin.text.toUByteOrNull */
fun String.toUByteOrNull(): UByte?

/** Parses the string as an UByte number and returns the result or null if the string is not a valid representation of a number.
 * @see kotlin.text.toUByteOrNull */
fun String.toUByteOrNull(radix: Int): UByte?

/** Parses the string as an UInt number and returns the result.
 * @see kotlin.text.toUInt */
fun String.toUInt(): UInt

/** Parses the string as an UInt number and returns the result.
 * @see kotlin.text.toUInt */
fun String.toUInt(radix: Int): UInt

/** Parses the string as an UInt number and returns the result or null if the string is not a valid representation of a number.
 * @see kotlin.text.toUIntOrNull */
fun String.toUIntOrNull(): UInt?

/** Parses the string as an UInt number and returns the result or null if the string is not a valid representation of a number.
 * @see kotlin.text.toUIntOrNull */
fun String.toUIntOrNull(radix: Int): UInt?

/** Parses the string as a ULong number and returns the result.
 * @see kotlin.text.toULong */
fun String.toULong(): ULong

/** Parses the string as a ULong number and returns the result.
 * @see kotlin.text.toULong */
fun String.toULong(radix: Int): ULong

/** Parses the string as an ULong number and returns the result or null if the string is not a valid representation of a number.
 * @see kotlin.text.toULongOrNull */
fun String.toULongOrNull(): ULong?

/** Parses the string as an ULong number and returns the result or null if the string is not a valid representation of a number.
 * @see kotlin.text.toULongOrNull */
fun String.toULongOrNull(radix: Int): ULong?

/** Warning since 1.5
 * @see kotlin.text.toUpperCase */
fun String.toUpperCase(): String

/** Warning since 1.5
 * @see kotlin.text.toUpperCase */
fun String.toUpperCase(locale: Locale): String

/** Parses the string as a UShort number and returns the result.
 * @see kotlin.text.toUShort */
fun String.toUShort(): UShort

/** Parses the string as a UShort number and returns the result.
 * @see kotlin.text.toUShort */
fun String.toUShort(radix: Int): UShort

/** Parses the string as an UShort number and returns the result or null if the string is not a valid representation of a number.
 * @see kotlin.text.toUShortOrNull */
fun String.toUShortOrNull(): UShort?

/** Parses the string as an UShort number and returns the result or null if the string is not a valid representation of a number.
 * @see kotlin.text.toUShortOrNull */
fun String.toUShortOrNull(radix: Int): UShort?

/** Returns a string having leading and trailing characters matching the predicate removed.
 * @see kotlin.text.trim */
fun String.trim(predicate: (Char) -> Boolean): String

/** Returns a string having leading and trailing characters from the chars array removed.
 * @see kotlin.text.trim */
fun String.trim(vararg chars: Char): String

/** Returns a string having leading and trailing whitespace removed.
 * @see kotlin.text.trim */
fun String.trim(): String

/** Returns a string having trailing characters matching the predicate removed.
 * @see kotlin.text.trimEnd */
fun String.trimEnd(predicate: (Char) -> Boolean): String

/** Returns a string having trailing characters from the chars array removed.
 * @see kotlin.text.trimEnd */
fun String.trimEnd(vararg chars: Char): String

/** Returns a string having trailing whitespace removed.
 * @see kotlin.text.trimEnd */
fun String.trimEnd(): String

/** Detects a common minimal indent of all the input lines, removes it from every line and also removes the first and the last lines if they are blank (notice difference blank vs empty).
 * @see kotlin.text.trimIndent */
fun String.trimIndent(): String

/** Trims leading whitespace characters followed by marginPrefix from every line of a source string and removes the first and the last lines if they are blank (note the difference in isBlank vs. isEmpty).
 * @see kotlin.text.trimMargin */
fun String.trimMargin(marginPrefix: String = "|"): String

/** Returns a string having leading characters matching the predicate removed.
 * @see kotlin.text.trimStart */
fun String.trimStart(predicate: (Char) -> Boolean): String

/** Returns a string having leading characters from the chars array removed.
 * @see kotlin.text.trimStart */
fun String.trimStart(vararg chars: Char): String

/** Returns a string having leading whitespace removed.
 * @see kotlin.text.trimStart */
fun String.trimStart(): String

/** Returns a copy of this string converted to upper case using Unicode mapping rules of the invariant locale.
 * @see kotlin.text.uppercase */
fun String.uppercase(): String

/** Returns a copy of this string converted to upper case using the rules of the specified locale.
 * @see kotlin.text.uppercase */
fun String.uppercase(locale: Locale): String
