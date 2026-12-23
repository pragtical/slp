import javax.security.auth.PrivateCredentialPermission;

/**
 * This class is used to protect access to private Credentials belonging to a particular `Subject`.
 */
public class PrivateCredentialPermission extends Permission {

  /**
   * Creates a new `PrivateCredentialPermission` with the specified `name`.
   * @param name the name specifying the Credential class and `Principal` Set.
   * @param actions the actions specifying that the Credential can be read.
   * @throws IllegalArgumentException if `name` does not conform to the correct syntax or if `actions` is not "read".
   */
  public PrivateCredentialPermission(String name, String actions);

  /**
   * Returns the Class name of the Credential associated with this `PrivateCredentialPermission`.
   * @return the Class name of the Credential associated with this `PrivateCredentialPermission`.
   */
  public String getCredentialClass();

  /**
   * Returns the `Principal` classes and names associated with this `PrivateCredentialPermission`.
   * @return the `Principal` class and names associated with this `PrivateCredentialPermission`.
   */
  public String[][] getPrincipals();

  /**
   * Checks if this `PrivateCredentialPermission` implies the specified `Permission`.
   * @param p the `Permission` to check against.
   * @return true if this `PrivateCredentialPermission` implies the specified `Permission`, false if not.
   */
  public boolean implies(Permission p);

  /**
   * Checks two `PrivateCredentialPermission` objects for equality.
   * @param obj the object we are testing for equality with this object.
   * @return true if obj is a `PrivateCredentialPermission`, has the same credential class as this object, and has the same Principals as this object.
   */
  public boolean equals(Object obj);

  /**
   * Returns the hash code value for this object.
   */
  public int hashCode();

  /**
   * Returns the "canonical string representation" of the actions.
   * @return the actions (always returns "read").
   */
  public String getActions();

  /**
   * Return a homogeneous collection of PrivateCredentialPermissions in a `PermissionCollection`.
   * @return null in all cases.
   */
  public PermissionCollection newPermissionCollection();
}
