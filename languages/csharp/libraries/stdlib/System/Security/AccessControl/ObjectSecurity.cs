using System.Security.AccessControl;

/// <summary>Provides the ability to control access to objects without direct manipulation of Access Control Lists (ACLs). This class is the abstract base class for the `System.Security.AccessControl.CommonObjectSecurity` and `System.Security.AccessControl.DirectoryObjectSecurity` classes.</summary>
public class ObjectSecurity {

  /// <summary>Gets the `System.Type` of the securable object associated with this `System.Security.AccessControl.ObjectSecurity` object.</summary>
  /// <returns>The type of the securable object associated with this `System.Security.AccessControl.ObjectSecurity` object.</returns>
  public Type AccessRightType { get; }

  /// <summary>Gets the `System.Type` of the object associated with the access rules of this `System.Security.AccessControl.ObjectSecurity` object. The `System.Type` object must be an object that can be cast as a `System.Security.Principal.SecurityIdentifier` object.</summary>
  /// <returns>The type of the object associated with the access rules of this `System.Security.AccessControl.ObjectSecurity` object.</returns>
  public Type AccessRuleType { get; }

  /// <summary>Gets a Boolean value that specifies whether the access rules associated with this `System.Security.AccessControl.ObjectSecurity` object are in canonical order.</summary>
  /// <returns>`true` if the access rules are in canonical order; otherwise, `false`.</returns>
  public bool AreAccessRulesCanonical { get; }

  /// <summary>Gets a Boolean value that specifies whether the Discretionary Access Control List (DACL) associated with this `System.Security.AccessControl.ObjectSecurity` object is protected.</summary>
  /// <returns>`true` if the DACL is protected; otherwise, `false`.</returns>
  public bool AreAccessRulesProtected { get; }

  /// <summary>Gets a Boolean value that specifies whether the audit rules associated with this `System.Security.AccessControl.ObjectSecurity` object are in canonical order.</summary>
  /// <returns>`true` if the audit rules are in canonical order; otherwise, `false`.</returns>
  public bool AreAuditRulesCanonical { get; }

  /// <summary>Gets a Boolean value that specifies whether the System Access Control List (SACL) associated with this `System.Security.AccessControl.ObjectSecurity` object is protected.</summary>
  /// <returns>`true` if the SACL is protected; otherwise, `false`.</returns>
  public bool AreAuditRulesProtected { get; }

  /// <summary>Gets the `System.Type` object associated with the audit rules of this `System.Security.AccessControl.ObjectSecurity` object. The `System.Type` object must be an object that can be cast as a `System.Security.Principal.SecurityIdentifier` object.</summary>
  /// <returns>The type of the object associated with the audit rules of this `System.Security.AccessControl.ObjectSecurity` object.</returns>
  public Type AuditRuleType { get; }

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.AccessRule` class with the specified values.</summary>
  /// <param name="identityReference">The identity to which the access rule applies. It must be an object that can be cast as a `System.Security.Principal.SecurityIdentifier`.</param>
  /// <param name="accessMask">The access mask of this rule. The access mask is a 32-bit collection of anonymous bits, the meaning of which is defined by the individual integrators.</param>
  /// <param name="isInherited">true if this rule is inherited from a parent container.</param>
  /// <param name="inheritanceFlags">Specifies the inheritance properties of the access rule.</param>
  /// <param name="propagationFlags">Specifies whether inherited access rules are automatically propagated. The propagation flags are ignored if `inheritanceFlags` is set to `System.Security.AccessControl.InheritanceFlags.None`.</param>
  /// <param name="type">Specifies the valid access control type.</param>
  /// <returns>The `System.Security.AccessControl.AccessRule` object that this method creates.</returns>
  public AccessRule AccessRuleFactory(IdentityReference identityReference, int accessMask, bool isInherited, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AccessControlType type);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.AuditRule` class with the specified values.</summary>
  /// <param name="identityReference">The identity to which the audit rule applies. It must be an object that can be cast as a `System.Security.Principal.SecurityIdentifier`.</param>
  /// <param name="accessMask">The access mask of this rule. The access mask is a 32-bit collection of anonymous bits, the meaning of which is defined by the individual integrators.</param>
  /// <param name="isInherited">`true` if this rule is inherited from a parent container.</param>
  /// <param name="inheritanceFlags">Specifies the inheritance properties of the audit rule.</param>
  /// <param name="propagationFlags">Specifies whether inherited audit rules are automatically propagated. The propagation flags are ignored if `inheritanceFlags` is set to `System.Security.AccessControl.InheritanceFlags.None`.</param>
  /// <param name="flags">Specifies the conditions for which the rule is audited.</param>
  /// <returns>The `System.Security.AccessControl.AuditRule` object that this method creates.</returns>
  public AuditRule AuditRuleFactory(IdentityReference identityReference, int accessMask, bool isInherited, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AuditFlags flags);

