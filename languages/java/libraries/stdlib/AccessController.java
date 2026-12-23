import java.security.AccessController;

/**
 * `AccessController` was used with the Security Manager for access control operations and decisions.
 */
public class AccessController {

  /**
   * Performs the specified action.
   * @param action the action to be performed
   * @return the value returned by the action's `run` method
   * @throws NullPointerException if the action is `null`
   */
  public static T doPrivileged(PrivilegedAction<T> action);

  /**
   * Performs the specified action.
   * @param action the action to be performed
   * @return the value returned by the action's `run` method
   * @throws NullPointerException if the action is `null`
   */
  public static T doPrivilegedWithCombiner(PrivilegedAction<T> action);

  /**
   * Performs the specified action.
   * @param action the action to be performed.
   * @param context ignored
   * @return the value returned by the action's `run` method
   * @throws NullPointerException if the action is `null`
   */
  public static T doPrivileged(PrivilegedAction<T> action, AccessControlContext context);

  /**
   * Performs the specified action.
   * @param action the action to be performed
   * @param context ignored
   * @param perms ignored
   * @return the value returned by the action's `run` method
   * @throws NullPointerException if action is `null`
   */
  public static T doPrivileged(PrivilegedAction<T> action, AccessControlContext context, Permission... perms);

  /**
   * Performs the specified action.
   * @param action the action to be performed
   * @param context ignored
   * @param perms ignored
   * @return the value returned by the action's `run` method
   * @throws NullPointerException if action is `null`
   */
  public static T doPrivilegedWithCombiner(PrivilegedAction<T> action, AccessControlContext context, Permission... perms);

  /**
   * Performs the specified action.
   * @param action the action to be performed
   * @return the value returned by the action's `run` method
   * @throws PrivilegedActionException if the specified action's `run` method threw a checked exception
   * @throws NullPointerException if the action is `null`
   */
  public static T doPrivileged(PrivilegedExceptionAction<T> action);

  /**
   * Performs the specified action.
   * @param action the action to be performed
   * @return the value returned by the action's `run` method
   * @throws PrivilegedActionException if the specified action's `run` method threw a checked exception
   * @throws NullPointerException if the action is `null`
   */
  public static T doPrivilegedWithCombiner(PrivilegedExceptionAction<T> action);

  /**
   * Performs the specified action.
   * @param action the action to be performed
   * @param context ignored
   * @return the value returned by the action's `run` method
   * @throws PrivilegedActionException if the specified action's `run` method threw a checked exception
   * @throws NullPointerException if the action is `null`
   */
  public static T doPrivileged(PrivilegedExceptionAction<T> action, AccessControlContext context);

  /**
   * Performs the specified action.
   * @param action the action to be performed
   * @param context ignored
   * @param perms ignored
   * @return the value returned by the action's `run` method
   * @throws PrivilegedActionException if the specified action's `run` method threw a checked exception
   * @throws NullPointerException if action is `null`
   */
  public static T doPrivileged(PrivilegedExceptionAction<T> action, AccessControlContext context, Permission... perms);

  /**
   * Performs the specified action.
   * @param action the action to be performed
   * @param context ignored
   * @param perms ignored
   * @return the value returned by the action's `run` method
   * @throws PrivilegedActionException if the specified action's `run` method threw a checked exception
   * @throws NullPointerException if action is `null`
   */
  public static T doPrivilegedWithCombiner(PrivilegedExceptionAction<T> action, AccessControlContext context, Permission... perms);

  /**
   * Returns an `AccessControlContext` where the `checkPermission` method always throws an `AccessControlException` and the `getDomainCombiner` method always returns `null`.
   * @return an `AccessControlContext` as specified above
   */
  public static AccessControlContext getContext();

  /**
   * Throws `AccessControlException`.
   * @param perm ignored
   * @throws AccessControlException always
   */
  public static void checkPermission(Permission perm);
}
