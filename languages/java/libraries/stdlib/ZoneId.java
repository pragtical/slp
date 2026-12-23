import java.time.ZoneId;

/**
 * A time-zone ID, such as `Europe/Paris`.
 */
public class ZoneId extends Serializable {

  /**
   * A map of zone overrides to enable the short time-zone names to be used.
   */
  public static final Map<String, String> SHORT_IDS;

  /**
   * Gets the system default time-zone.
   * @return the zone ID, not null
   * @throws DateTimeException if the converted zone ID has an invalid format
   * @throws ZoneRulesException if the converted zone region ID cannot be found
   */
  public static ZoneId systemDefault();

  /**
   * Gets the set of available zone IDs.
   * @return a modifiable copy of the set of zone IDs, not null
   */
  public static Set<String> getAvailableZoneIds();

  /**
   * Obtains an instance of `ZoneId` using its ID using a map of aliases to supplement the standard zone IDs.
   * @param zoneId the time-zone ID, not null
   * @param aliasMap a map of alias zone IDs (typically abbreviations) to real zone IDs, not null
   * @return the zone ID, not null
   * @throws DateTimeException if the zone ID has an invalid format
   * @throws ZoneRulesException if the zone ID is a region ID that cannot be found
   */
  public static ZoneId of(String zoneId, Map<String, String> aliasMap);

  /**
   * Obtains an instance of `ZoneId` from an ID ensuring that the ID is valid and available for use.
   * @param zoneId the time-zone ID, not null
   * @return the zone ID, not null
   * @throws DateTimeException if the zone ID has an invalid format
   * @throws ZoneRulesException if the zone ID is a region ID that cannot be found
   */
  public static ZoneId of(String zoneId);

  /**
   * Obtains an instance of `ZoneId` wrapping an offset.
   * @param prefix the time-zone ID, not null
   * @param offset the offset, not null
   * @return the zone ID, not null
   * @throws IllegalArgumentException if the prefix is not one of "GMT", "UTC", or "UT", or ""
   */
  public static ZoneId ofOffset(String prefix, ZoneOffset offset);

  /**
   * Obtains an instance of `ZoneId` from a temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the zone ID, not null
   * @throws DateTimeException if unable to convert to a `ZoneId`
   */
  public static ZoneId from(TemporalAccessor temporal);

  /**
   * Gets the unique time-zone ID.
   * @return the time-zone unique ID, not null
   */
  public String getId();

  /**
   * Gets the textual representation of the zone, such as 'British Time' or '+02:00'.
   * @param style the length of the text required, not null
   * @param locale the locale to use, not null
   * @return the text value of the zone, not null
   */
  public String getDisplayName(TextStyle style, Locale locale);

  /**
   * Gets the time-zone rules for this ID allowing calculations to be performed.
   * @return the rules, not null
   * @throws ZoneRulesException if no rules are available for this ID
   */
  public ZoneRules getRules();

  /**
   * Normalizes the time-zone ID, returning a `ZoneOffset` where possible.
   * @return the time-zone unique ID, not null
   */
  public ZoneId normalized();

  /**
   * Checks if this time-zone ID is equal to another time-zone ID.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other time-zone ID
   */
  public boolean equals(Object obj);

  /**
   * A hash code for this time-zone ID.
   * @return a suitable hash code
   */
  public int hashCode();

  /**
   * Outputs this zone as a `String`, using the ID.
   * @return a string representation of this time-zone ID, not null
   */
  public String toString();
}
