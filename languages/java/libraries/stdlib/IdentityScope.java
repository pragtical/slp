import java.security.IdentityScope;

/**
 * This class represents a scope for identities.
 */
public class IdentityScope extends Identity {

  /**
   * Returns the system's identity scope.
   * @return the system's identity scope, or `null` if none has been set.
   */
  public static IdentityScope getSystemScope();

  /**
   * Returns the number of identities within this identity scope.
   * @return the number of identities within this identity scope.
   */
  public int size();

  /**
   * Returns the `Identity` in this scope with the specified name (if any).
   * @param name the name of the `Identity` to be retrieved.
   * @return the `Identity` named `name`, or `null` if there are no identities named `name` in this scope.
   */
  public Identity getIdentity(String name);

  /**
   * Retrieves the `Identity` whose name is the same as that of the specified principal.
   * @param principal the principal corresponding to the `Identity` to be retrieved.
   * @return the `Identity` whose name is the same as that of the principal, or `null` if there are no identities of the same name in this scope.
   */
  public Identity getIdentity(Principal principal);

  /**
   * Retrieves the `identity` with the specified public key.
   * @param key the public key for the identity to be returned.
   * @return the identity with the given key, or `null` if there are no identities in this scope with that key.
   */
  public Identity getIdentity(PublicKey key);

  /**
   * Adds an `Identity` to this identity scope.
   * @param identity the `Identity` to be added.
   * @throws KeyManagementException if the identity is not valid, a name conflict occurs, another identity has the same public key as the identity being added, or another exception occurs.
   */
  public void addIdentity(Identity identity);

  /**
   * Removes an `Identity` from this identity scope.
   * @param identity the `Identity` to be removed.
   * @throws KeyManagementException if the identity is missing, or another exception occurs.
   */
  public void removeIdentity(Identity identity);

  /**
   * Returns an enumeration of all identities in this identity scope.
   * @return an enumeration of all identities in this identity scope.
   */
  public Enumeration<Identity> identities();

  /**
   * Returns a string representation of this identity scope, including its name, its scope name, and the number of identities in this identity scope.
   * @return a string representation of this identity scope.
   */
  public String toString();
}
