using System.Security.AccessControl;

/// <summary>Provides the ability to control access to directory objects without direct manipulation of Access Control Lists (ACLs).</summary>
public class DirectoryObjectSecurity : ObjectSecurity {

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.AccessRule` class with the specified values.</summary>
  /// <param name="identityReference">The identity to which the access rule applies. It must be an object that can be cast as a `System.Security.Principal.SecurityIdentifier`.</param>
  /// <param name="accessMask">The access mask of this rule. The access mask is a 32-bit collection of anonymous bits, the meaning of which is defined by the individual integrators.</param>
  /// <param name="isInherited">true if this rule is inherited from a parent container.</param>
  /// <param name="inheritanceFlags">Specifies the inheritance properties of the access rule.</param>
  /// <param name="propagationFlags">Specifies whether inherited access rules are automatically propagated. The propagation flags are ignored if `inheritanceFlags` is set to `System.Security.AccessControl.InheritanceFlags.None`.</param>
  /// <param name="type">Specifies the valid access control type.</param>
  /// <param name="objectType">The identity of the class of objects to which the new access rule applies.</param>
  /// <param name="inheritedObjectType">The identity of the class of child objects which can inherit the new access rule.</param>
  /// <returns>The `System.Security.AccessControl.AccessRule` object that this method creates.</returns>
  public AccessRule AccessRuleFactory(IdentityReference identityReference, int accessMask, bool isInherited, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AccessControlType type, Guid objectType, Guid inheritedObjectType);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.AuditRule` class with the specified values.</summary>
  /// <param name="identityReference">The identity to which the audit rule applies. It must be an object that can be cast as a `System.Security.Principal.SecurityIdentifier`.</param>
  /// <param name="accessMask">The access mask of this rule. The access mask is a 32-bit collection of anonymous bits, the meaning of which is defined by the individual integrators.</param>
  /// <param name="isInherited">`true` if this rule is inherited from a parent container.</param>
  /// <param name="inheritanceFlags">Specifies the inheritance properties of the audit rule.</param>
  /// <param name="propagationFlags">Specifies whether inherited audit rules are automatically propagated. The propagation flags are ignored if `inheritanceFlags` is set to `System.Security.AccessControl.InheritanceFlags.None`.</param>
  /// <param name="flags">Specifies the conditions for which the rule is audited.</param>
  /// <param name="objectType">The identity of the class of objects to which the new audit rule applies.</param>
  /// <param name="inheritedObjectType">The identity of the class of child objects which can inherit the new audit rule.</param>
  /// <returns>The `System.Security.AccessControl.AuditRule` object that this method creates.</returns>
  public AuditRule AuditRuleFactory(IdentityReference identityReference, int accessMask, bool isInherited, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AuditFlags flags, Guid objectType, Guid inheritedObjectType);

  /// <summary>Gets a collection of the access rules associated with the specified security identifier.</summary>
  /// <param name="includeExplicit">`true` to include access rules explicitly set for the object.</param>
  /// <param name="includeInherited">`true` to include inherited access rules.</param>
  /// <param name="targetType">The security identifier for which to retrieve access rules. This must be an object that can be cast as a `System.Security.Principal.SecurityIdentifier` object.</param>
  /// <returns>The collection of access rules associated with the specified `System.Security.Principal.SecurityIdentifier` object.</returns>
  public AuthorizationRuleCollection GetAccessRules(bool includeExplicit, bool includeInherited, Type targetType);

  /// <summary>Gets a collection of the audit rules associated with the specified security identifier.</summary>
  /// <param name="includeExplicit">`true` to include audit rules explicitly set for the object.</param>
  /// <param name="includeInherited">`true` to include inherited audit rules.</param>
  /// <param name="targetType">The security identifier for which to retrieve audit rules. This must be an object that can be cast as a `System.Security.Principal.SecurityIdentifier` object.</param>
  /// <returns>The collection of audit rules associated with the specified `System.Security.Principal.SecurityIdentifier` object.</returns>
  public AuthorizationRuleCollection GetAuditRules(bool includeExplicit, bool includeInherited, Type targetType);
}
