/**
 * This is the common base class of all Java language record classes.
 */
public class Record {

  /**
   * Indicates whether some other object is "equal to" this one.
   * @param obj the reference object with which to compare.
   * @return `true` if this record is equal to the argument; `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns a hash code value for the record.
   * @return a hash code value for this record.
   */
  public int hashCode();

  /**
   * Returns a string representation of the record.
   * @return a string representation of the object.
   */
  public String toString();
}
