import java.time.temporal.ValueRange;

/**
 * The range of valid values for a date-time field.
 */
public class ValueRange extends Serializable {

  /**
   * Obtains a fixed value range.
   * @param min the minimum value
   * @param max the maximum value
   * @return the ValueRange for min, max, not null
   * @throws IllegalArgumentException if the minimum is greater than the maximum
   */
  public static ValueRange of(long min, long max);

  /**
   * Obtains a variable value range.
   * @param min the minimum value
   * @param maxSmallest the smallest maximum value
   * @param maxLargest the largest maximum value
   * @return the ValueRange for min, smallest max, largest max, not null
   * @throws IllegalArgumentException if the minimum is greater than the smallest maximum, or the smallest maximum is greater than the largest maximum
   */
  public static ValueRange of(long min, long maxSmallest, long maxLargest);

  /**
   * Obtains a fully variable value range.
   * @param minSmallest the smallest minimum value
   * @param minLargest the largest minimum value
   * @param maxSmallest the smallest maximum value
   * @param maxLargest the largest maximum value
   * @return the ValueRange for smallest min, largest min, smallest max, largest max, not null
   */
  public static ValueRange of(long minSmallest, long minLargest, long maxSmallest, long maxLargest);

  /**
   * Is the value range fixed and fully known.
   * @return true if the set of values is fixed
   */
  public boolean isFixed();

  /**
   * Gets the minimum value that the field can take.
   * @return the minimum value for this field
   */
  public long getMinimum();

  /**
   * Gets the largest possible minimum value that the field can take.
   * @return the largest possible minimum value for this field
   */
  public long getLargestMinimum();

  /**
   * Gets the smallest possible maximum value that the field can take.
   * @return the smallest possible maximum value for this field
   */
  public long getSmallestMaximum();

  /**
   * Gets the maximum value that the field can take.
   * @return the maximum value for this field
   */
  public long getMaximum();

  /**
   * Checks if all values in the range fit in an `int`.
   * @return true if a valid value always fits in an `int`
   */
  public boolean isIntValue();

  /**
   * Checks if the value is within the valid range.
   * @param value the value to check
   * @return true if the value is valid
   */
  public boolean isValidValue(long value);

  /**
   * Checks if the value is within the valid range and that all values in the range fit in an `int`.
   * @param value the value to check
   * @return true if the value is valid and fits in an `int`
   */
  public boolean isValidIntValue(long value);

  /**
   * Checks that the specified value is valid.
   * @param value the value to check
   * @param field the field being checked, may be null
   * @return the value that was passed in
   */
  public long checkValidValue(long value, TemporalField field);

  /**
   * Checks that the specified value is valid and fits in an `int`.
   * @param value the value to check
   * @param field the field being checked, may be null
   * @return the value that was passed in
   */
  public int checkValidIntValue(long value, TemporalField field);

  /**
   * Checks if this range is equal to another range.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other range
   */
  public boolean equals(Object obj);

  /**
   * A hash code for this range.
   * @return a suitable hash code
   */
  public int hashCode();

  /**
   * Outputs this range as a `String`.
   * @return a string representation of this range, not null
   */
  public String toString();
}
