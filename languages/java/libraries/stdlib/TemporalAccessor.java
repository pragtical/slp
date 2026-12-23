import java.time.temporal.TemporalAccessor;

/**
 * Framework-level interface defining read-only access to a temporal object, such as a date, time, offset or some combination of these.
 */
public interface TemporalAccessor {

  /**
   * Checks if the specified field is supported.
   * @param field the field to check, null returns false
   * @return true if this date-time can be queried for the field, false if not
   */
  public boolean isSupported(TemporalField field);

  /**
   * Gets the range of valid values for the specified field.
   * @param field the field to query the range for, not null
   * @return the range of valid values for the field, not null
   * @throws DateTimeException if the range for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported
   */
  public ValueRange range(TemporalField field);

  /**
   * Gets the value of the specified field as an `int`.
   * @param field the field to get, not null
   * @return the value for the field, within the valid range of values
   * @throws DateTimeException if a value for the field cannot be obtained or the value is outside the range of valid values for the field
   * @throws UnsupportedTemporalTypeException if the field is not supported or the range of values exceeds an `int`
   * @throws ArithmeticException if numeric overflow occurs
   */
  public int get(TemporalField field);

  /**
   * Gets the value of the specified field as a `long`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long getLong(TemporalField field);

  /**
   * Queries this date-time.
   * @param query the query to invoke, not null
   * @return the query result, null may be returned (defined by the query)
   * @throws DateTimeException if unable to query
   * @throws ArithmeticException if numeric overflow occurs
   */
  public R query(TemporalQuery<R> query);
}
