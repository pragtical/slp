using System.IO.Pipes;

/// <summary>Represents the access control and audit security for a pipe.</summary>
public class PipeSecurity : NativeObjectSecurity {

  /// <summary>Gets the `System.Type` of the securable object that is associated with the current `System.IO.Pipes.PipeSecurity` object.</summary>
  /// <returns>The type of the securable object that is associated with the current `System.IO.Pipes.PipeSecurity` object.</returns>
  public Type AccessRightType { get; }

  /// <summary>Gets the `System.Type` of the object that is associated with the access rules of the current `System.IO.Pipes.PipeSecurity` object.</summary>
  /// <returns>The type of the object that is associated with the access rules of the current `System.IO.Pipes.PipeSecurity` object.</returns>
  public Type AccessRuleType { get; }

  /// <summary>Gets the `System.Type` object associated with the audit rules of the current `System.IO.Pipes.PipeSecurity` object.</summary>
  /// <returns>The type of the object that is associated with the audit rules of the current `System.IO.Pipes.PipeSecurity` object.</returns>
  public Type AuditRuleType { get; }

  /// <summary>Initializes a new instance of the `System.IO.Pipes.PipeSecurity` class.</summary>
  public PipeSecurity();

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.AccessRule` class with the specified values.</summary>
  /// <param name="identityReference">The identity that the access rule applies to. It must be an object that can be cast as a `System.Security.Principal.SecurityIdentifier` object.</param>
  /// <param name="accessMask">The access mask of this rule. The access mask is a 32-bit collection of anonymous bits, the meaning of which is defined by the individual integrators.</param>
  /// <param name="isInherited">`true` if this rule is inherited from a parent container; otherwise, `false`.</param>
  /// <param name="inheritanceFlags">One of the `System.Security.AccessControl.InheritanceFlags` values that specifies the inheritance properties of the access rule.</param>
  /// <param name="propagationFlags">One of the `System.Security.AccessControl.PropagationFlags` values that specifies whether inherited access rules are automatically propagated. The propagation flags are ignored if `inheritanceFlags` is set to `System.Security.AccessControl.InheritanceFlags.None`.</param>
  /// <param name="type">Specifies the valid access control type.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`accessMask`, `inheritanceFlags`, `propagationFlags`, or `type` specifies an invalid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`identityReference` is `null`. -or- `accessMask` is zero.</exception>
  /// <exception cref="T:System.ArgumentException">`identityReference` is neither of type `System.Security.Principal.SecurityIdentifier` nor of a type, such as `System.Security.Principal.NTAccount`, that can be converted to type `System.Security.Principal.SecurityIdentifier`.</exception>
  /// <returns>The `System.Security.AccessControl.AccessRule` object that this method creates.</returns>
  public AccessRule AccessRuleFactory(IdentityReference identityReference, int accessMask, bool isInherited, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AccessControlType type);

  /// <summary>Adds an access rule to the Discretionary Access Control List (DACL) that is associated with the current `System.IO.Pipes.PipeSecurity` object.</summary>
  /// <param name="rule">The access rule to add.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  public void AddAccessRule(PipeAccessRule rule);

  /// <summary>Adds an audit rule to the System Access Control List (SACL) that is associated with the current `System.IO.Pipes.PipeSecurity` object.</summary>
  /// <param name="rule">The audit rule to add.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  public void AddAuditRule(PipeAuditRule rule);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.AuditRule` class with the specified values.</summary>
  /// <param name="identityReference">The identity that the access rule applies to. It must be an object that can be cast as a `System.Security.Principal.SecurityIdentifier` object.</param>
  /// <param name="accessMask">The access mask of this rule. The access mask is a 32-bit collection of anonymous bits, the meaning of which is defined by the individual integrators.</param>
  /// <param name="isInherited">`true` if this rule is inherited from a parent container; otherwise, false.</param>
  /// <param name="inheritanceFlags">One of the `System.Security.AccessControl.InheritanceFlags` values that specifies the inheritance properties of the access rule.</param>
  /// <param name="propagationFlags">One of the `System.Security.AccessControl.PropagationFlags` values that specifies whether inherited access rules are automatically propagated. The propagation flags are ignored if `inheritanceFlags` is set to `System.Security.AccessControl.InheritanceFlags.None`.</param>
  /// <param name="flags">One of the `System.Security.AccessControl.AuditFlags` values that specifies the valid access control type.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `accessMask`, `inheritanceFlags`, `propagationFlags`, or `flags` properties specify an invalid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `identityReference` property is `null`. -or- The `accessMask` property is zero.</exception>
  /// <exception cref="T:System.ArgumentException">The `identityReference` property is neither of type `System.Security.Principal.SecurityIdentifier` nor of a type, such as `System.Security.Principal.NTAccount`, that can be converted to type `System.Security.Principal.SecurityIdentifier`.</exception>
  /// <returns>The `System.Security.AccessControl.AuditRule` object that this method creates.</returns>
  public AuditRule AuditRuleFactory(IdentityReference identityReference, int accessMask, bool isInherited, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AuditFlags flags);

  /// <summary>Removes an access rule from the Discretionary Access Control List (DACL) that is associated with the current `System.IO.Pipes.PipeSecurity` object.</summary>
  /// <param name="rule">The access rule to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  /// <returns>`true` if the operation is successful; otherwise, `false`.</returns>
  public bool RemoveAccessRule(PipeAccessRule rule);

  /// <summary>Removes the specified access rule from the Discretionary Access Control List (DACL) that is associated with the current `System.IO.Pipes.PipeSecurity` object.</summary>
  /// <param name="rule">The access rule to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  public void RemoveAccessRuleSpecific(PipeAccessRule rule);

  /// <summary>Removes an audit rule from the System Access Control List (SACL) that is associated with the current `System.IO.Pipes.PipeSecurity` object.</summary>
  /// <param name="rule">The audit rule to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  /// <returns>`true` if the audit rule was removed; otherwise, `false`.</returns>
  public bool RemoveAuditRule(PipeAuditRule rule);

  /// <summary>Removes all audit rules that have the same security identifier as the specified audit rule from the System Access Control List (SACL) that is associated with the current `System.IO.Pipes.PipeSecurity` object.</summary>
  /// <param name="rule">The audit rule to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  public void RemoveAuditRuleAll(PipeAuditRule rule);

  /// <summary>Removes the specified audit rule from the System Access Control List (SACL) that is associated with the current `System.IO.Pipes.PipeSecurity` object.</summary>
  /// <param name="rule">The audit rule to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  public void RemoveAuditRuleSpecific(PipeAuditRule rule);

  /// <summary>Removes all access rules in the Discretionary Access Control List (DACL) that is associated with the current `System.IO.Pipes.PipeSecurity` object and then adds the specified access rule.</summary>
  /// <param name="rule">The access rule to add.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  public void ResetAccessRule(PipeAccessRule rule);

  /// <summary>Sets an access rule in the Discretionary Access Control List (DACL) that is associated with the current `System.IO.Pipes.PipeSecurity` object.</summary>
  /// <param name="rule">The rule to set.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  public void SetAccessRule(PipeAccessRule rule);

  /// <summary>Sets an audit rule in the System Access Control List (SACL) that is associated with the current `System.IO.Pipes.PipeSecurity` object.</summary>
  /// <param name="rule">The rule to set.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  public void SetAuditRule(PipeAuditRule rule);
}
