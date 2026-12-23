import java.security.Guard;

/**
 * This interface represents a guard, which is an object that is used to protect access to another object.
 */
public interface Guard {

  /**
   * Determines whether to allow access to the guarded object `object`.
   * @param object the object being protected by the guard.
   * @throws SecurityException if access is denied.
   */
  public void checkGuard(Object object);
}
