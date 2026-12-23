using System.Security.Principal;

/// <summary>Represents a generic principal.</summary>
public class GenericPrincipal : ClaimsPrincipal {

  /// <summary>Gets the `System.Security.Principal.GenericIdentity` of the user represented by the current `System.Security.Principal.GenericPrincipal`.</summary>
  /// <returns>The `System.Security.Principal.GenericIdentity` of the user represented by the `System.Security.Principal.GenericPrincipal`.</returns>
  public IIdentity Identity { get; }

  /// <summary>Initializes a new instance of the `System.Security.Principal.GenericPrincipal` class from a user identity and an array of role names to which the user represented by that identity belongs.</summary>
  /// <param name="identity">A basic implementation of `System.Security.Principal.IIdentity` that represents any user.</param>
  /// <param name="roles">An array of role names to which the user represented by the `identity` parameter belongs.</param>
  /// <exception cref="T:System.ArgumentNullException">The `identity` parameter is `null`.</exception>
  public GenericPrincipal(IIdentity identity, string[] roles);

  /// <summary>Determines whether the current `System.Security.Principal.GenericPrincipal` belongs to the specified role.</summary>
  /// <param name="role">The name of the role for which to check membership.</param>
  /// <returns>`true` if the current `System.Security.Principal.GenericPrincipal` is a member of the specified role; otherwise, `false`.</returns>
  public bool IsInRole(string role);
}
