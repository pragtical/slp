using System.Security.Principal;

/// <summary>Represents a Windows user.</summary>
public class WindowsIdentity : ClaimsIdentity {

  /// <summary>Identifies the name of the default `System.Security.Claims.ClaimsIdentity` issuer.</summary>
  public const string DefaultIssuer;

  /// <summary>Gets this `Microsoft.Win32.SafeHandles.SafeAccessTokenHandle` for this `System.Security.Principal.WindowsIdentity` instance.</summary>
  /// <returns>Returns a `Microsoft.Win32.SafeHandles.SafeAccessTokenHandle`.</returns>
  public SafeAccessTokenHandle AccessToken { get; }

  /// <summary>Gets the type of authentication used to identify the user.</summary>
  /// <exception cref="T:System.UnauthorizedAccessException">Windows returned the Windows NT status code STATUS_ACCESS_DENIED.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory available.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the correct permissions. -or- The computer is not attached to a Windows 2003 or later domain. -or- The computer is not running Windows 2003 or later. -or- The user is not a member of the domain the computer is attached to.</exception>
  /// <returns>The type of authentication used to identify the user.</returns>
  public string AuthenticationType { get; }

  /// <summary>Gets all claims for the user represented by this Windows identity.</summary>
  /// <returns>A collection of claims for this `System.Security.Principal.WindowsIdentity` object.</returns>
  public IEnumerable<Claim> Claims { get; }

  /// <summary>Gets claims that have the `System.Security.Claims.ClaimTypes.WindowsDeviceClaim` property key.</summary>
  /// <returns>A collection of claims that have the `System.Security.Claims.ClaimTypes.WindowsDeviceClaim` property key.</returns>
  public IEnumerable<Claim> DeviceClaims { get; }

  /// <summary>Gets the groups the current Windows user belongs to.</summary>
  /// <returns>An object representing the groups the current Windows user belongs to.</returns>
  public IdentityReferenceCollection Groups { get; }

  /// <summary>Gets the impersonation level for the user.</summary>
  /// <returns>One of the enumeration values that specifies the impersonation level.</returns>
  public TokenImpersonationLevel ImpersonationLevel { get; }

  /// <summary>Gets a value that indicates whether the user account is identified as an anonymous account by the system.</summary>
  /// <returns>`true` if the user account is an anonymous account; otherwise, `false`.</returns>
  public bool IsAnonymous { get; }

  /// <summary>Gets a value indicating whether the user has been authenticated by Windows.</summary>
  /// <returns>`true` if the user was authenticated; otherwise, `false`.</returns>
  public bool IsAuthenticated { get; }

  /// <summary>Gets a value indicating whether the user account is identified as a `System.Security.Principal.WindowsAccountType.Guest` account by the system.</summary>
  /// <returns>`true` if the user account is a `System.Security.Principal.WindowsAccountType.Guest` account; otherwise, `false`.</returns>
  public bool IsGuest { get; }

  /// <summary>Gets a value indicating whether the user account is identified as a `System.Security.Principal.WindowsAccountType.System` account by the system.</summary>
  /// <returns>`true` if the user account is a `System.Security.Principal.WindowsAccountType.System` account; otherwise, `false`.</returns>
  public bool IsSystem { get; }

  /// <summary>Gets the user's Windows logon name.</summary>
  /// <returns>The Windows logon name of the user on whose behalf the code is being run.</returns>
  public string Name { get; }

  /// <summary>Gets the security identifier (SID) for the token owner.</summary>
  /// <returns>An object for the token owner.</returns>
  public SecurityIdentifier Owner { get; }

  /// <summary>Gets the Windows account token for the user.</summary>
  /// <returns>The handle of the access token associated with the current execution thread.</returns>
  public IntPtr Token { get; }

  /// <summary>Gets the security identifier (SID) for the user.</summary>
  /// <returns>An object for the user.</returns>
  public SecurityIdentifier User { get; }

