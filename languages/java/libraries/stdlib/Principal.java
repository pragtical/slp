import java.security.Principal;

/**
 * This interface represents the abstract notion of a `Principal`, which can be used to represent any entity, such as an individual, a corporation, and a login id.
 */
public interface Principal {

  /**
   * Compares this `Principal` to the specified object.
   * @param another `Principal` to compare with.
   * @return `true` if the `Principal` passed in is the same as that encapsulated by this `Principal`, and `false` otherwise.
   */
  public boolean equals(Object another);

  /**
   * Returns a string representation of this `Principal`.
   * @return a string representation of this `Principal`.
   */
  public String toString();

  /**
   * Returns a hashcode for this `Principal`.
   */
  public int hashCode();

  /**
   * Returns the name of this `Principal`.
   * @return the name of this `Principal`.
   */
  public String getName();

  /**
   * Returns `true` if the specified subject is implied by this `Principal`.
   * @param subject the `Subject`
   * @return `true` if `subject` is non-null and is implied by this `Principal`, or false otherwise.
   */
  public boolean implies(Subject subject);
}
