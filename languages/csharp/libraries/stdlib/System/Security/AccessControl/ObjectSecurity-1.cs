using System.Security.AccessControl;

/// <summary>Provides the ability to control access to objects without direct manipulation of Access Control Lists (ACLs); also grants the ability to type-cast access rights.</summary>
public class ObjectSecurity<T> : NativeObjectSecurity {

  /// <summary>Gets the Type of the securable object associated with this ObjectSecurity`1 object.</summary>
  /// <returns>The type of the securable object associated with the current instance.</returns>
  public Type AccessRightType { get; }

  /// <summary>Gets the Type of the object associated with the access rules of this ObjectSecurity`1 object.</summary>
  /// <returns>The Type of the object associated with the access rules of the current instance.</returns>
  public Type AccessRuleType { get; }

  /// <summary>Gets the Type object associated with the audit rules of this ObjectSecurity`1 object.</summary>
  /// <returns>The Type object associated with the audit rules of the current instance.</returns>
  public Type AuditRuleType { get; }

  /// <summary>Initializes a new instance of the ObjectAccessRule class that represents a new access control rule for the associated security object.</summary>
  /// <param name="identityReference">Represents a user account.</param>
  /// <param name="accessMask">The access type.</param>
  /// <param name="isInherited">`true` if the access rule is inherited; otherwise, `false`.</param>
  /// <param name="inheritanceFlags">Specifies how to propagate access masks to child objects.</param>
  /// <param name="propagationFlags">Specifies how to propagate Access Control Entries (ACEs) to child objects.</param>
  /// <param name="type">Specifies whether access is allowed or denied.</param>
  /// <returns>Represents a new access control rule for the specified user, with the specified access rights, access control, and flags.</returns>
  public AccessRule AccessRuleFactory(IdentityReference identityReference, int accessMask, bool isInherited, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AccessControlType type);

  /// <summary>Adds the specified access rule to the Discretionary Access Control List (DACL) associated with this ObjectSecurity`1 object.</summary>
  /// <param name="rule">The rule to add.</param>
  public void AddAccessRule(AccessRule<T> rule);

  /// <summary>Adds the specified audit rule to the System Access Control List (SACL) associated with this ObjectSecurity`1 object.</summary>
  /// <param name="rule">The audit rule to add.</param>
  public void AddAuditRule(AuditRule<T> rule);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.AuditRule` class representing the specified audit rule for the specified user.</summary>
  /// <param name="identityReference">Represents a user account.</param>
  /// <param name="accessMask">An integer that specifies an access type.</param>
  /// <param name="isInherited">`true` if the access rule is inherited; otherwise, `false`.</param>
  /// <param name="inheritanceFlags">Specifies how to propagate access masks to child objects.</param>
  /// <param name="propagationFlags">Specifies how to propagate Access Control Entries (ACEs) to child objects.</param>
  /// <param name="flags">Describes the type of auditing to perform.</param>
  /// <returns>The specified audit rule for the specified user.</returns>
  public AuditRule AuditRuleFactory(IdentityReference identityReference, int accessMask, bool isInherited, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AuditFlags flags);

  /// <summary>Removes access rules that contain the same security identifier and access mask as the specified access rule from the Discretionary Access Control List (DACL) associated with this ObjectSecurity`1 object.</summary>
  /// <param name="rule">The rule to remove.</param>
  /// <returns>`true` if the access rule was successfully removed; otherwise, `false`.</returns>
  public bool RemoveAccessRule(AccessRule<T> rule);

  /// <summary>Removes all access rules that have the same security identifier as the specified access rule from the Discretionary Access Control List (DACL) associated with this ObjectSecurity`1 object.</summary>
  /// <param name="rule">The access rule to remove.</param>
  public void RemoveAccessRuleAll(AccessRule<T> rule);

  /// <summary>Removes all access rules that exactly match the specified access rule from the Discretionary Access Control List (DACL) associated with this ObjectSecurity`1 object.</summary>
  /// <param name="rule">The access rule to remove.</param>
  public void RemoveAccessRuleSpecific(AccessRule<T> rule);

  /// <summary>Removes audit rules that contain the same security identifier and access mask as the specified audit rule from the System Access Control List (SACL) associated with this ObjectSecurity`1 object.</summary>
  /// <param name="rule">The audit rule to remove.</param>
  /// <returns>`true` if the object was removed; otherwise, `false`.</returns>
  public bool RemoveAuditRule(AuditRule<T> rule);

  /// <summary>Removes all audit rules that have the same security identifier as the specified audit rule from the System Access Control List (SACL) associated with this ObjectSecurity`1 object.</summary>
  /// <param name="rule">The audit rule to remove.</param>
  public void RemoveAuditRuleAll(AuditRule<T> rule);

  /// <summary>Removes all audit rules that exactly match the specified audit rule from the System Access Control List (SACL) associated with this ObjectSecurity`1 object.</summary>
  /// <param name="rule">The audit rule to remove.</param>
  public void RemoveAuditRuleSpecific(AuditRule<T> rule);

  /// <summary>Removes all access rules in the Discretionary Access Control List (DACL) associated with this ObjectSecurity`1 object and then adds the specified access rule.</summary>
  /// <param name="rule">The access rule to reset.</param>
  public void ResetAccessRule(AccessRule<T> rule);

  /// <summary>Removes all access rules that contain the same security identifier and qualifier as the specified access rule in the Discretionary Access Control List (DACL) associated with this ObjectSecurity`1 object and then adds the specified access rule.</summary>
  /// <param name="rule">The access rule to set.</param>
  public void SetAccessRule(AccessRule<T> rule);

  /// <summary>Removes all audit rules that contain the same security identifier and qualifier as the specified audit rule in the System Access Control List (SACL) associated with this ObjectSecurity`1 object and then adds the specified audit rule.</summary>
  /// <param name="rule">The audit rule to set.</param>
  public void SetAuditRule(AuditRule<T> rule);
}
