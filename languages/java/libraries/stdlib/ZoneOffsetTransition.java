import java.time.zone.ZoneOffsetTransition;

/**
 * A transition between two offsets caused by a discontinuity in the local time-line.
 */
public class ZoneOffsetTransition extends Comparable, Serializable {

  /**
   * Obtains an instance defining a transition between two offsets.
   * @param transition the transition date-time at the transition, which never actually occurs, expressed local to the before offset, not null
   * @param offsetBefore the offset before the transition, not null
   * @param offsetAfter the offset at and after the transition, not null
   * @return the transition, not null
   * @throws IllegalArgumentException if `offsetBefore` and `offsetAfter` are equal, or `transition.getNano()` returns non-zero value
   */
  public static ZoneOffsetTransition of(LocalDateTime transition, ZoneOffset offsetBefore, ZoneOffset offsetAfter);

  /**
   * Gets the transition instant.
   * @return the transition instant, not null
   */
  public Instant getInstant();

  /**
   * Gets the transition instant as an epoch second.
   * @return the transition epoch second
   */
  public long toEpochSecond();

  /**
   * Gets the local transition date-time, as would be expressed with the 'before' offset.
   * @return the transition date-time expressed with the before offset, not null
   */
  public LocalDateTime getDateTimeBefore();

  /**
   * Gets the local transition date-time, as would be expressed with the 'after' offset.
   * @return the transition date-time expressed with the after offset, not null
   */
  public LocalDateTime getDateTimeAfter();

  /**
   * Gets the offset before the transition.
   * @return the offset before the transition, not null
   */
  public ZoneOffset getOffsetBefore();

  /**
   * Gets the offset after the transition.
   * @return the offset after the transition, not null
   */
  public ZoneOffset getOffsetAfter();

  /**
   * Gets the duration of the transition.
   * @return the duration of the transition, positive for gaps, negative for overlaps
   */
  public Duration getDuration();

  /**
   * Does this transition represent a gap in the local time-line.
   * @return true if this transition is a gap, false if it is an overlap
   */
  public boolean isGap();

  /**
   * Does this transition represent an overlap in the local time-line.
   * @return true if this transition is an overlap, false if it is a gap
   */
  public boolean isOverlap();

  /**
   * Checks if the specified offset is valid during this transition.
   * @param offset the offset to check, null returns false
   * @return true if the offset is valid during the transition
   */
  public boolean isValidOffset(ZoneOffset offset);

  /**
   * Compares this transition to another based on the transition instant.
   * @param otherTransition the transition to compare to, not null
   * @return the comparator value, that is the comparison of this transition instant with `otherTransition` instant
   */
  public int compareTo(ZoneOffsetTransition otherTransition);

  /**
   * Checks if this object equals another.
   * @param other the other object to compare to, null returns false
   * @return true if equal
   */
  public boolean equals(Object other);

  /**
   * Returns a suitable hash code.
   * @return the hash code
   */
  public int hashCode();

  /**
   * Returns a string describing this object.
   * @return a string for debugging, not null
   */
  public String toString();
}
