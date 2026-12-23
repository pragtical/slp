import java.time.temporal.TemporalField;

/**
 * A field of date-time, such as month-of-year or minute-of-hour.
 */
public interface TemporalField {

  /**
   * Gets the display name for the field in the requested locale.
   * @param locale the locale to use, not null
   * @return the display name for the locale or a suitable default, not null
   */
  public String getDisplayName(Locale locale);

  /**
   * Gets the unit that the field is measured in.
   * @return the unit defining the base unit of the field, not null
   */
  public TemporalUnit getBaseUnit();

  /**
   * Gets the range that the field is bound by.
   * @return the unit defining the range of the field, not null
   */
  public TemporalUnit getRangeUnit();

  /**
   * Gets the range of valid values for the field.
   * @return the range of valid values for the field, not null
   */
  public ValueRange range();

  /**
   * Checks if this field represents a component of a date.
   * @return true if this field is a component of a date
   */
  public boolean isDateBased();

  /**
   * Checks if this field represents a component of a time.
   * @return true if this field is a component of a time
   */
  public boolean isTimeBased();

  /**
   * Checks if this field is supported by the temporal object.
   * @param temporal the temporal object to query, not null
   * @return true if the date-time can be queried for this field, false if not
   */
  public boolean isSupportedBy(TemporalAccessor temporal);

  /**
   * Get the range of valid values for this field using the temporal object to refine the result.
   * @param temporal the temporal object used to refine the result, not null
   * @return the range of valid values for this field, not null
   * @throws DateTimeException if the range for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported by the temporal
   */
  public ValueRange rangeRefinedBy(TemporalAccessor temporal);

  /**
   * Gets the value of this field from the specified temporal object.
   * @param temporal the temporal object to query, not null
   * @return the value of this field, not null
   * @throws DateTimeException if a value for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported by the temporal
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long getFrom(TemporalAccessor temporal);

  /**
   * Returns a copy of the specified temporal object with the value of this field set.
   * @param temporal the temporal object to adjust, not null
   * @param newValue the new value of the field
   * @return the adjusted temporal object, not null
   * @throws DateTimeException if the field cannot be set
   * @throws UnsupportedTemporalTypeException if the field is not supported by the temporal
   * @throws ArithmeticException if numeric overflow occurs
   */
  public R adjustInto(R temporal, long newValue);

  /**
   * Resolves this field to provide a simpler alternative or a date.
   * @param fieldValues the map of fields to values, which can be updated, not null
   * @param partialTemporal the partially complete temporal to query for zone and chronology; querying for other things is undefined and not recommended, not null
   * @param resolverStyle the requested type of resolve, not null
   * @return the resolved temporal object; null if resolving only changed the map, or no resolve occurred
   * @throws ArithmeticException if numeric overflow occurs
   * @throws DateTimeException if resolving results in an error. This must not be thrown by querying a field on the temporal without first checking if it is supported
   */
  public TemporalAccessor resolve(Map<TemporalField, Long> fieldValues, TemporalAccessor partialTemporal, ResolverStyle resolverStyle);

  /**
   * Gets a descriptive name for the field.
   * @return the name of the field, not null
   */
  public String toString();
}
