import java.time.zone.ZoneRules;

/**
 * The rules defining how the zone offset varies for a single time-zone.
 */
public class ZoneRules extends Serializable {

  /**
   * Obtains an instance of a ZoneRules.
   * @param baseStandardOffset the standard offset to use before legal rules were set, not null
   * @param baseWallOffset the wall offset to use before legal rules were set, not null
   * @param standardOffsetTransitionList the list of changes to the standard offset, not null
   * @param transitionList the list of transitions, not null
   * @param lastRules the recurring last rules, size 16 or less, not null
   * @return the zone rules, not null
   */
  public static ZoneRules of(ZoneOffset baseStandardOffset, ZoneOffset baseWallOffset, List<ZoneOffsetTransition> standardOffsetTransitionList, List<ZoneOffsetTransition> transitionList, List<ZoneOffsetTransitionRule> lastRules);

  /**
   * Obtains an instance of ZoneRules that has fixed zone rules.
   * @param offset the offset this fixed zone rules is based on, not null
   * @return the zone rules, not null
   */
  public static ZoneRules of(ZoneOffset offset);

  /**
   * Checks of the zone rules are fixed, such that the offset never varies.
   * @return true if the time-zone is fixed and the offset never changes
   */
  public boolean isFixedOffset();

  /**
   * Gets the offset applicable at the specified instant in these rules.
   * @param instant the instant to find the offset for, not null, but null may be ignored if the rules have a single offset for all instants
   * @return the offset, not null
   */
  public ZoneOffset getOffset(Instant instant);

  /**
   * Gets a suitable offset for the specified local date-time in these rules.
   * @param localDateTime the local date-time to query, not null, but null may be ignored if the rules have a single offset for all instants
   * @return the best available offset for the local date-time, not null
   */
  public ZoneOffset getOffset(LocalDateTime localDateTime);

  /**
   * Gets the offset applicable at the specified local date-time in these rules.
   * @param localDateTime the local date-time to query for valid offsets, not null, but null may be ignored if the rules have a single offset for all instants
   * @return the list of valid offsets, may be immutable, not null
   */
  public List<ZoneOffset> getValidOffsets(LocalDateTime localDateTime);

  /**
   * Gets the offset transition applicable at the specified local date-time in these rules.
   * @param localDateTime the local date-time to query for offset transition, not null, but null may be ignored if the rules have a single offset for all instants
   * @return the offset transition, null if the local date-time is not in transition
   */
  public ZoneOffsetTransition getTransition(LocalDateTime localDateTime);

  /**
   * Gets the standard offset for the specified instant in this zone.
   * @param instant the instant to find the offset information for, not null, but null may be ignored if the rules have a single offset for all instants
   * @return the standard offset, not null
   */
  public ZoneOffset getStandardOffset(Instant instant);

  /**
   * Gets the amount of daylight savings in use for the specified instant in this zone.
   * @param instant the instant to find the daylight savings for, not null, but null may be ignored if the rules have a single offset for all instants
   * @return the difference between the standard and actual offset, not null
   */
  public Duration getDaylightSavings(Instant instant);

  /**
   * Checks if the specified instant is in daylight savings.
   * @param instant the instant to check the daylight savings for, not null, but null may be ignored if the rules have a single offset for all instants
   * @return true if the specified instant is in daylight savings, false otherwise.
   */
  public boolean isDaylightSavings(Instant instant);

  /**
   * Checks if the offset date-time is valid for these rules.
   * @param localDateTime the date-time to check, not null, but null may be ignored if the rules have a single offset for all instants
   * @param offset the offset to check, null returns false
   * @return true if the offset date-time is valid for these rules
   */
  public boolean isValidOffset(LocalDateTime localDateTime, ZoneOffset offset);

  /**
   * Gets the next transition after the specified instant.
   * @param instant the instant to get the next transition after, not null, but null may be ignored if the rules have a single offset for all instants
   * @return the next transition after the specified instant, null if this is after the last transition
   */
  public ZoneOffsetTransition nextTransition(Instant instant);

  /**
   * Gets the previous transition before the specified instant.
   * @param instant the instant to get the previous transition after, not null, but null may be ignored if the rules have a single offset for all instants
   * @return the previous transition before the specified instant, null if this is before the first transition
   */
  public ZoneOffsetTransition previousTransition(Instant instant);

  /**
   * Gets the complete list of fully defined transitions.
   * @return an immutable list of fully defined transitions, not null
   */
  public List<ZoneOffsetTransition> getTransitions();

  /**
   * Gets the list of transition rules for years beyond those defined in the transition list.
   * @return an immutable list of transition rules, not null
   */
  public List<ZoneOffsetTransitionRule> getTransitionRules();

  /**
   * Checks if this set of rules equals another.
   * @param otherRules the other rules, null returns false
   * @return true if this rules is the same as that specified
   */
  public boolean equals(Object otherRules);

  /**
   * Returns a suitable hash code given the definition of `#equals`.
   * @return the hash code
   */
  public int hashCode();

  /**
   * Returns a string describing this object.
   * @return a string for debugging, not null
   */
  public String toString();
}
