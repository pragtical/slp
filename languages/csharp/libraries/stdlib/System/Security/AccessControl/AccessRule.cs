using System.Security.AccessControl;

/// <summary>Represents a combination of a user's identity, an access mask, and an access control type (allow or deny). An `System.Security.AccessControl.AccessRule` object also contains information about how the rule is inherited by child objects and how that inheritance is propagated.</summary>
public class AccessRule : AuthorizationRule {

  /// <summary>Gets the `System.Security.AccessControl.AccessControlType` value associated with this `System.Security.AccessControl.AccessRule` object.</summary>
  /// <returns>The `System.Security.AccessControl.AccessControlType` value associated with this `System.Security.AccessControl.AccessRule` object.</returns>
  public AccessControlType AccessControlType { get; }
}
