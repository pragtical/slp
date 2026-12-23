import java.lang.invoke.VolatileCallSite;

/**
 * A `VolatileCallSite` is a `CallSite` whose target acts like a volatile variable.
 */
public class VolatileCallSite extends CallSite {

  /**
   * Creates a call site with a volatile binding to its target.
   * @param type the method type that this call site will have
   * @throws NullPointerException if the proposed type is null
   */
  public VolatileCallSite(MethodType type);

  /**
   * Creates a call site with a volatile binding to its target.
   * @param target the method handle that will be the initial target of the call site
   * @throws NullPointerException if the proposed target is null
   */
  public VolatileCallSite(MethodHandle target);

  /**
   * Returns the target method of the call site, which behaves like a `volatile` field of the `VolatileCallSite`.
   * @return the linkage state of this call site, a method handle which can change over time
   */
  public MethodHandle getTarget();

  /**
   * Updates the target method of this call site, as a volatile variable.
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