  /// <summary>Gets claims that have the `System.Security.Claims.ClaimTypes.WindowsUserClaim` property key.</summary>
  /// <returns>A collection of claims that have the `System.Security.Claims.ClaimTypes.WindowsUserClaim` property key.</returns>
  public IEnumerable<Claim> UserClaims { get; }

  /// <summary>Initializes a new instance of the `System.Security.Principal.WindowsIdentity` class for the user represented by the specified Windows account token.</summary>
  /// <param name="userToken">The account token for the user on whose behalf the code is running.</param>
  /// <exception cref="T:System.ArgumentException">`userToken` is 0. -or- `userToken` is duplicated and invalid for impersonation.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the correct permissions. -or- A Win32 error occurred.</exception>
  public WindowsIdentity(IntPtr userToken);

  /// <summary>Initializes a new instance of the `System.Security.Principal.WindowsIdentity` class for the user represented by the specified Windows account token and the specified authentication type.</summary>
  /// <param name="userToken">The account token for the user on whose behalf the code is running.</param>
  /// <param name="type">(Informational use only.) The type of authentication used to identify the user.</param>
  /// <exception cref="T:System.ArgumentException">`userToken` is 0. -or- `userToken` is duplicated and invalid for impersonation.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the correct permissions. -or- A Win32 error occurred.</exception>
  public WindowsIdentity(IntPtr userToken, string type);

  /// <summary>Initializes a new instance of the `System.Security.Principal.WindowsIdentity` class for the user represented by the specified Windows account token, the specified authentication type, and the specified Windows account type.</summary>
  /// <param name="userToken">The account token for the user on whose behalf the code is running.</param>
  /// <param name="type">(Informational use only.) The type of authentication used to identify the user.</param>
  /// <param name="acctType">One of the enumeration values.</param>
  /// <exception cref="T:System.ArgumentException">`userToken` is 0. -or- `userToken` is duplicated and invalid for impersonation.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the correct permissions. -or- A Win32 error occurred.</exception>
  public WindowsIdentity(IntPtr userToken, string type, WindowsAccountType acctType);

  /// <summary>Initializes a new instance of the `System.Security.Principal.WindowsIdentity` class for the user represented by the specified Windows account token, the specified authentication type, the specified Windows account type, and the specified authentication status.</summary>
  /// <param name="userToken">The account token for the user on whose behalf the code is running.</param>
  /// <param name="type">(Informational use only.) The type of authentication used to identify the user.</param>
  /// <param name="acctType">One of the enumeration values.</param>
  /// <param name="isAuthenticated">`true` to indicate that the user is authenticated; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">`userToken` is 0. -or- `userToken` is duplicated and invalid for impersonation.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the correct permissions. -or- A Win32 error occurred.</exception>
  public WindowsIdentity(IntPtr userToken, string type, WindowsAccountType acctType, bool isAuthenticated);

  /// <summary>Initializes a new instance of the `System.Security.Principal.WindowsIdentity` class for the user represented by information in a `System.Runtime.Serialization.SerializationInfo` stream.</summary>
  /// <param name="info">The object containing the account information for the user.</param>
  /// <param name="context">An object that indicates the stream characteristics.</param>
  /// <exception cref="T:System.NotSupportedException">A `System.Security.Principal.WindowsIdentity` cannot be serialized across processes.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the correct permissions. -or- A Win32 error occurred.</exception>
  public WindowsIdentity(SerializationInfo info, StreamingContext context);

  /// <summary>Initializes a new instance of the `System.Security.Principal.WindowsIdentity` class for the user represented by the specified User Principal Name (UPN).</summary>
  /// <param name="sUserPrincipalName">The UPN for the user on whose behalf the code is running.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">Windows returned the Windows NT status code STATUS_ACCESS_DENIED.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory available.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the correct permissions. -or- The computer is not attached to a Windows 2003 or later domain. -or- The computer is not running Windows 2003 or later. -or- The user is not a member of the domain the computer is attached to.</exception>
  public WindowsIdentity(string sUserPrincipalName);

  /// <summary>Creates a new object that is a copy of the current instance.</summary>
  /// <returns>A copy of the current instance.</returns>
  public ClaimsIdentity Clone();