  /// <summary>Gets the primary group associated with the specified owner.</summary>
  /// <param name="targetType">The owner for which to get the primary group.</param>
  /// <returns>The primary group associated with the specified owner.</returns>
  public IdentityReference GetGroup(Type targetType);

  /// <summary>Gets the owner associated with the specified primary group.</summary>
  /// <param name="targetType">The primary group for which to get the owner.</param>
  /// <exception cref="T:System.ArgumentNullException">`targetType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`targetType` is not an `System.Security.Principal.IdentityReference` type.</exception>
  /// <exception cref="T:System.Security.Principal.IdentityNotMappedException">Some or all identity references could not be translated.</exception>
  /// <exception cref="T:System.SystemException">A Win32 error code was returned.</exception>
  /// <returns>The owner associated with the specified group.</returns>
  public IdentityReference GetOwner(Type targetType);

  /// <summary>Returns an array of byte values that represents the security descriptor information for this `System.Security.AccessControl.ObjectSecurity` object.</summary>
  /// <returns>An array of byte values that represents the security descriptor for this `System.Security.AccessControl.ObjectSecurity` object. This method returns `null` if there is no security information in this `System.Security.AccessControl.ObjectSecurity` object.</returns>
  public byte[] GetSecurityDescriptorBinaryForm();

  /// <summary>Returns the Security Descriptor Definition Language (SDDL) representation of the specified sections of the security descriptor associated with this `System.Security.AccessControl.ObjectSecurity` object.</summary>
  /// <param name="includeSections">Specifies which sections (access rules, audit rules, primary group, owner) of the security descriptor to get.</param>
  /// <returns>The SDDL representation of the specified sections of the security descriptor associated with this `System.Security.AccessControl.ObjectSecurity` object.</returns>
  public string GetSecurityDescriptorSddlForm(AccessControlSections includeSections);

  /// <summary>Returns a Boolean value that specifies whether the security descriptor associated with this `System.Security.AccessControl.ObjectSecurity` object can be converted to the Security Descriptor Definition Language (SDDL) format.</summary>
  /// <returns>`true` if the security descriptor associated with this `System.Security.AccessControl.ObjectSecurity` object can be converted to the Security Descriptor Definition Language (SDDL) format; otherwise, `false`.</returns>
  public static bool IsSddlConversionSupported();

  /// <summary>Applies the specified modification to the Discretionary Access Control List (DACL) associated with this `System.Security.AccessControl.ObjectSecurity` object.</summary>
  /// <param name="modification">The modification to apply to the DACL.</param>
  /// <param name="rule">The access rule to modify.</param>
  /// <param name="modified">`true` if the DACL is actually modified; otherwise, `false`.</param>
  /// <returns>`true` if the DACL is successfully modified; otherwise, `false`.</returns>
  public bool ModifyAccessRule(AccessControlModification modification, AccessRule rule, out bool modified);

  /// <summary>Applies the specified modification to the System Access Control List (SACL) associated with this `System.Security.AccessControl.ObjectSecurity` object.</summary>
  /// <param name="modification">The modification to apply to the SACL.</param>
  /// <param name="rule">The audit rule to modify.</param>
  /// <param name="modified">`true` if the SACL is successfully modified; otherwise, `false`.</param>
  /// <returns>`true` if the SACL is successfully modified; otherwise, `false`.</returns>
  public bool ModifyAuditRule(AccessControlModification modification, AuditRule rule, out bool modified);

