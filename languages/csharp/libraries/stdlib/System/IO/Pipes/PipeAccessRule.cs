using System.IO.Pipes;

/// <summary>Represents an abstraction of an access control entry (ACE) that defines an access rule for a pipe.</summary>
public class PipeAccessRule : AccessRule {

  /// <summary>Gets the `System.IO.Pipes.PipeAccessRights` flags that are associated with the current `System.IO.Pipes.PipeAccessRule` object.</summary>
  /// <returns>A bitwise combination of the `System.IO.Pipes.PipeAccessRights` values.</returns>
  public PipeAccessRights PipeAccessRights { get; }

  /// <summary>Initializes a new instance of the `System.IO.Pipes.PipeAccessRule` class with the specified identity, pipe access rights, and access control type.</summary>
  /// <param name="identity">An `System.Security.Principal.IdentityReference` object that encapsulates a reference to a user account.</param>
  /// <param name="rights">One of the `System.IO.Pipes.PipeAccessRights` values that specifies the type of operation associated with the access rule.</param>
  /// <param name="type">One of the `System.Security.AccessControl.AccessControlType` values that specifies whether to allow or deny the operation.</param>
  public PipeAccessRule(IdentityReference identity, PipeAccessRights rights, AccessControlType type);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.PipeAccessRule` class with the specified identity, pipe access rights, and access control type.</summary>
  /// <param name="identity">The name of the user account.</param>
  /// <param name="rights">One of the `System.IO.Pipes.PipeAccessRights` values that specifies the type of operation associated with the access rule.</param>
  /// <param name="type">One of the `System.Security.AccessControl.AccessControlType` values that specifies whether to allow or deny the operation.</param>
  public PipeAccessRule(string identity, PipeAccessRights rights, AccessControlType type);
}
