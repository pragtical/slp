using System.IO.Pipes;

/// <summary>Represents an abstraction of an access control entry (ACE) that defines an audit rule for a pipe.</summary>
public class PipeAuditRule : AuditRule {

  /// <summary>Gets the `System.IO.Pipes.PipeAccessRights` flags that are associated with the current `System.IO.Pipes.PipeAuditRule` object.</summary>
  /// <returns>A bitwise combination of the `System.IO.Pipes.PipeAccessRights` values.</returns>
  public PipeAccessRights PipeAccessRights { get; }

  /// <summary>Initializes a new instance of the `System.IO.Pipes.PipeAuditRule` class for a user account specified in a `System.Security.Principal.IdentityReference` object.</summary>
  /// <param name="identity">An `System.Security.Principal.IdentityReference` object that encapsulates a reference to a user account.</param>
  /// <param name="rights">One of the `System.IO.Pipes.PipeAccessRights` values that specifies the type of operation associated with the access rule.</param>
  /// <param name="flags">One of the `System.Security.AccessControl.AuditFlags` values that specifies when to perform auditing.</param>
  public PipeAuditRule(IdentityReference identity, PipeAccessRights rights, AuditFlags flags);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.PipeAuditRule` class for a named user account.</summary>
  /// <param name="identity">The name of the user account.</param>
  /// <param name="rights">One of the `System.IO.Pipes.PipeAccessRights` values that specifies the type of operation associated with the access rule.</param>
  /// <param name="flags">One of the `System.Security.AccessControl.AuditFlags` values that specifies when to perform auditing.</param>
  public PipeAuditRule(string identity, PipeAccessRights rights, AuditFlags flags);
}
