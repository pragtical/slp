/**
 * Text value. Use the library’s comparison and slicing operations when working with
 * substrings.
 */
class String {
  /**
   * Return the number of elements. The final valid zero-based index of a nonempty sequence
   * is one less than its length.
   */
  int size();

  /**
   * Split on any character in the delimiter set. Consecutive delimiters are skipped, so empty fields are omitted.
   */
  List<String> tokenize(String delimiters);

  /**
   * Return a copy with the first character capitalized, leaving the rest of the text unchanged.
   */
  String capitalize();

  /**
   * Reverse the order of the elements.
   */
  String reverse();
  /**
   * Convert the supplied value to an integer. Check malformed input before using the result.
   */
  Integer toInteger();

  /**
   * Test whether the text can be parsed as a decimal number before attempting conversion.
   */
  boolean isNumber();

  /**
   * Remove common leading indentation from a multiline string while preserving relative indentation.
   */
  String stripIndent();
}
