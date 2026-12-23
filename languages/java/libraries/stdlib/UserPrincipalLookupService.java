import java.nio.file.attribute.UserPrincipalLookupService;

/**
 * An object to lookup user and group principals by name.
 */
public class UserPrincipalLookupService {

  /**
   * Lookup a user principal by name.
   * @param name the string representation of the user principal to lookup
   * @return a user principal
   * @throws UserPrincipalNotFoundException the principal does not exist
   * @throws IOException if an I/O error occurs
   */
  public UserPrincipal lookupPrincipalByName(String name);

  /**
   * Lookup a group principal by group name.
   * @param group the string representation of the group to lookup
   * @return a group principal
   * @throws UserPrincipalNotFoundException the principal does not exist or is not a group
   * @throws IOException if an I/O error occurs
   */
  public GroupPrincipal lookupPrincipalByGroupName(String group);
}
