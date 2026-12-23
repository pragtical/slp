/**
 * Text value. Use the library’s comparison and slicing operations when working with
 * substrings.
 */
class String {
  /**
   * Return the number of elements. The final valid zero-based index of a nonempty sequence
   * is one less than its length.
   */
  val length: Int

  /**
   * Check whether the text is empty or contains only whitespace.
   */
  fun isBlank(): Boolean

  /**
   * Check whether the collection contains no elements.
   */
  fun isEmpty(): Boolean
  /**
   * Convert letters to lowercase. Non-letter characters are preserved.
   */
  fun lowercase(): String
  /**
   * Convert letters to uppercase. Non-letter characters are preserved.
   */
  fun uppercase(): String

  /**
   * Check whether the text begins with the given prefix.
   */
  fun startsWith(prefix: String, ignoreCase: Boolean = false): Boolean

  /**
   * Test whether the specified value occurs in the receiver.
   */
  fun contains(other: CharSequence, ignoreCase: Boolean = false): Boolean

  /**
   * Remove leading and trailing whitespace.
   */
  fun trim(): String

  /**
   * Separate text into parts at matching delimiters.
   */
  fun split(vararg delimiters: String, ignoreCase: Boolean = false, limit: Int = 0): List<String>

  /**
   * Extract a range of text using the supplied indices.
   */
  fun substring(startIndex: Int, endIndex: Int): String

  /**
   * Return null when the input is outside the Int range or malformed.
   */
  fun toIntOrNull(): Int?
  /**
   * Replace matching occurrences in the text. Save the result to keep the changed string.
   */
  fun replace(oldValue: String, newValue: String, ignoreCase: Boolean = false): String
}
