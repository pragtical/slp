import javax.security.auth.spi.LoginModule;

/**
 * Service-provider interface for authentication technology providers.
 */
public interface LoginModule {

  /**
   * Initialize this `LoginModule`.
   * @param subject the `Subject` to be authenticated.
   * @param callbackHandler a `CallbackHandler` for communicating with the end user (prompting for usernames and passwords, for example).
   * @param sharedState state shared with other configured LoginModules.
   * @param options options specified in the login `Configuration` for this particular `LoginModule`.
   */
  public void initialize(Subject subject, CallbackHandler callbackHandler, Map<String, ?> sharedState, Map<String, ?> options);

  /**
   * Method to authenticate a `Subject` (phase 1).
   * @throws LoginException if the authentication fails
   * @return `true` if the authentication succeeded, or `false` if this `LoginModule` should be ignored.
   */
  public boolean login();

  /**
   * Method to commit the authentication process (phase 2).
   * @throws LoginException if the commit fails
   * @return `true` if this method succeeded, or `false` if this `LoginModule` should be ignored.
   */
  public boolean commit();

  /**
   * Method to abort the authentication process (phase 2).
   * @throws LoginException if the abort fails
   * @return `true` if this method succeeded, or `false` if this `LoginModule` should be ignored.
   */
  public boolean abort();

  /**
   * Method which logs out a `Subject`.
   * @throws LoginException if the logout fails
   * @return `true` if this method succeeded, or `false` if this `LoginModule` should be ignored.
   */
  public boolean logout();
}
