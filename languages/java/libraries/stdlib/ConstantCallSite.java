import java.lang.invoke.ConstantCallSite;

/**
 * A `ConstantCallSite` is a `CallSite` whose target is permanent, and can never be changed.
 */
public class ConstantCallSite extends CallSite {

  /**
   * Creates a call site with a permanent target.
   * @param target the target to be permanently associated with this call site
   * @throws NullPointerException if the proposed target is null
   */
  public ConstantCallSite(MethodHandle target);

  /**
   * Returns the target method of the call site, which behaves like a `final` field of the `ConstantCallSite`.
   * @return the immutable linkage state of this call site, a constant method handle
   * @throws IllegalStateException if the `ConstantCallSite` constructor has not completed
   */
  public MethodHandle getTarget();

  /**
   * Always throws an `UnsupportedOperationException`.
   * @param ignore a new target proposed for the call site, which is ignored
   * @throws UnsupportedOperationException because this kind of call site cannot change its target
   */
  public void setTarget(MethodHandle ignore);

  /**
   * Returns this call site's permanent target.
   * @return the immutable linkage state of this call site, a constant method handle
   * @throws IllegalStateException if the `ConstantCallSite` constructor has not completed
   */
  public MethodHandle dynamicInvoker();
}
