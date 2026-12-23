import javax.security.auth.Destroyable;

/**
 * Objects such as credentials may optionally implement this interface to provide the capability to destroy its contents.
 */
public interface Destroyable {

  /**
   * Destroy this `Object`.
   * @throws DestroyFailedException if the destroy operation fails.
   */
  public void destroy();

  /**
   * Determine if this `Object` has been destroyed.
   * @return true if this `Object` has been destroyed, false otherwise.
   */
  public boolean isDestroyed();
}
