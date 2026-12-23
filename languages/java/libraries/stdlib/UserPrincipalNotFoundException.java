import java.nio.file.attribute.UserPrincipalNotFoundException;

/**
 * Checked exception thrown when a lookup of `UserPrincipal` fails because the principal does not exist.
 */
public class UserPrincipalNotFoundException extends IOException {

  /**
   * Constructs an instance of this class.
   * @param name the principal name; may be `null`
   */
  public UserPrincipalNotFoundException(String name);

  /**
   * Returns the user principal name if this exception was created with the user principal name that was not found, otherwise `null`.
   * @return the user principal name or `null`
   */
  public String getName();
}
