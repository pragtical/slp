/**
 * Thrown to indicate that the `clone` method in class `Object` has been called to clone an object, but that the object's class does not implement the `Cloneable` interface.
 */
public class CloneNotSupportedException extends Exception {

  /**
   * Constructs a `CloneNotSupportedException` with no detail message.
   */
  public CloneNotSupportedException();

  /**
   * Constructs a `CloneNotSupportedException` with the specified detail message.
   * @param s the detail message.
   */
  public CloneNotSupportedException(String s);
}
