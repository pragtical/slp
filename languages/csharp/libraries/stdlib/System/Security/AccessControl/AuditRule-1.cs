using System.Security.AccessControl;

/// <summary>Represents a combination of a user's identity and an access mask.</summary>
public class AuditRule<T> : AuditRule {

  /// <summary>Gets the rights of the audit rule.</summary>
  /// <returns>The rights of the audit rule.</returns>
  public T Rights { get; }

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.AuditRule` class by using the specified values.</summary>
  /// <param name="identity">The identity to which this audit rule applies.</param>
  /// <param name="rights">The rights of the audit rule.</param>
  /// <param name="flags">The conditions for which the rule is audited.</param>
  public AuditRule(IdentityReference identity, T rights, AuditFlags flags);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.AuditRule` class by using the specified values.</summary>
  /// <param name="identity">The identity to which the audit rule applies.</param>
  /// <param name="rights">The rights of the audit rule.</param>
  /// <param name="inheritanceFlags">The inheritance properties of the audit rule.</param>
  /// <param name="propagationFlags">Whether inherited audit rules are automatically propagated.</param>
  /// <param name="flags">The conditions for which the rule is audited.</param>
  public AuditRule(IdentityReference identity, T rights, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AuditFlags flags);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.AuditRule` class by using the specified values.</summary>
  /// <param name="identity">The identity to which the audit rule applies.</param>
  /// <param name="rights">The rights of the audit rule.</param>
  /// <param name="flags">The properties of the audit rule.</param>
  public AuditRule(string identity, T rights, AuditFlags flags);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.AuditRule` class by using the specified values.</summary>
  /// <param name="identity">The identity to which the audit rule applies.</param>
  /// <param name="rights">The rights of the audit rule.</param>
  /// <param name="inheritanceFlags">The inheritance properties of the audit rule.</param>
  /// <param name="propagationFlags">Whether inherited audit rules are automatically propagated.</param>
  /// <param name="flags">The conditions for which the rule is audited.</param>
  public AuditRule(string identity, T rights, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AuditFlags flags);
}
