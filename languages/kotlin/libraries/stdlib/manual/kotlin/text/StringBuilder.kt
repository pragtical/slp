package kotlin.text

/** Use `StringBuilder.append(vararg value: String?)` to obtain `StringBuilder`.
 * @see kotlin.text.append */
fun StringBuilder.append(vararg value: String?): StringBuilder

/** Appends all arguments to the given StringBuilder.
 * @see kotlin.text.append */
fun StringBuilder.append(vararg value: Any?): StringBuilder

/** Appends the string representation of the specified byte value to this string builder and returns this instance.
 * @see kotlin.text.append */
fun StringBuilder.append(value: Byte): StringBuilder

/** Appends the string representation of the specified short value to this string builder and returns this instance.
 * @see kotlin.text.append */
fun StringBuilder.append(value: Short): StringBuilder

/** Warning since 1.3
 * @see kotlin.text.append */
fun StringBuilder.append(obj: Any?): StringBuilder

/** Use appendRange instead.
 * @see kotlin.text.append */
fun StringBuilder.append(str: CharArray, offset: Int, len: Int): StringBuilder

/** Appends a line feed character (\n) to this StringBuilder.
 * @see kotlin.text.appendLine */
fun StringBuilder.appendLine(): StringBuilder

/** Use `StringBuilder.appendLine(value: CharSequence?)` to obtain `StringBuilder`.
 * @see kotlin.text.appendLine */
fun StringBuilder.appendLine(value: CharSequence?): StringBuilder

/** Use `StringBuilder.appendLine(value: String?)` to obtain `StringBuilder`.
 * @see kotlin.text.appendLine */
fun StringBuilder.appendLine(value: String?): StringBuilder

/** Use `StringBuilder.appendLine(value: Any?)` to obtain `StringBuilder`.
 * @see kotlin.text.appendLine */
fun StringBuilder.appendLine(value: Any?): StringBuilder

/** Use `StringBuilder.appendLine(value: CharArray)` to obtain `StringBuilder`.
 * @see kotlin.text.appendLine */
fun StringBuilder.appendLine(value: CharArray): StringBuilder

/** Use `StringBuilder.appendLine(value: Char)` to obtain `StringBuilder`.
 * @see kotlin.text.appendLine */
fun StringBuilder.appendLine(value: Char): StringBuilder

/** Appends value to this StringBuilder, followed by a line feed character (\n).
 * @see kotlin.text.appendLine */
fun StringBuilder.appendLine(value: Boolean): StringBuilder

/** Use `StringBuilder.appendLine(value: Byte)` to obtain `StringBuilder`.
 * @see kotlin.text.appendLine */
fun StringBuilder.appendLine(value: Byte): StringBuilder

/** Use `StringBuilder.appendLine(value: Short)` to obtain `StringBuilder`.
 * @see kotlin.text.appendLine */
fun StringBuilder.appendLine(value: Short): StringBuilder

/** Use `StringBuilder.appendLine(value: Int)` to obtain `StringBuilder`.
 * @see kotlin.text.appendLine */
fun StringBuilder.appendLine(value: Int): StringBuilder

/** Use `StringBuilder.appendLine(value: Long)` to obtain `StringBuilder`.
 * @see kotlin.text.appendLine */
fun StringBuilder.appendLine(value: Long): StringBuilder

/** Use `StringBuilder.appendLine(value: Float)` to obtain `StringBuilder`.
 * @see kotlin.text.appendLine */
fun StringBuilder.appendLine(value: Float): StringBuilder

/** Appends value to this StringBuilder, followed by a line feed character (\n).
 * @see kotlin.text.appendLine */
fun StringBuilder.appendLine(value: Double): StringBuilder

/** Use `StringBuilder.appendLine(value: StringBuffer?)` to obtain `StringBuilder`.
 * @see kotlin.text.appendLine */
fun StringBuilder.appendLine(value: StringBuffer?): StringBuilder

/** Use `StringBuilder.appendLine(value: StringBuilder?)` to obtain `StringBuilder`.
 * @see kotlin.text.appendLine */
fun StringBuilder.appendLine(value: StringBuilder?): StringBuilder

