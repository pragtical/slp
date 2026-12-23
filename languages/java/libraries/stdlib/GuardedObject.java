import java.security.GuardedObject;

/**
 * A GuardedObject is an object that is used to protect access to another object.
 */
public class GuardedObject extends Serializable {

  /**
   * Constructs a GuardedObject using the specified object and guard.
   * @param object the object to be guarded.
   * @param guard the Guard object that guards access to the object.
   */
  public GuardedObject(Object object, Guard guard);

  /**
   * Retrieves the guarded object, or throws an exception if access to the guarded object is denied by the guard.
   * @return the guarded object.
   * @throws SecurityException if access to the guarded object is denied.
   */
  public Object getObject();
}
