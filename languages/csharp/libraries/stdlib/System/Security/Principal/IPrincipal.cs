using System.Security.Principal;

/// <summary>Defines the basic functionality of a principal object.</summary>
public interface IPrincipal {

  /// <summary>Gets the identity of the current principal.</summary>
  /// <returns>The `System.Security.Principal.IIdentity` object associated with the current principal.</returns>
  public IIdentity Identity { get; }

  /// <summary>Determines whether the current principal belongs to the specified role.</summary>
  /// <param name="role">The name of the role for which to check membership.</param>
  /// <returns>`true` if the current principal is a member of the specified role; otherwise, `false`.</returns>
  public bool IsInRole(string role);
}
