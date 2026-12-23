using System.Security.AccessControl;

/// <summary>Controls access to objects without direct manipulation of access control lists (ACLs). This class is the abstract base class for the `System.Security.AccessControl.NativeObjectSecurity` class.</summary>
public class CommonObjectSecurity : ObjectSecurity {

  /// <summary>Gets a collection of the access rules associated with the specified security identifier.</summary>
  /// <param name="includeExplicit">`true` to include access rules explicitly set for the object.</param>
  /// <param name="includeInherited">`true` to include inherited access rules.</param>
  /// <param name="targetType">Specifies whether the security identifier for which to retrieve access rules is of type `System.Security.Principal.SecurityIdentifier` or type `System.Security.Principal.NTAccount`. The value of this parameter must be a type that can be translated to the `System.Security.Principal.SecurityIdentifier` type.</param>
  /// <returns>The collection of access rules associated with the specified `System.Security.Principal.SecurityIdentifier` object.</returns>
  public AuthorizationRuleCollection GetAccessRules(bool includeExplicit, bool includeInherited, Type targetType);

  /// <summary>Gets a collection of the audit rules associated with the specified security identifier.</summary>
  /// <param name="includeExplicit">`true` to include audit rules explicitly set for the object.</param>
  /// <param name="includeInherited">`true` to include inherited audit rules.</param>
  /// <param name="targetType">The security identifier for which to retrieve audit rules. This must be an object that can be cast as a `System.Security.Principal.SecurityIdentifier` object.</param>
  /// <returns>The collection of audit rules associated with the specified `System.Security.Principal.SecurityIdentifier` object.</returns>
  public AuthorizationRuleCollection GetAuditRules(bool includeExplicit, bool includeInherited, Type targetType);
}