/** Warning since 1.4
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(): StringBuilder

/** Use `StringBuilder.appendln(value: StringBuffer?)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(value: StringBuffer?): StringBuilder

/** Use `StringBuilder.appendln(value: CharSequence?)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(value: CharSequence?): StringBuilder

/** Use `StringBuilder.appendln(value: String?)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(value: String?): StringBuilder

/** Use `StringBuilder.appendln(value: Any?)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(value: Any?): StringBuilder

/** Use `StringBuilder.appendln(value: StringBuilder?)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(value: StringBuilder?): StringBuilder

/** Use `StringBuilder.appendln(value: CharArray)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(value: CharArray): StringBuilder

/** Use `StringBuilder.appendln(value: Char)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(value: Char): StringBuilder

/** Use `StringBuilder.appendln(value: Boolean)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(value: Boolean): StringBuilder

/** Use `StringBuilder.appendln(value: Int)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(value: Int): StringBuilder

/** Use `StringBuilder.appendln(value: Short)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(value: Short): StringBuilder

/** Use `StringBuilder.appendln(value: Byte)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(value: Byte): StringBuilder

/** Use `StringBuilder.appendln(value: Long)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(value: Long): StringBuilder

/** Use `StringBuilder.appendln(value: Float)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(value: Float): StringBuilder

/** Warning since 1.4
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(value: Double): StringBuilder

/** Use `StringBuilder.appendln(it: String)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(it: String): StringBuilder

/** Use `StringBuilder.appendln(it: Boolean)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(it: Boolean): StringBuilder

/** Use `StringBuilder.appendln(it: Byte)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(it: Byte): StringBuilder

/** Use `StringBuilder.appendln(it: Short)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(it: Short): StringBuilder

/** Use `StringBuilder.appendln(it: Int)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(it: Int): StringBuilder

/** Use `StringBuilder.appendln(it: Long)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(it: Long): StringBuilder

/** Use `StringBuilder.appendln(it: Float)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(it: Float): StringBuilder

/** Use `StringBuilder.appendln(it: Double)` to obtain `StringBuilder`.
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(it: Double): StringBuilder

/** Warning since 1.4
 * @see kotlin.text.appendln */
fun StringBuilder.appendln(it: Any?): StringBuilder

/** Appends characters in a subarray of the specified character array value to this string builder and returns this instance.
 * @see kotlin.text.appendRange */
fun StringBuilder.appendRange(value: CharArray, startIndex: Int, endIndex: Int): StringBuilder

/** Appends a subsequence of the specified character sequence value to this string builder and returns this instance.
 * @see kotlin.text.appendRange */
fun StringBuilder.appendRange(value: CharSequence, startIndex: Int, endIndex: Int): StringBuilder

/** Clears the content of this string builder making it empty and returns this instance.
 * @see kotlin.text.clear */
fun StringBuilder.clear(): StringBuilder

/** Removes the character at the specified index from this string builder and returns this instance.
 * @see kotlin.text.deleteAt */
fun StringBuilder.deleteAt(index: Int): StringBuilder

/** Warning since 1.4
 * @see kotlin.text.deleteCharAt */
fun StringBuilder.deleteCharAt(index: Int): StringBuilder

/** Removes characters in the specified range from this string builder and returns this instance.
 * @see kotlin.text.deleteRange */
fun StringBuilder.deleteRange(startIndex: Int, endIndex: Int): StringBuilder

/** Inserts the string representation of the specified byte value into this string builder at the specified index and returns this instance.
 * @see kotlin.text.insert */
fun StringBuilder.insert(index: Int, value: Byte): StringBuilder

/** Inserts the string representation of the specified short value into this string builder at the specified index and returns this instance.
 * @see kotlin.text.insert */
fun StringBuilder.insert(index: Int, value: Short): StringBuilder

/** Warning since 1.4
 * @see kotlin.text.insert */
fun StringBuilder.insert(index: Int, csq: CharSequence?, start: Int, end: Int): StringBuilder

/** Inserts characters in a subarray of the specified character array value into this string builder at the specified index and returns this instance.
 * @see kotlin.text.insertRange */
fun StringBuilder.insertRange(index: Int, value: CharArray, startIndex: Int, endIndex: Int): StringBuilder

/** Inserts characters in a subsequence of the specified character sequence value into this string builder at the specified index and returns this instance.
 * @see kotlin.text.insertRange */
fun StringBuilder.insertRange(index: Int, value: CharSequence, startIndex: Int, endIndex: Int): StringBuilder

/** Sets the character at the specified index to the specified value.
 * @see kotlin.text.set */
fun StringBuilder.set(index: Int, value: Char): Unit

/** Warning since 1.3
 * @see kotlin.text.setCharAt */
fun StringBuilder.setCharAt(index: Int, value: Char): Unit

/** Replaces characters in the specified range of this string builder with characters in the specified string value and returns this instance.
 * @see kotlin.text.setRange */
fun StringBuilder.setRange(startIndex: Int, endIndex: Int, value: String): StringBuilder

/** A mutable sequence of characters. */
class StringBuilder {
}

/** Appends the specified character value to this Appendable and returns this instance. */
fun StringBuilder.append(value: Char): StringBuilder

/** Appends the specified character sequence value to this Appendable and returns this instance. */
fun StringBuilder.append(value: CharSequence?): StringBuilder

/** Appends a subsequence of the specified character sequence value to this Appendable and returns this instance. */
fun StringBuilder.append(value: CharSequence?, startIndex: Int, endIndex: Int): StringBuilder

/** Appends the string representation of the specified object value to this string builder and returns this instance. */
fun StringBuilder.append(value: Any?): StringBuilder

/** Appends the string representation of the specified boolean value to this string builder and returns this instance. */
fun StringBuilder.append(value: Boolean): StringBuilder