  /// <summary>Releases all resources used by the `System.Security.Principal.WindowsIdentity`.</summary>
  public void Dispose();

  /// <summary>Returns a `System.Security.Principal.WindowsIdentity` object that you can use as a sentinel value in your code to represent an anonymous user. The property value does not represent the built-in anonymous identity used by the Windows operating system.</summary>
  /// <returns>An object that represents an anonymous user.</returns>
  public static WindowsIdentity GetAnonymous();

  /// <summary>Returns a `System.Security.Principal.WindowsIdentity` object that represents the current Windows user.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the correct permissions.</exception>
  /// <returns>An object that represents the current user.</returns>
  public static WindowsIdentity GetCurrent();

  /// <summary>Returns a `System.Security.Principal.WindowsIdentity` object that represents the Windows identity for either the thread or the process, depending on the value of the `ifImpersonating` parameter.</summary>
  /// <param name="ifImpersonating">`true` to return the `System.Security.Principal.WindowsIdentity` only if the thread is currently impersonating; `false` to return the `System.Security.Principal.WindowsIdentity` of the thread if it is impersonating or the `System.Security.Principal.WindowsIdentity` of the process if the thread is not currently impersonating.</param>
  /// <returns>An object that represents a Windows user.</returns>
  public static WindowsIdentity GetCurrent(bool ifImpersonating);

  /// <summary>Returns a `System.Security.Principal.WindowsIdentity` object that represents the current Windows user, using the specified desired token access level.</summary>
  /// <param name="desiredAccess">A bitwise combination of the enumeration values.</param>
  /// <returns>An object that represents the current user.</returns>
  public static WindowsIdentity GetCurrent(TokenAccessLevels desiredAccess);

  /// <summary>Runs the specified action as the impersonated Windows identity. Instead of using an impersonated method call and running your function in `System.Security.Principal.WindowsImpersonationContext`, you can use `System.Security.Principal.WindowsIdentity.RunImpersonated(Microsoft.Win32.SafeHandles.SafeAccessTokenHandle,System.Action)` and provide your function directly as a parameter.</summary>
  /// <param name="safeAccessTokenHandle">The SafeAccessTokenHandle of the impersonated Windows identity.</param>
  /// <param name="action">The System.Action to run.</param>
  public static void RunImpersonated(SafeAccessTokenHandle safeAccessTokenHandle, Action action);

  /// <summary>Runs the specified asynchronous action as the impersonated Windows identity.</summary>
  /// <param name="safeAccessTokenHandle">The handle of the impersonated Windows identity.</param>
  /// <param name="func">The function to run.</param>
  /// <returns>A task that represents the asynchronous operation of the provided `System.Func`.</returns>
  public static Task RunImpersonatedAsync(SafeAccessTokenHandle safeAccessTokenHandle, Func<Task> func);

  /// <summary>Runs the specified asynchronous action as the impersonated Windows identity.</summary>
  /// <param name="safeAccessTokenHandle">The handle of the impersonated Windows identity.</param>
  /// <param name="func">The function to run.</param>
  /// <returns>A task that represents the asynchronous operation of `func`.</returns>
  public static Task<T> RunImpersonatedAsync<T>(SafeAccessTokenHandle safeAccessTokenHandle, Func<Task<T>> func);

  /// <summary>Runs the specified function as the impersonated Windows identity. Instead of using an impersonated method call and running your function in `System.Security.Principal.WindowsImpersonationContext`, you can use `System.Security.Principal.WindowsIdentity.RunImpersonated(Microsoft.Win32.SafeHandles.SafeAccessTokenHandle,System.Action)` and provide your function directly as a parameter.</summary>
  /// <param name="safeAccessTokenHandle">The SafeAccessTokenHandle of the impersonated Windows identity.</param>
  /// <param name="func">The System.Func to run.</param>
  /// <returns>The result of the function.</returns>
  public static T RunImpersonated<T>(SafeAccessTokenHandle safeAccessTokenHandle, Func<T> func);
}