  /// <summary>Removes all access rules associated with the specified `System.Security.Principal.IdentityReference`.</summary>
  /// <param name="identity">The `System.Security.Principal.IdentityReference` for which to remove all access rules.</param>
  /// <exception cref="T:System.InvalidOperationException">All access rules are not in canonical order.</exception>
  public void PurgeAccessRules(IdentityReference identity);

  /// <summary>Removes all audit rules associated with the specified `System.Security.Principal.IdentityReference`.</summary>
  /// <param name="identity">The `System.Security.Principal.IdentityReference` for which to remove all audit rules.</param>
  /// <exception cref="T:System.InvalidOperationException">All audit rules are not in canonical order.</exception>
  public void PurgeAuditRules(IdentityReference identity);

  /// <summary>Sets or removes protection of the access rules associated with this `System.Security.AccessControl.ObjectSecurity` object. Protected access rules cannot be modified by parent objects through inheritance.</summary>
  /// <param name="isProtected">`true` to protect the access rules associated with this `System.Security.AccessControl.ObjectSecurity` object from inheritance; `false` to allow inheritance.</param>
  /// <param name="preserveInheritance">`true` to preserve inherited access rules; `false` to remove inherited access rules. This parameter is ignored if `isProtected` is `false`.</param>
  /// <exception cref="T:System.InvalidOperationException">This method attempts to remove inherited rules from a non-canonical Discretionary Access Control List (DACL).</exception>
  public void SetAccessRuleProtection(bool isProtected, bool preserveInheritance);

  /// <summary>Sets or removes protection of the audit rules associated with this `System.Security.AccessControl.ObjectSecurity` object. Protected audit rules cannot be modified by parent objects through inheritance.</summary>
  /// <param name="isProtected">`true` to protect the audit rules associated with this `System.Security.AccessControl.ObjectSecurity` object from inheritance; `false` to allow inheritance.</param>
  /// <param name="preserveInheritance">`true` to preserve inherited audit rules; `false` to remove inherited audit rules. This parameter is ignored if `isProtected` is `false`.</param>
  /// <exception cref="T:System.InvalidOperationException">This method attempts to remove inherited rules from a non-canonical System Access Control List (SACL).</exception>
  public void SetAuditRuleProtection(bool isProtected, bool preserveInheritance);

  /// <summary>Sets the primary group for the security descriptor associated with this `System.Security.AccessControl.ObjectSecurity` object.</summary>
  /// <param name="identity">The primary group to set.</param>
  public void SetGroup(IdentityReference identity);

  /// <summary>Sets the owner for the security descriptor associated with this `System.Security.AccessControl.ObjectSecurity` object.</summary>
  /// <param name="identity">The owner to set.</param>
  public void SetOwner(IdentityReference identity);

  /// <summary>Sets the security descriptor for this `System.Security.AccessControl.ObjectSecurity` object from the specified array of byte values.</summary>
  /// <param name="binaryForm">The array of bytes from which to set the security descriptor.</param>
  public void SetSecurityDescriptorBinaryForm(byte[] binaryForm);

  /// <summary>Sets the specified sections of the security descriptor for this `System.Security.AccessControl.ObjectSecurity` object from the specified array of byte values.</summary>
  /// <param name="binaryForm">The array of bytes from which to set the security descriptor.</param>
  /// <param name="includeSections">The sections (access rules, audit rules, owner, primary group) of the security descriptor to set.</param>
  public void SetSecurityDescriptorBinaryForm(byte[] binaryForm, AccessControlSections includeSections);

  /// <summary>Sets the security descriptor for this `System.Security.AccessControl.ObjectSecurity` object from the specified Security Descriptor Definition Language (SDDL) string.</summary>
  /// <param name="sddlForm">The SDDL string from which to set the security descriptor.</param>
  public void SetSecurityDescriptorSddlForm(string sddlForm);

  /// <summary>Sets the specified sections of the security descriptor for this `System.Security.AccessControl.ObjectSecurity` object from the specified Security Descriptor Definition Language (SDDL) string.</summary>
  /// <param name="sddlForm">The SDDL string from which to set the security descriptor.</param>
  /// <param name="includeSections">The sections (access rules, audit rules, owner, primary group) of the security descriptor to set.</param>
  public void SetSecurityDescriptorSddlForm(string sddlForm, AccessControlSections includeSections);
}
