import java.security.AccessControlContext;

/**
 * `AccessControlContext` was used with the Security Manager for access control decisions based on context that it encapsulated.
 */
public class AccessControlContext {

  /**
   * Create an `AccessControlContext` with the given array of `ProtectionDomain` objects.
   * @param context the `ProtectionDomain` objects associated with this context. The non-duplicate domains are copied from the array. Subsequent changes to the array will not affect this `AccessControlContext`.
   * @throws NullPointerException if `context` is `null`
   */
  public AccessControlContext(ProtectionDomain[] context);

  /**
   * Create a new `AccessControlContext` with the given `AccessControlContext` and `DomainCombiner`.
   * @param acc the `AccessControlContext` associated with the provided `DomainCombiner`.
   * @param combiner the `DomainCombiner` to be associated with the provided `AccessControlContext`.
   * @throws NullPointerException if the provided `context` is `null`.
   */
  public AccessControlContext(AccessControlContext acc, DomainCombiner combiner);

  /**
   * Get the `DomainCombiner` associated with this `AccessControlContext`.
   * @return the `DomainCombiner` associated with this `AccessControlContext`, or `null` if there is none.
   */
  public DomainCombiner getDomainCombiner();

  /**
   * Throws `AccessControlException`.
   * @param perm ignored
   * @throws AccessControlException always
   */
  public void checkPermission(Permission perm);

  /**
   * Checks two `AccessControlContext` objects for equality.
   * @param obj the object we are testing for equality with this object.
   * @return `true` if `obj` is an `AccessControlContext`, and has the same set of `ProtectionDomain` objects as this context, `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns the hash code value for this context.
   */
  public int hashCode();
}
