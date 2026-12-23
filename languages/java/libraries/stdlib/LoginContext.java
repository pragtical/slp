import javax.security.auth.login.LoginContext;

/**
 * The `LoginContext` class describes the basic methods used to authenticate Subjects and provides a way to develop an application independent of the underlying authentication technology.
 */
public class LoginContext {

  /**
   * Instantiate a new `LoginContext` object with a name.
   * @param name the name used as the index into the `Configuration`.
   */
  public LoginContext(String name);

  /**
   * Instantiate a new `LoginContext` object with a name and a `Subject` object.
   * @param name the name used as the index into the `Configuration`.
   * @param subject the `Subject` to authenticate.
   */
  public LoginContext(String name, Subject subject);

  /**
   * Instantiate a new `LoginContext` object with a name and a `CallbackHandler` object.
   * @param name the name used as the index into the `Configuration`.
   * @param callbackHandler the `CallbackHandler` object used by LoginModules to communicate with the user.
   * @throws LoginException if the caller-specified `name` does not appear in the `Configuration` and there is no `Configuration` entry for "`other`", or if the caller-specified `callbackHandler` is `null`.
   */
  public LoginContext(String name, CallbackHandler callbackHandler);

  /**
   * Instantiate a new `LoginContext` object with a name, a `Subject` to be authenticated, and a `CallbackHandler` object.
   * @param name the name used as the index into the `Configuration`.
   * @param subject the `Subject` to authenticate.
   * @param callbackHandler the `CallbackHandler` object used by LoginModules to communicate with the user.
   * @throws LoginException if the caller-specified `name` does not appear in the `Configuration` and there is no `Configuration` entry for "other", or if the caller-specified `subject` is `null`, or if the caller-specified `callbackHandler` is `null`.
   */
  public LoginContext(String name, Subject subject, CallbackHandler callbackHandler);

  /**
   * Instantiate a new `LoginContext` object with a name, a `Subject` to be authenticated, a `CallbackHandler` object, and a login `Configuration`.
   * @param name the name used as the index into the caller-specified `Configuration`.
   * @param subject the `Subject` to authenticate, or `null`.
   * @param callbackHandler the `CallbackHandler` object used by LoginModules to communicate with the user, or `null`.
   * @param config the `Configuration` that lists the login modules to be called to perform the authentication, or `null`.
   * @throws LoginException if the caller-specified `name` does not appear in the `Configuration` and there is no `Configuration` entry for "other".
   */
  public LoginContext(String name, Subject subject, CallbackHandler callbackHandler, Configuration config);

  /**
   * Perform the authentication.
   * @throws LoginException if the authentication fails.
   */
  public void login();

  /**
   * Logout the `Subject`.
   * @throws LoginException if the logout fails.
   */
  public void logout();

  /**
   * Return the authenticated Subject.
   */
  public Subject getSubject();
}
