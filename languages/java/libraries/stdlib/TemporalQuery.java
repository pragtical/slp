import java.time.temporal.TemporalQuery;

/**
 * Strategy for querying a temporal object.
 */
public interface TemporalQuery {

  /**
   * Queries the specified temporal object.
   * @param temporal the temporal object to query, not null
   * @return the queried value, may return null to indicate not found
   * @throws DateTimeException if unable to query
   * @throws ArithmeticException if numeric overflow occurs
   */
  public R queryFrom(TemporalAccessor temporal);
}
