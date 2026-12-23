import java.lang.invoke.CallSite;

/**
 * A `CallSite` is a holder for a variable `MethodHandle`, which is called its `target`.
 */
public class CallSite {

  /**
   * Returns the type of this call site's target.
   * @return the type of the current target, which is also the type of any future target
   */
  public MethodType type();

  /**
   * Returns the target method of the call site, according to the behavior defined by this call site's specific class.
   * @return the current linkage state of the call site, its target method handle
   */
  public MethodHandle getTarget();

  /**
   * Updates the target method of this call site, according to the behavior defined by this call site's specific class.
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
}
