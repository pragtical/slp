using System.Security.AccessControl;

/// <summary>Represents the access control and audit security for a file or directory.</summary>
public class FileSystemSecurity : NativeObjectSecurity {

  /// <summary>Gets the enumeration that the `System.Security.AccessControl.FileSystemSecurity` class uses to represent access rights.</summary>
  /// <returns>A `System.Type` object representing the `System.Security.AccessControl.FileSystemRights` enumeration.</returns>
  public Type AccessRightType { get; }

  /// <summary>Gets the enumeration that the `System.Security.AccessControl.FileSystemSecurity` class uses to represent access rules.</summary>
  /// <returns>A `System.Type` object representing the `System.Security.AccessControl.FileSystemAccessRule` class.</returns>
  public Type AccessRuleType { get; }

  /// <summary>Gets the type that the `System.Security.AccessControl.FileSystemSecurity` class uses to represent audit rules.</summary>
  /// <returns>A `System.Type` object representing the `System.Security.AccessControl.FileSystemAuditRule` class.</returns>
  public Type AuditRuleType { get; }

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.FileSystemAccessRule` class that represents a new access control rule for the specified user, with the specified access rights, access control, and flags.</summary>
  /// <param name="identityReference">An `System.Security.Principal.IdentityReference` object that represents a user account.</param>
  /// <param name="accessMask">An integer that specifies an access type.</param>
  /// <param name="isInherited">`true` if the access rule is inherited; otherwise, `false`.</param>
  /// <param name="inheritanceFlags">One of the `System.Security.AccessControl.InheritanceFlags` values that specifies how to propagate access masks to child objects.</param>
  /// <param name="propagationFlags">One of the `System.Security.AccessControl.PropagationFlags` values that specifies how to propagate Access Control Entries (ACEs) to child objects.</param>
  /// <param name="type">One of the `System.Security.AccessControl.AccessControlType` values that specifies whether access is allowed or denied.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `accessMask`, `inheritanceFlags`, `propagationFlags`, or `type` parameters specify an invalid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `identityReference` parameter is `null`. -or- The `accessMask` parameter is zero.</exception>
  /// <exception cref="T:System.ArgumentException">The `identityReference` parameter is neither of type `System.Security.Principal.SecurityIdentifier`, nor of a type such as `System.Security.Principal.NTAccount` that can be converted to type `System.Security.Principal.SecurityIdentifier`.</exception>
  /// <returns>A new `System.Security.AccessControl.FileSystemAccessRule` object that represents a new access control rule for the specified user, with the specified access rights, access control, and flags.</returns>
  public AccessRule AccessRuleFactory(IdentityReference identityReference, int accessMask, bool isInherited, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AccessControlType type);

  /// <summary>Adds the specified access control list (ACL) permission to the current file or directory.</summary>
  /// <param name="rule">A `System.Security.AccessControl.FileSystemAccessRule` object that represents an access control list (ACL) permission to add to a file or directory.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  public void AddAccessRule(FileSystemAccessRule rule);

  /// <summary>Adds the specified audit rule to the current file or directory.</summary>
  /// <param name="rule">A `System.Security.AccessControl.FileSystemAuditRule` object that represents an audit rule to add to a file or directory.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  public void AddAuditRule(FileSystemAuditRule rule);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.FileSystemAuditRule` class representing the specified audit rule for the specified user.</summary>
  /// <param name="identityReference">An `System.Security.Principal.IdentityReference` object that represents a user account.</param>
  /// <param name="accessMask">An integer that specifies an access type.</param>
  /// <param name="isInherited">`true` if the access rule is inherited; otherwise, `false`.</param>
  /// <param name="inheritanceFlags">One of the `System.Security.AccessControl.InheritanceFlags` values that specifies how to propagate access masks to child objects.</param>
  /// <param name="propagationFlags">One of the `System.Security.AccessControl.PropagationFlags` values that specifies how to propagate Access Control Entries (ACEs) to child objects.</param>
  /// <param name="flags">One of the `System.Security.AccessControl.AuditFlags` values that specifies the type of auditing to perform.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `accessMask`, `inheritanceFlags`, `propagationFlags`, or `flags` properties specify an invalid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `identityReference` property is `null`. -or- The `accessMask` property is zero.</exception>
  /// <exception cref="T:System.ArgumentException">The `identityReference` property is neither of type `System.Security.Principal.SecurityIdentifier`, nor of a type such as `System.Security.Principal.NTAccount` that can be converted to type `System.Security.Principal.SecurityIdentifier`.</exception>
  /// <returns>A new `System.Security.AccessControl.FileSystemAuditRule` object representing the specified audit rule for the specified user.</returns>
  public AuditRule AuditRuleFactory(IdentityReference identityReference, int accessMask, bool isInherited, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AuditFlags flags);

