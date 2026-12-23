using System.Security.AccessControl;

/// <summary>Represents the Windows access control security for a named semaphore. This class cannot be inherited.</summary>
public class SemaphoreSecurity : NativeObjectSecurity {

  /// <summary>Gets the enumeration that the `System.Security.AccessControl.SemaphoreSecurity` class uses to represent access rights.</summary>
  /// <returns>A `System.Type` object representing the `System.Security.AccessControl.SemaphoreRights` enumeration.</returns>
  public Type AccessRightType { get; }

  /// <summary>Gets the type that the `System.Security.AccessControl.SemaphoreSecurity` class uses to represent access rules.</summary>
  /// <returns>A `System.Type` object representing the `System.Security.AccessControl.SemaphoreAccessRule` class.</returns>
  public Type AccessRuleType { get; }

  /// <summary>Gets the type that the `System.Security.AccessControl.SemaphoreSecurity` class uses to represent audit rules.</summary>
  /// <returns>A `System.Type` object representing the `System.Security.AccessControl.SemaphoreAuditRule` class.</returns>
  public Type AuditRuleType { get; }

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.SemaphoreSecurity` class with default values.</summary>
  public SemaphoreSecurity();

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.SemaphoreSecurity` class with the specified sections of the access control security rules from the system semaphore with the specified name.</summary>
  /// <param name="name">The name of the system semaphore whose access control security rules are to be retrieved.</param>
  /// <param name="includeSections">A combination of `System.Security.AccessControl.AccessControlSections` flags specifying the sections to retrieve.</param>
  public SemaphoreSecurity(string name, AccessControlSections includeSections);

  /// <summary>Creates a new access control rule for the specified user, with the specified access rights, access control, and flags.</summary>
  /// <param name="identityReference">An `System.Security.Principal.IdentityReference` that identifies the user or group the rule applies to.</param>
  /// <param name="accessMask">A bitwise combination of `System.Security.AccessControl.SemaphoreRights` values specifying the access rights to allow or deny, cast to an integer.</param>
  /// <param name="isInherited">Meaningless for named semaphores, because they have no hierarchy.</param>
  /// <param name="inheritanceFlags">Meaningless for named semaphores, because they have no hierarchy.</param>
  /// <param name="propagationFlags">Meaningless for named semaphores, because they have no hierarchy.</param>
  /// <param name="type">One of the `System.Security.AccessControl.AccessControlType` values specifying whether the rights are allowed or denied.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`accessMask`, `inheritanceFlags`, `propagationFlags`, or `type` specifies an invalid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`identityReference` is `null`. -or- `accessMask` is zero.</exception>
  /// <exception cref="T:System.ArgumentException">`identityReference` is neither of type `System.Security.Principal.SecurityIdentifier`, nor of a type such as `System.Security.Principal.NTAccount` that can be converted to type `System.Security.Principal.SecurityIdentifier`.</exception>
  /// <returns>A `System.Security.AccessControl.SemaphoreAccessRule` object representing the specified rights for the specified user.</returns>
  public AccessRule AccessRuleFactory(IdentityReference identityReference, int accessMask, bool isInherited, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AccessControlType type);

  /// <summary>Searches for a matching rule with which the new rule can be merged. If none are found, adds the new rule.</summary>
  /// <param name="rule">The access control rule to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`rule` is `null`.</exception>
  public void AddAccessRule(SemaphoreAccessRule rule);

  /// <summary>Searches for an audit rule with which the new rule can be merged. If none are found, adds the new rule.</summary>
  /// <param name="rule">The audit rule to add. The user specified by this rule determines the search.</param>
  public void AddAuditRule(SemaphoreAuditRule rule);

  /// <summary>Creates a new audit rule, specifying the user the rule applies to, the access rights to audit, and the outcome that triggers the audit rule.</summary>
  /// <param name="identityReference">An `System.Security.Principal.IdentityReference` that identifies the user or group the rule applies to.</param>
  /// <param name="accessMask">A bitwise combination of `System.Security.AccessControl.SemaphoreRights` values specifying the access rights to audit, cast to an integer.</param>
  /// <param name="isInherited">Meaningless for named wait handles, because they have no hierarchy.</param>
  /// <param name="inheritanceFlags">Meaningless for named wait handles, because they have no hierarchy.</param>
  /// <param name="propagationFlags">Meaningless for named wait handles, because they have no hierarchy.</param>
  /// <param name="flags">A bitwise combination of `System.Security.AccessControl.AuditFlags` values that specify whether to audit successful access, failed access, or both.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`accessMask`, `inheritanceFlags`, `propagationFlags`, or `flags` specifies an invalid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`identityReference` is `null`. -or- `accessMask` is zero.</exception>
  /// <exception cref="T:System.ArgumentException">`identityReference` is neither of type `System.Security.Principal.SecurityIdentifier`, nor of a type such as `System.Security.Principal.NTAccount` that can be converted to type `System.Security.Principal.SecurityIdentifier`.</exception>
  /// <returns>A `System.Security.AccessControl.SemaphoreAuditRule` object representing the specified audit rule for the specified user. The return type of the method is the base class, `System.Security.AccessControl.AuditRule`, but the return value can be cast safely to the derived class.</returns>
  public AuditRule AuditRuleFactory(IdentityReference identityReference, int accessMask, bool isInherited, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AuditFlags flags);

