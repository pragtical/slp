import javax.security.auth.login.AppConfigurationEntry;

/**
 * This class represents a single `LoginModule` entry configured for the application specified in the `getAppConfigurationEntry(String appName)` method in the `Configuration` class.
 */
public class AppConfigurationEntry {

  /**
   * Default constructor for this class.
   * @param loginModuleName String representing the class name of the `LoginModule` configured for the specified application.
   * @param controlFlag either REQUIRED, REQUISITE, SUFFICIENT, or OPTIONAL.
   * @param options the options configured for this `LoginModule`.
   * @throws IllegalArgumentException if `loginModuleName` is null, if `LoginModuleName` has a length of 0, if `controlFlag` is not either REQUIRED, REQUISITE, SUFFICIENT or OPTIONAL, or if `options` is null.
   */
  public AppConfigurationEntry(String loginModuleName, LoginModuleControlFlag controlFlag, Map<String, ?> options);

  /**
   * Get the class name of the configured `LoginModule`.
   * @return the class name of the configured `LoginModule` as a String.
   */
  public String getLoginModuleName();

  /**
   * Return the controlFlag (either REQUIRED, REQUISITE, SUFFICIENT, or OPTIONAL) for this `LoginModule`.
   * @return the controlFlag (either REQUIRED, REQUISITE, SUFFICIENT, or OPTIONAL) for this `LoginModule`.
   */
  public LoginModuleControlFlag getControlFlag();

  /**
   * Get the options configured for this `LoginModule`.
   * @return the options configured for this `LoginModule` as an unmodifiable `Map`.
   */
  public Map<String, ?> getOptions();
}
