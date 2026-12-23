import java.time.temporal.TemporalQueries;

/**
 * Common implementations of `TemporalQuery`.
 */
public class TemporalQueries {

  /**
   * A strict query for the `ZoneId`.
   * @return a query that can obtain the zone ID of a temporal, not null
   */
  public static TemporalQuery<ZoneId> zoneId();

  /**
   * A query for the `Chronology`.
   * @return a query that can obtain the chronology of a temporal, not null
   */
  public static TemporalQuery<Chronology> chronology();

  /**
   * A query for the smallest supported unit.
   * @return a query that can obtain the precision of a temporal, not null
   */
  public static TemporalQuery<TemporalUnit> precision();

  /**
   * A lenient query for the `ZoneId`, falling back to the `ZoneOffset`.
   * @return a query that can obtain the zone ID or offset of a temporal, not null
   */
  public static TemporalQuery<ZoneId> zone();

  /**
   * A query for `ZoneOffset` returning null if not found.
   * @return a query that can obtain the offset of a temporal, not null
   */
  public static TemporalQuery<ZoneOffset> offset();

  /**
   * A query for `LocalDate` returning null if not found.
   * @return a query that can obtain the date of a temporal, not null
   */
  public static TemporalQuery<LocalDate> localDate();

  /**
   * A query for `LocalTime` returning null if not found.
   * @return a query that can obtain the time of a temporal, not null
   */
  public static TemporalQuery<LocalTime> localTime();
}
