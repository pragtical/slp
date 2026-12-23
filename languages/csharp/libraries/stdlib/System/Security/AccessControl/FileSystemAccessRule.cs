using System.Security.AccessControl;

/// <summary>Represents an abstraction of an access control entry (ACE) that defines an access rule for a file or directory. This class cannot be inherited.</summary>
public class FileSystemAccessRule : AccessRule {

  /// <summary>Gets the `System.Security.AccessControl.FileSystemRights` flags associated with the current `System.Security.AccessControl.FileSystemAccessRule` object.</summary>
  /// <returns>The `System.Security.AccessControl.FileSystemRights` flags associated with the current `System.Security.AccessControl.FileSystemAccessRule` object.</returns>
  public FileSystemRights FileSystemRights { get; }

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.FileSystemAccessRule` class using a reference to a user account, a value that specifies the type of operation associated with the access rule, and a value that specifies whether to allow or deny the operation.</summary>
  /// <param name="identity">An `System.Security.Principal.IdentityReference` object that encapsulates a reference to a user account.</param>
  /// <param name="fileSystemRights">One of the `System.Security.AccessControl.FileSystemRights` values that specifies the type of operation associated with the access rule.</param>
  /// <param name="type">One of the `System.Security.AccessControl.AccessControlType` values that specifies whether to allow or deny the operation.</param>
  /// <exception cref="T:System.ArgumentException">The `identity` parameter is not an `System.Security.Principal.IdentityReference` object.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `identity` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">An incorrect enumeration was passed to the `type` parameter.</exception>
  public FileSystemAccessRule(IdentityReference identity, FileSystemRights fileSystemRights, AccessControlType type);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.FileSystemAccessRule` class using a reference to a user account, a value that specifies the type of operation associated with the access rule, a value that determines how rights are inherited, a value that determines how rights are propagated, and a value that specifies whether to allow or deny the operation.</summary>
  /// <param name="identity">An `System.Security.Principal.IdentityReference` object that encapsulates a reference to a user account.</param>
  /// <param name="fileSystemRights">One of the `System.Security.AccessControl.FileSystemRights` values that specifies the type of operation associated with the access rule.</param>
  /// <param name="inheritanceFlags">One of the `System.Security.AccessControl.InheritanceFlags` values that specifies how access masks are propagated to child objects.</param>
  /// <param name="propagationFlags">One of the `System.Security.AccessControl.PropagationFlags` values that specifies how Access Control Entries (ACEs) are propagated to child objects.</param>
  /// <param name="type">One of the `System.Security.AccessControl.AccessControlType` values that specifies whether to allow or deny the operation.</param>
  /// <exception cref="T:System.ArgumentException">The `identity` parameter is not an `System.Security.Principal.IdentityReference` object.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `identity` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">An incorrect enumeration was passed to the `type` parameter. -or- An incorrect enumeration was passed to the `inheritanceFlags` parameter. -or- An incorrect enumeration was passed to the `propagationFlags` parameter.</exception>
  public FileSystemAccessRule(IdentityReference identity, FileSystemRights fileSystemRights, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AccessControlType type);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.FileSystemAccessRule` class using the name of a user account, a value that specifies the type of operation associated with the access rule, and a value that describes whether to allow or deny the operation.</summary>
  /// <param name="identity">The name of a user account.</param>
  /// <param name="fileSystemRights">One of the `System.Security.AccessControl.FileSystemRights` values that specifies the type of operation associated with the access rule.</param>
  /// <param name="type">One of the `System.Security.AccessControl.AccessControlType` values that specifies whether to allow or deny the operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `identity` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">An incorrect enumeration was passed to the `type` parameter.</exception>
  public FileSystemAccessRule(string identity, FileSystemRights fileSystemRights, AccessControlType type);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.FileSystemAccessRule` class using the name of a user account, a value that specifies the type of operation associated with the access rule, a value that determines how rights are inherited, a value that determines how rights are propagated, and a value that specifies whether to allow or deny the operation.</summary>
  /// <param name="identity">The name of a user account.</param>
  /// <param name="fileSystemRights">One of the `System.Security.AccessControl.FileSystemRights` values that specifies the type of operation associated with the access rule.</param>
  /// <param name="inheritanceFlags">One of the `System.Security.AccessControl.InheritanceFlags` values that specifies how access masks are propagated to child objects.</param>
  /// <param name="propagationFlags">One of the `System.Security.AccessControl.PropagationFlags` values that specifies how Access Control Entries (ACEs) are propagated to child objects.</param>
  /// <param name="type">One of the `System.Security.AccessControl.AccessControlType` values that specifies whether to allow or deny the operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `identity` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">An incorrect enumeration was passed to the `type` parameter. -or- An incorrect enumeration was passed to the `inheritanceFlags` parameter. -or- An incorrect enumeration was passed to the `propagationFlags` parameter.</exception>
  public FileSystemAccessRule(string identity, FileSystemRights fileSystemRights, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AccessControlType type);
}
