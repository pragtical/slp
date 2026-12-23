using System.Security.AccessControl;

/// <summary>Represents an abstraction of an access control entry (ACE) that defines an audit rule for a file or directory. This class cannot be inherited.</summary>
public class FileSystemAuditRule : AuditRule {

  /// <summary>Gets the `System.Security.AccessControl.FileSystemRights` flags associated with the current `System.Security.AccessControl.FileSystemAuditRule` object.</summary>
  /// <returns>The `System.Security.AccessControl.FileSystemRights` flags associated with the current `System.Security.AccessControl.FileSystemAuditRule` object.</returns>
  public FileSystemRights FileSystemRights { get; }

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.FileSystemAuditRule` class using a reference to a user account, a value that specifies the type of operation associated with the audit rule, and a value that specifies when to perform auditing.</summary>
  /// <param name="identity">An `System.Security.Principal.IdentityReference` object that encapsulates a reference to a user account.</param>
  /// <param name="fileSystemRights">One of the `System.Security.AccessControl.FileSystemRights` values that specifies the type of operation associated with the audit rule.</param>
  /// <param name="flags">One of the `System.Security.AccessControl.AuditFlags` values that specifies when to perform auditing.</param>
  /// <exception cref="T:System.ArgumentException">The `identity` parameter is not an `System.Security.Principal.IdentityReference` object.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `identity` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">An incorrect enumeration was passed to the `flags` parameter. -or- The `System.Security.AccessControl.AuditFlags.None` value was passed to the `flags` parameter.</exception>
  public FileSystemAuditRule(IdentityReference identity, FileSystemRights fileSystemRights, AuditFlags flags);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.FileSystemAuditRule` class using the name of a reference to a user account, a value that specifies the type of operation associated with the audit rule, a value that determines how rights are inherited, a value that determines how rights are propagated, and a value that specifies when to perform auditing.</summary>
  /// <param name="identity">An `System.Security.Principal.IdentityReference` object that encapsulates a reference to a user account.</param>
  /// <param name="fileSystemRights">One of the `System.Security.AccessControl.FileSystemRights` values that specifies the type of operation associated with the audit rule.</param>
  /// <param name="inheritanceFlags">One of the `System.Security.AccessControl.InheritanceFlags` values that specifies how access masks are propagated to child objects.</param>
  /// <param name="propagationFlags">One of the `System.Security.AccessControl.PropagationFlags` values that specifies how Access Control Entries (ACEs) are propagated to child objects.</param>
  /// <param name="flags">One of the `System.Security.AccessControl.AuditFlags` values that specifies when to perform auditing.</param>
  /// <exception cref="T:System.ArgumentException">The `identity` parameter is not an `System.Security.Principal.IdentityReference` object.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `identity` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">An incorrect enumeration was passed to the `flags` parameter. -or- The `System.Security.AccessControl.AuditFlags.None` value was passed to the `flags` parameter.</exception>
  public FileSystemAuditRule(IdentityReference identity, FileSystemRights fileSystemRights, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AuditFlags flags);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.FileSystemAuditRule` class using a user account name, a value that specifies the type of operation associated with the audit rule, and a value that specifies when to perform auditing.</summary>
  /// <param name="identity">The name of a user account.</param>
  /// <param name="fileSystemRights">One of the `System.Security.AccessControl.FileSystemRights` values that specifies the type of operation associated with the audit rule.</param>
  /// <param name="flags">One of the `System.Security.AccessControl.AuditFlags` values that specifies when to perform auditing.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">An incorrect enumeration was passed to the `flags` parameter. -or- The `System.Security.AccessControl.AuditFlags.None` value was passed to the `flags` parameter.</exception>
  public FileSystemAuditRule(string identity, FileSystemRights fileSystemRights, AuditFlags flags);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.FileSystemAuditRule` class using the name of a user account, a value that specifies the type of operation associated with the audit rule, a value that determines how rights are inherited, a value that determines how rights are propagated, and a value that specifies when to perform auditing.</summary>
  /// <param name="identity">The name of a user account.</param>
  /// <param name="fileSystemRights">One of the `System.Security.AccessControl.FileSystemRights` values that specifies the type of operation associated with the audit rule.</param>
  /// <param name="inheritanceFlags">One of the `System.Security.AccessControl.InheritanceFlags` values that specifies how access masks are propagated to child objects.</param>
  /// <param name="propagationFlags">One of the `System.Security.AccessControl.PropagationFlags` values that specifies how Access Control Entries (ACEs) are propagated to child objects.</param>
  /// <param name="flags">One of the `System.Security.AccessControl.AuditFlags` values that specifies when to perform auditing.</param>
  public FileSystemAuditRule(string identity, FileSystemRights fileSystemRights, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AuditFlags flags);
}
