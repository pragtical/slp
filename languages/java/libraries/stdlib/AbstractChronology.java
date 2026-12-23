import java.time.chrono.AbstractChronology;

/**
 * An abstract implementation of a calendar system, used to organize and identify dates.
 */
public class AbstractChronology extends Chronology {

  /**
   * Resolves parsed `ChronoField` values into a date during parsing.
   * @param fieldValues the map of fields to values, which can be updated, not null
   * @param resolverStyle the requested type of resolve, not null
   * @return the resolved date, null if insufficient information to create a date
   * @throws java.time.DateTimeException if the date cannot be resolved, typically because of a conflict in the input data
   */
  public ChronoLocalDate resolveDate(Map<TemporalField, Long> fieldValues, ResolverStyle resolverStyle);

  /**
   * Compares this chronology to another chronology.
   * @param other the other chronology to compare to, not null
   * @return the comparator value, that is this ID string compared with the `other`'s ID string
   */
  public int compareTo(Chronology other);

  /**
   * Checks if this chronology is equal to another chronology.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other chronology
   */
  public boolean equals(Object obj);

  /**
   * A hash code for this chronology.
   * @return a suitable hash code
   */
  public int hashCode();

  /**
   * Outputs this chronology as a `String`, using the chronology ID.
   * @return a string representation of this chronology, not null
   */
  public String toString();
}