  /// <summary>Removes all matching allow or deny access control list (ACL) permissions from the current file or directory.</summary>
  /// <param name="rule">A `System.Security.AccessControl.FileSystemAccessRule` object that represents an access control list (ACL) permission to remove from a file or directory.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  /// <returns>`true` if the access rule was removed; otherwise, `false`.</returns>
  public bool RemoveAccessRule(FileSystemAccessRule rule);

  /// <summary>Removes all access control list (ACL) permissions for the specified user from the current file or directory.</summary>
  /// <param name="rule">A `System.Security.AccessControl.FileSystemAccessRule` object that specifies a user whose access control list (ACL) permissions should be removed from a file or directory.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  public void RemoveAccessRuleAll(FileSystemAccessRule rule);

  /// <summary>Removes a single matching allow or deny access control list (ACL) permission from the current file or directory.</summary>
  /// <param name="rule">A `System.Security.AccessControl.FileSystemAccessRule` object that specifies a user whose access control list (ACL) permissions should be removed from a file or directory.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  public void RemoveAccessRuleSpecific(FileSystemAccessRule rule);

  /// <summary>Removes all matching allow or deny audit rules from the current file or directory.</summary>
  /// <param name="rule">A `System.Security.AccessControl.FileSystemAuditRule` object that represents an audit rule to remove from a file or directory.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  /// <returns>`true` if the audit rule was removed; otherwise, `false`.</returns>
  public bool RemoveAuditRule(FileSystemAuditRule rule);

  /// <summary>Removes all audit rules for the specified user from the current file or directory.</summary>
  /// <param name="rule">A `System.Security.AccessControl.FileSystemAuditRule` object that specifies a user whose audit rules should be removed from a file or directory.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  public void RemoveAuditRuleAll(FileSystemAuditRule rule);

  /// <summary>Removes a single matching allow or deny audit rule from the current file or directory.</summary>
  /// <param name="rule">A `System.Security.AccessControl.FileSystemAuditRule` object that represents an audit rule to remove from a file or directory.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  public void RemoveAuditRuleSpecific(FileSystemAuditRule rule);

  /// <summary>Adds the specified access control list (ACL) permission to the current file or directory and removes all matching ACL permissions.</summary>
  /// <param name="rule">A `System.Security.AccessControl.FileSystemAccessRule` object that represents an access control list (ACL) permission to add to a file or directory.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  public void ResetAccessRule(FileSystemAccessRule rule);

  /// <summary>Sets the specified access control list (ACL) permission for the current file or directory.</summary>
  /// <param name="rule">A `System.Security.AccessControl.FileSystemAccessRule` object that represents an access control list (ACL) permission to set for a file or directory.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  public void SetAccessRule(FileSystemAccessRule rule);

  /// <summary>Sets the specified audit rule for the current file or directory.</summary>
  /// <param name="rule">A `System.Security.AccessControl.FileSystemAuditRule` object that represents an audit rule to set for a file or directory.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rule` parameter is `null`.</exception>
  public void SetAuditRule(FileSystemAuditRule rule);
}