/** Appends the string representation of the specified int value to this string builder and returns this instance. */
fun StringBuilder.append(value: Int): StringBuilder

/** Appends the string representation of the specified long value to this string builder and returns this instance. */
fun StringBuilder.append(value: Long): StringBuilder

/** Appends the string representation of the specified float value to this string builder and returns this instance. */
fun StringBuilder.append(value: Float): StringBuilder

/** Appends the string representation of the specified double value to this string builder and returns this instance. */
fun StringBuilder.append(value: Double): StringBuilder

/** Appends characters in the specified character array value to this string builder and returns this instance. */
fun StringBuilder.append(value: CharArray): StringBuilder

/** Appends the specified string value to this string builder and returns this instance. */
fun StringBuilder.append(value: String?): StringBuilder

/** Returns the current capacity of this string builder. */
fun StringBuilder.capacity(): Int

/** Ensures that the capacity of this string builder is at least equal to the specified minimumCapacity. */
fun StringBuilder.ensureCapacity(minimumCapacity: Int): Unit

/** Returns the character at the specified index in this character sequence. */
fun StringBuilder.get(index: Int): Char

/** Returns the index within this string builder of the first occurrence of the specified string. */
fun StringBuilder.indexOf(string: String): Int

/** Returns the index within this string builder of the first occurrence of the specified string, starting at the specified startIndex. */
fun StringBuilder.indexOf(string: String, startIndex: Int): Int

/** Inserts the string representation of the specified boolean value into this string builder at the specified index and returns this instance. */
fun StringBuilder.insert(index: Int, value: Boolean): StringBuilder

/** Inserts the string representation of the specified int value into this string builder at the specified index and returns this instance. */
fun StringBuilder.insert(index: Int, value: Int): StringBuilder

/** Inserts the string representation of the specified long value into this string builder at the specified index and returns this instance. */
fun StringBuilder.insert(index: Int, value: Long): StringBuilder

/** Inserts the string representation of the specified float value into this string builder at the specified index and returns this instance. */
fun StringBuilder.insert(index: Int, value: Float): StringBuilder

/** Inserts the string representation of the specified double value into this string builder at the specified index and returns this instance. */
fun StringBuilder.insert(index: Int, value: Double): StringBuilder

/** Inserts the specified character value into this string builder at the specified index and returns this instance. */
fun StringBuilder.insert(index: Int, value: Char): StringBuilder

/** Inserts characters in the specified character array value into this string builder at the specified index and returns this instance. */
fun StringBuilder.insert(index: Int, value: CharArray): StringBuilder

/** Inserts characters in the specified character sequence value into this string builder at the specified index and returns this instance. */
fun StringBuilder.insert(index: Int, value: CharSequence?): StringBuilder

/** Inserts the string representation of the specified object value into this string builder at the specified index and returns this instance. */
fun StringBuilder.insert(index: Int, value: Any?): StringBuilder

/** Inserts the string value into this string builder at the specified index and returns this instance. */
fun StringBuilder.insert(index: Int, value: String?): StringBuilder

/** Returns the index within this string builder of the last occurrence of the specified string. The last occurrence of empty string "" is considered to be at the index equal to this.length. */
fun StringBuilder.lastIndexOf(string: String): Int

/** Returns the index within this string builder of the last occurrence of the specified string, starting from the specified startIndex toward the beginning. */
fun StringBuilder.lastIndexOf(string: String, startIndex: Int): Int

/** Returns the length of this character sequence. */
val StringBuilder.length: Int

/** Reverses the contents of this string builder and returns this instance. */
fun StringBuilder.reverse(): StringBuilder

/** Sets the length of this string builder to the specified newLength. */
fun StringBuilder.setLength(newLength: Int): Unit

/** Constructs an empty string builder. */
class StringBuilder() {
}

/** Constructs an empty string builder with the specified initial capacity. */
class StringBuilder(capacity: Int) {
}

/** Constructs a string builder that contains the same characters as the specified content char sequence. */
class StringBuilder(content: CharSequence) {
}

/** Constructs a string builder that contains the same characters as the specified content string. */
class StringBuilder(content: String) {
}

/** Returns a new character sequence that is a subsequence of this character sequence, starting at the specified startIndex and ending right before the specified endIndex. */
fun StringBuilder.subSequence(startIndex: Int, endIndex: Int): CharSequence

/** Returns a new String that contains characters in this string builder at startIndex (inclusive) and up to the length (exclusive). */
fun StringBuilder.substring(startIndex: Int): String

/** Returns a new String that contains characters in this string builder at startIndex (inclusive) and up to the endIndex (exclusive). */
fun StringBuilder.substring(startIndex: Int, endIndex: Int): String

/** Copies characters from this string builder into the destination character array. */
fun StringBuilder.toCharArray(destination: CharArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = this.length): Unit

/** Returns a string representation of the object. */
fun StringBuilder.toString(): String

/** Attempts to reduce storage used for this string builder. */
fun StringBuilder.trimToSize(): Unit
