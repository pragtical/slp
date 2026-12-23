import java.security.ProtectionDomain;

/**
 * The `ProtectionDomain` class encapsulates the characteristics of a domain, which encloses a set of classes whose instances are granted a set of permissions.
 */
public class ProtectionDomain {

  /**
   * Creates a new `ProtectionDomain` with the given `CodeSource` and permissions.
   * @param codesource the codesource associated with this domain
   * @param permissions the permissions granted to this domain
   */
  public ProtectionDomain(CodeSource codesource, PermissionCollection permissions);

  /**
   * Creates a new `ProtectionDomain` qualified by the given `CodeSource`, permissions, `ClassLoader` and array of principals.
   * @param codesource the `CodeSource` associated with this domain
   * @param permissions the permissions granted to this domain
   * @param classloader the `ClassLoader` associated with this domain
   * @param principals the array of `Principal` objects associated with this domain. The contents of the array are copied to protect against subsequent modification.
   */
  public ProtectionDomain(CodeSource codesource, PermissionCollection permissions, ClassLoader classloader, Principal[] principals);

  /**
   * Returns the `CodeSource` of this domain.
   * @return the `CodeSource` of this domain which may be `null`.
   */
  public CodeSource getCodeSource();

  /**
   * Returns the `ClassLoader` of this domain.
   * @return the `ClassLoader` of this domain which may be `null`.
   */
  public ClassLoader getClassLoader();

  /**
   * Returns an array of principals for this domain.
   * @return a non-null array of principals for this domain. Returns a new array each time this method is called.
   */
  public Principal[] getPrincipals();

  /**
   * Returns the static permissions granted to this domain.
   * @return the static set of permissions for this domain which may be `null`.
   */
  public PermissionCollection getPermissions();

  /**
   * Returns `true` if this domain contains only static permissions and does not check the current `Policy`.
   * @return `true` if this domain contains only static permissions.
   */
  public boolean staticPermissionsOnly();

  /**
   * Check and see if this `ProtectionDomain` implies the permissions expressed in the `Permission` object.
   * @param perm the `Permission` object to check.
   * @return `true` if `perm` is implied by this `ProtectionDomain`.
   */
  public boolean implies(Permission perm);

  /**
   * Convert a `ProtectionDomain` to a `String`.
   */
  public String toString();
}
