import java.lang.invoke.MutableCallSite;

/**
 * A `MutableCallSite` is a `CallSite` whose target variable behaves like an ordinary field.
 */
public class MutableCallSite extends CallSite {

  /**
   * Creates a blank call site object with the given method type.
   * @param type the method type that this call site will have
   * @throws NullPointerException if the proposed type is null
   */
  public MutableCallSite(MethodType type);

  /**
   * Creates a call site object with an initial target method handle.
   * @param target the method handle that will be the initial target of the call site
   * @throws NullPointerException if the proposed target is null
   */
  public MutableCallSite(MethodHandle target);

  /**
   * Returns the target method of the call site, which behaves like a normal field of the `MutableCallSite`.
   * @return the linkage state of this call site, a method handle which can change over time
   */
  public MethodHandle getTarget();

  /**
   * Updates the target method of this call site, as a normal variable.
   * @param newTarget the new target
   * @throws NullPointerException if the proposed new target is null
   * @throws WrongMethodTypeException if the proposed new target has a method type that differs from the previous target
   */
  public void setTarget(MethodHandle newTarget);

  /**
   * Produces a method handle equivalent to an invokedynamic instruction which has been linked to this call site.
   * @return a method handle which always invokes this call site's current target
   */
  public MethodHandle dynamicInvoker();

  /**
   * Performs a synchronization operation on each call site in the given array, forcing all other threads to throw away any cached values previously loaded from the target of any of the call sites.
   * @param sites an array of call sites to be synchronized
   * @throws NullPointerException if the `sites` array reference is null or the array contains a null
   */
  public static void syncAll(MutableCallSite[] sites);
}
