import java.nio.file.attribute.FileTime;

/**
 * Represents the value of a file's time stamp attribute.
 */
public class FileTime extends Comparable {

  /**
   * Returns a `FileTime` representing a value at the given unit of granularity.
   * @param value the value since the epoch (1970-01-01T00:00:00Z); can be negative
   * @param unit the unit of granularity to interpret the value
   * @return a `FileTime` representing the given value
   */
  public static FileTime from(long value, TimeUnit unit);

  /**
   * Returns a `FileTime` representing the given value in milliseconds.
   * @param value the value, in milliseconds, since the epoch (1970-01-01T00:00:00Z); can be negative
   * @return a `FileTime` representing the given value
   */
  public static FileTime fromMillis(long value);

  /**
   * Returns a `FileTime` representing the same point of time value on the time-line as the provided `Instant` object.
   * @param instant the instant to convert
   * @return a `FileTime` representing the same point on the time-line as the provided instant
   */
  public static FileTime from(Instant instant);

  /**
   * Returns the value at the given unit of granularity.
   * @param unit the unit of granularity for the return value
   * @return value in the given unit of granularity, since the epoch since the epoch (1970-01-01T00:00:00Z); can be negative
   */
  public long to(TimeUnit unit);

  /**
   * Returns the value in milliseconds.
   * @return the value in milliseconds, since the epoch (1970-01-01T00:00:00Z)
   */
  public long toMillis();

  /**
   * Converts this `FileTime` object to an `Instant`.
   * @return an instant representing the same point on the time-line as this `FileTime` object
   */
  public Instant toInstant();

  /**
   * Tests this `FileTime` for equality with the given object.
   * @param obj the object to compare with
   * @return `true` if, and only if, the given object is a `FileTime` that represents the same time
   */
  public boolean equals(Object obj);

  /**
   * Computes a hash code for this file time.
   * @return the hash-code value
   */
  public int hashCode();

  /**
   * Compares the value of two `FileTime` objects for order.
   * @param other the other `FileTime` to be compared
   * @return `0` if this `FileTime` is equal to `other`, a value less than 0 if this `FileTime` represents a time that is before `other`, and a value greater than 0 if this `FileTime` represents a time that is after `other`
   */
  public int compareTo(FileTime other);

  /**
   * Returns the string representation of this `FileTime`.
   * @return the string representation of this file time
   */
  public String toString();
}
