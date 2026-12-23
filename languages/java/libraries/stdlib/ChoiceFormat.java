import java.text.ChoiceFormat;

/**
 * `ChoiceFormat` is a concrete subclass of `NumberFormat` that allows you to attach a format to a range of numbers.
 */
public class ChoiceFormat extends NumberFormat {

  /**
   * Apply the given pattern to this ChoiceFormat object.
   * @param newPattern a pattern string
   * @throws NullPointerException if `newPattern` is `null`
   * @throws IllegalArgumentException if `newPattern` violates the pattern syntax
   */
  public void applyPattern(String newPattern);

  /**
   * {@return a pattern `string` that represents the `limits` and `formats` of this ChoiceFormat object}
   */
  public String toPattern();

  /**
   * Constructs a ChoiceFormat with limits and corresponding formats based on the pattern.
   * @param newPattern the new pattern string
   * @throws NullPointerException if `newPattern` is `null`
   * @throws IllegalArgumentException if `newPattern` violates the pattern syntax
   */
  public ChoiceFormat(String newPattern);

  /**
   * Constructs with the limits and the corresponding formats.
   * @param limits limits in ascending order
   * @param formats corresponding format strings
   * @throws NullPointerException if `limits` or `formats` is `null`
   * @throws IllegalArgumentException if the length of `limits` and `formats` are not equal
   */
  public ChoiceFormat(double[] limits, String[] formats);

  /**
   * Set the choices to be used in formatting.
   * @param formats are the formats you want to use for each limit.
   * @throws NullPointerException if `limits` or `formats` is `null`
   * @throws IllegalArgumentException if the length of `limits` and `formats` are not equal
   */
  public void setChoices(double[] limits, String[] formats);

  /**
   * Returns the limits of this ChoiceFormat.
   */
  public double[] getLimits();

  /**
   * Returns the formats of this ChoiceFormat.
   */
  public Object[] getFormats();

  /**
   * Specialization of format.
   * @param number number to be formatted and substituted.
   * @param toAppendTo where text is appended.
   * @param status ignore no useful status is returned.
   * @throws ArrayIndexOutOfBoundsException if either the `limits` or `formats` of this ChoiceFormat are empty
   * @throws NullPointerException if `toAppendTo` is `null`
   */
  public StringBuffer format(long number, StringBuffer toAppendTo, FieldPosition status);

  /**
   * Returns pattern with formatted double.
   * @param number number to be formatted and substituted.
   * @param toAppendTo where text is appended.
   * @param status ignore no useful status is returned.
   * @throws ArrayIndexOutOfBoundsException if either the `limits` or `formats` of this ChoiceFormat are empty
   * @throws NullPointerException if `toAppendTo` is `null`
   */
  public StringBuffer format(double number, StringBuffer toAppendTo, FieldPosition status);

  /**
   * Parses the input text starting at the index given by the `ParsePosition` as a `Double`.
   * @param text the source text.
   * @return A Number which represents the `limit` corresponding to the `format` parsed, or `Double.NaN` if the parse fails.
   * @throws NullPointerException if `status` is `null` or if `text` is `null` and the list of choice strings is not empty.
   */
  public Number parse(String text, ParsePosition status);

  /**
   * {@return `true` if this format will parse numbers strictly; `false` otherwise}
   * @throws UnsupportedOperationException if the implementation of this method does not support this operation
   */
  public boolean isStrict();

  /**
   * Change the leniency value for parsing.
   * @param strict `true` if parsing should be done strictly; `false` otherwise
   * @throws UnsupportedOperationException if the implementation of this method does not support this operation
   */
  public void setStrict(boolean strict);

  /**
   * Finds the least double greater than `d`.
   * @param d the reference value
   * @return the least double value greater than `d`
   */
  public static double nextDouble(double d);

  /**
   * Finds the least double greater than `d` (if `positive` is `true`), or the greatest double less than `d` (if `positive` is `false`).
   * @param d the reference value
   * @param positive `true` if the least double is desired; `false` otherwise
   * @return the least or greater double value
   */
  public static double nextDouble(double d, boolean positive);

  /**
   * Finds the greatest double less than `d`.
   * @param d the reference value
   * @return the greatest double value less than `d`
   */
  public static double previousDouble(double d);

  /**
   * Overrides Cloneable
   */
  public Object clone();

  /**
   * Returns the hash code for this `ChoiceFormat`.
   */
  public int hashCode();

  /**
   * Returns a string identifying this `ChoiceFormat`, for debugging.
   */
  public String toString();

  /**
   * Compares the specified object with this `ChoiceFormat` for equality.
   * @param obj object to be compared for equality
   * @return `true` if the specified object is equal to this `ChoiceFormat`
   */
  public boolean equals(Object obj);
}