  /// <summary>Searches for an access control rule with the same user and `System.Security.AccessControl.AccessControlType` (allow or deny) as the specified rule, and with compatible inheritance and propagation flags; if such a rule is found, the rights contained in the specified access rule are removed from it.</summary>
  /// <param name="rule">A `System.Security.AccessControl.SemaphoreAccessRule` that specifies the user and `System.Security.AccessControl.AccessControlType` to search for, and a set of inheritance and propagation flags that a matching rule, if found, must be compatible with. Specifies the rights to remove from the compatible rule, if found.</param>
  /// <exception cref="T:System.ArgumentNullException">`rule` is `null`.</exception>
  /// <returns>`true` if a compatible rule is found; otherwise `false`.</returns>
  public bool RemoveAccessRule(SemaphoreAccessRule rule);

  /// <summary>Searches for all access control rules with the same user and `System.Security.AccessControl.AccessControlType` (allow or deny) as the specified rule and, if found, removes them.</summary>
  /// <param name="rule">A `System.Security.AccessControl.SemaphoreAccessRule` that specifies the user and `System.Security.AccessControl.AccessControlType` to search for. Any rights specified by this rule are ignored.</param>
  /// <exception cref="T:System.ArgumentNullException">`rule` is `null`.</exception>
  public void RemoveAccessRuleAll(SemaphoreAccessRule rule);

  /// <summary>Searches for an access control rule that exactly matches the specified rule and, if found, removes it.</summary>
  /// <param name="rule">The `System.Security.AccessControl.SemaphoreAccessRule` to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`rule` is `null`.</exception>
  public void RemoveAccessRuleSpecific(SemaphoreAccessRule rule);

  /// <summary>Searches for an audit control rule with the same user as the specified rule, and with compatible inheritance and propagation flags; if a compatible rule is found, the rights contained in the specified rule are removed from it.</summary>
  /// <param name="rule">A `System.Security.AccessControl.SemaphoreAuditRule` that specifies the user to search for, and a set of inheritance and propagation flags that a matching rule, if found, must be compatible with. Specifies the rights to remove from the compatible rule, if found.</param>
  /// <exception cref="T:System.ArgumentNullException">`rule` is `null`.</exception>
  /// <returns>`true` if a compatible rule is found; otherwise, `false`.</returns>
  public bool RemoveAuditRule(SemaphoreAuditRule rule);

  /// <summary>Searches for all audit rules with the same user as the specified rule and, if found, removes them.</summary>
  /// <param name="rule">A `System.Security.AccessControl.SemaphoreAuditRule` that specifies the user to search for. Any rights specified by this rule are ignored.</param>
  /// <exception cref="T:System.ArgumentNullException">`rule` is `null`.</exception>
  public void RemoveAuditRuleAll(SemaphoreAuditRule rule);

  /// <summary>Searches for an audit rule that exactly matches the specified rule and, if found, removes it.</summary>
  /// <param name="rule">The `System.Security.AccessControl.SemaphoreAuditRule` to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`rule` is `null`.</exception>
  public void RemoveAuditRuleSpecific(SemaphoreAuditRule rule);

  /// <summary>Removes all access control rules with the same user as the specified rule, regardless of `System.Security.AccessControl.AccessControlType`, and then adds the specified rule.</summary>
  /// <param name="rule">The `System.Security.AccessControl.SemaphoreAccessRule` to add. The user specified by this rule determines the rules to remove before this rule is added.</param>
  /// <exception cref="T:System.ArgumentNullException">`rule` is `null`.</exception>
  public void ResetAccessRule(SemaphoreAccessRule rule);

  /// <summary>Removes all access control rules with the same user and `System.Security.AccessControl.AccessControlType` (allow or deny) as the specified rule, and then adds the specified rule.</summary>
  /// <param name="rule">The `System.Security.AccessControl.SemaphoreAccessRule` to add. The user and `System.Security.AccessControl.AccessControlType` of this rule determine the rules to remove before this rule is added.</param>
  /// <exception cref="T:System.ArgumentNullException">`rule` is `null`.</exception>
  public void SetAccessRule(SemaphoreAccessRule rule);

  /// <summary>Removes all audit rules with the same user as the specified rule, regardless of the `System.Security.AccessControl.AuditFlags` value, and then adds the specified rule.</summary>
  /// <param name="rule">The `System.Security.AccessControl.SemaphoreAuditRule` to add. The user specified by this rule determines the rules to remove before this rule is added.</param>
  /// <exception cref="T:System.ArgumentNullException">`rule` is `null`.</exception>
  public void SetAuditRule(SemaphoreAuditRule rule);
}
