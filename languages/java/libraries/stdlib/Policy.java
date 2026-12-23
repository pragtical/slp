import java.security.Policy;

/**
 * A `Policy` object was responsible for determining whether code executing in the Java runtime environment had permission to perform a security-sensitive operation.
 */
public class Policy {

  /**
   * A read-only empty PermissionCollection instance.
   */
  public static final PermissionCollection UNSUPPORTED_EMPTY_COLLECTION;

  /**
   * Returns a `Policy` object that grants no permissions.
   * @return a `Policy` object that grants no permissions
   */
  public static Policy getPolicy();

  /**
   * Throws `UnsupportedOperationException`.
   * @param p ignored
   * @throws UnsupportedOperationException always
   */
  public static void setPolicy(Policy p);

  /**
   * Returns a Policy object of the specified type.
   * @param type the specified Policy type
   * @param params parameters for the `Policy`, which may be `null`.
   * @return the new `Policy` object
   * @throws IllegalArgumentException if the specified parameters are not understood by the `PolicySpi` implementation from the selected `Provider`
   * @throws NoSuchAlgorithmException if no `Provider` supports a `PolicySpi` implementation for the specified type
   * @throws NullPointerException if `type` is `null`
   */
  public static Policy getInstance(String type, Policy.Parameters params);

  /**
   * Returns a `Policy` object of the specified type.
   * @param type the specified Policy type
   * @param params parameters for the `Policy`, which may be `null`.
   * @param provider the provider.
   * @return the new `Policy` object
   * @throws IllegalArgumentException if the specified provider is `null` or empty, or if the specified parameters are not understood by the `PolicySpi` implementation from the specified provider
   * @throws NoSuchAlgorithmException if the specified provider does not support a `PolicySpi` implementation for the specified type
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `type` is `null`
   */
  public static Policy getInstance(String type, Policy.Parameters params, String provider);

  /**
   * Returns a `Policy` object of the specified type.
   * @param type the specified Policy type
   * @param params parameters for the `Policy`, which may be `null`.
   * @param provider the `Provider`.
   * @return the new `Policy` object
   * @throws IllegalArgumentException if the specified `Provider` is `null`, or if the specified parameters are not understood by the `PolicySpi` implementation from the specified `Provider`
   * @throws NoSuchAlgorithmException if the specified `Provider` does not support a `PolicySpi` implementation for the specified type
   * @throws NullPointerException if `type` is `null`
   */
  public static Policy getInstance(String type, Policy.Parameters params, Provider provider);

  /**
   * Return the `Provider` of this policy.
   * @return the `Provider` of this policy, or `null`.
   */
  public Provider getProvider();

  /**
   * Return the type of this `Policy`.
   * @return the type of this `Policy`, or `null`.
   */
  public String getType();

  /**
   * Return `Policy` parameters.
   * @return `Policy` parameters, or `null`.
   */
  public Policy.Parameters getParameters();

  /**
   * Return a PermissionCollection object containing the set of permissions granted to the specified CodeSource.
   * @param codesource ignored
   */
  public PermissionCollection getPermissions(CodeSource codesource);

  /**
   * Return a PermissionCollection object containing the set of permissions granted to the specified ProtectionDomain.
   * @param domain ignored
   */
  public PermissionCollection getPermissions(ProtectionDomain domain);

  /**
   * Evaluates the permissions granted to the ProtectionDomain and tests whether the permission is granted.
   * @param domain ignored
   * @param permission ignored
   * @return `false` always
   */
  public boolean implies(ProtectionDomain domain, Permission permission);

  /**
   * Refreshes/reloads the policy configuration.
   */
  public void refresh();
}
