/**
 * Text value. Use the library’s comparison and slicing operations when working with
 * substrings.
 */
class String {

  /**
   * Read the length of the sequence.
   */
  def length(): Int

  /**
   * Test whether the specified value occurs in the receiver.
   */
  def contains(s: CharSequence): Boolean

  /**
   * Extract a range of text using the supplied indices.
   */
  def substring(beginIndex: Int, endIndex: Int): String

  /**
   * Remove leading and trailing whitespace.
   */
  def trim(): String
  /**
   * Convert the supplied value to an integer. Check malformed input before using the result.
   */
  val toInt: Int

  /**
   * Convert letters to uppercase.
   */
  def toUpperCase(): String

  /**
   * Convert letters to lowercase.
   */
  def toLowerCase(): String
}
