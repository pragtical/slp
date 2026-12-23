import java.security.AuthProvider;

/**
 * This class defines login and logout methods for a provider.
 */
public class AuthProvider extends Provider {

  /**
   * Log in to this provider.
   * @param subject the `Subject` which may contain principals/credentials used for authentication, or may be populated with additional principals/credentials after successful authentication has completed. This parameter may be `null`.
   * @param handler the `CallbackHandler` used by this provider to obtain authentication information from the caller, which may be `null`
   * @throws IllegalStateException if the provider requires configuration and `#configure` has not been called
   * @throws LoginException if the login operation fails
   */
  public void login(Subject subject, CallbackHandler handler);

  /**
   * Log out from this provider.
   * @throws IllegalStateException if the provider requires configuration and `#configure` has not been called
   * @throws LoginException if the logout operation fails
   */
  public void logout();

  /**
   * Set a `CallbackHandler`.
   * @param handler a `CallbackHandler` for obtaining authentication information, which may be `null`
   * @throws IllegalStateException if the provider requires configuration and `#configure` has not been called
   */
  public void setCallbackHandler(CallbackHandler handler);
}
