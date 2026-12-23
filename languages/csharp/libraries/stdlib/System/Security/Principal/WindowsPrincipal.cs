using System.Security.Principal;

/// <summary>Enables code to check the Windows group membership of a Windows user.</summary>
public class WindowsPrincipal : ClaimsPrincipal {

  /// <summary>Gets all Windows device claims from this principal.</summary>
  /// <returns>A collection of all Windows device claims from this principal.</returns>
  public IEnumerable<Claim> DeviceClaims { get; }

  /// <summary>Gets the identity of the current principal.</summary>
  /// <returns>The `System.Security.Principal.WindowsIdentity` object of the current principal.</returns>
  public IIdentity Identity { get; }

  /// <summary>Gets all Windows user claims from this principal.</summary>
  /// <returns>A collection of all Windows user claims from this principal.</returns>
  public IEnumerable<Claim> UserClaims { get; }

  /// <summary>Initializes a new instance of the `System.Security.Principal.WindowsPrincipal` class by using the specified `System.Security.Principal.WindowsIdentity` object.</summary>
  /// <param name="ntIdentity">The object from which to construct the new instance of `System.Security.Principal.WindowsPrincipal`.</param>
  /// <exception cref="T:System.ArgumentNullException">`ntIdentity` is `null`.</exception>
  public WindowsPrincipal(WindowsIdentity ntIdentity);

  /// <summary>Determines whether the current principal belongs to the Windows user group with the specified relative identifier (RID).</summary>
  /// <param name="rid">The RID of the Windows user group in which to check for the principal's membership status.</param>
  /// <returns>`true` if the current principal is a member of the specified Windows user group, that is, in a particular role; otherwise, `false`.</returns>
  public bool IsInRole(int rid);

  /// <summary>Determines whether the current principal belongs to the Windows user group with the specified security identifier (SID).</summary>
  /// <param name="sid">A `System.Security.Principal.SecurityIdentifier` that uniquely identifies a Windows user group.</param>
  /// <exception cref="T:System.ArgumentNullException">`sid` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">Windows returned a Win32 error.</exception>
  /// <returns>`true` if the current principal is a member of the specified Windows user group; otherwise, `false`.</returns>
  public bool IsInRole(SecurityIdentifier sid);

  /// <summary>Determines whether the current principal belongs to the Windows user group with the specified `System.Security.Principal.WindowsBuiltInRole`.</summary>
  /// <param name="role">One of the `System.Security.Principal.WindowsBuiltInRole` values.</param>
  /// <exception cref="T:System.ArgumentException">`role` is not a valid `System.Security.Principal.WindowsBuiltInRole` value.</exception>
  /// <returns>`true` if the current principal is a member of the specified Windows user group; otherwise, `false`.</returns>
  public bool IsInRole(WindowsBuiltInRole role);

  /// <summary>Determines whether the current principal belongs to the Windows user group with the specified name.</summary>
  /// <param name="role">The name of the Windows user group for which to check membership.</param>
  /// <returns>`true` if the current principal is a member of the specified Windows user group; otherwise, `false`.</returns>
  public bool IsInRole(string role);
}
