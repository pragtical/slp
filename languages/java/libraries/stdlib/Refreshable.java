import javax.security.auth.Refreshable;

/**
 * Objects such as credentials may optionally implement this interface to provide the capability to refresh itself.
 */
public interface Refreshable {

  /**
   * Determine if this `Object` is current.
   * @return true if this `Object` is currently current, false otherwise.
   */
  public boolean isCurrent();

  /**
   * Update or extend the validity period for this `Object`.
   * @throws RefreshFailedException if the refresh attempt failed.
   */
  public void refresh();
}
