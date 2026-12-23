using System.Net;

/// <summary>Manages the authentication modules called during the client authentication process.</summary>
public class AuthenticationManager {

  /// <summary>Gets or sets the credential policy to be used for resource requests made using the `System.Net.HttpWebRequest` class.</summary>
  /// <returns>An object that implements the `System.Net.ICredentialPolicy` interface that determines whether credentials are sent with requests. The default value is `null`.</returns>
  public static ICredentialPolicy CredentialPolicy { get; set; }

  /// <summary>Gets the dictionary that contains Service Principal Names (SPNs) that are used to identify hosts during Kerberos authentication for requests made using `System.Net.WebRequest` and its derived classes.</summary>
  /// <returns>A writable `System.Collections.Specialized.StringDictionary` that contains the SPN values for keys composed of host information.</returns>
  public static StringDictionary CustomTargetNameDictionary { get; }

  /// <summary>Gets a list of authentication modules that are registered with the authentication manager.</summary>
  /// <returns>An `System.Collections.IEnumerator` that enables the registered authentication modules to be read.</returns>
  public static IEnumerator RegisteredModules { get; }

  /// <summary>Calls each registered authentication module to find the first module that can respond to the authentication request.</summary>
  /// <param name="challenge">The challenge returned by the Internet resource.</param>
  /// <param name="request">The request that initiated the authentication challenge.</param>
  /// <param name="credentials">The credentials associated with this request.</param>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <exception cref="T:System.ArgumentNullException">`challenge` is `null`. -or- `request` is `null`. -or- `credentials` is `null`.</exception>
  /// <returns>An instance of the `System.Net.Authorization` class containing the result of the authorization attempt. If there is no authentication module to respond to the challenge, this method returns `null`.</returns>
  public static Authorization Authenticate(string challenge, WebRequest request, ICredentials credentials);

  /// <summary>Preauthenticates a request.</summary>
  /// <param name="request">A request to an internet resource.</param>
  /// <param name="credentials">The credentials associated with the request.</param>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <exception cref="T:System.ArgumentNullException">`request` is `null`.</exception>
  /// <returns>An instance of the `System.Net.Authorization` class if the request can be preauthenticated; otherwise, `null`. If `credentials` is `null`, this method returns `null`.</returns>
  public static Authorization PreAuthenticate(WebRequest request, ICredentials credentials);

  /// <summary>Registers an authentication module with the authentication manager.</summary>
  /// <param name="authenticationModule">The `System.Net.IAuthenticationModule` to register with the authentication manager.</param>
  /// <exception cref="T:System.ArgumentNullException">`authenticationModule` is `null`.</exception>
  public static void Register(IAuthenticationModule authenticationModule);

  /// <summary>Removes the specified authentication module from the list of registered modules.</summary>
  /// <param name="authenticationModule">The `System.Net.IAuthenticationModule` to remove from the list of registered modules.</param>
  /// <exception cref="T:System.ArgumentNullException">`authenticationModule` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The specified `System.Net.IAuthenticationModule` is not registered.</exception>
  public static void Unregister(IAuthenticationModule authenticationModule);

  /// <summary>Removes authentication modules with the specified authentication scheme from the list of registered modules.</summary>
  /// <param name="authenticationScheme">The authentication scheme of the module to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`authenticationScheme` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">A module for this authentication scheme is not registered.</exception>
  public static void Unregister(string authenticationScheme);
}
