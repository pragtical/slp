using System.Security.AccessControl;

/// <summary>Represents a combination of a user's identity and an access mask. An `System.Security.AccessControl.AuditRule` object also contains information about how the rule is inherited by child objects, how that inheritance is propagated, and for what conditions it is audited.</summary>
public class AuditRule : AuthorizationRule {

  /// <summary>Gets the audit flags for this audit rule.</summary>
  /// <returns>A bitwise combination of the enumeration values. This combination specifies the audit conditions for this audit rule.</returns>
  public AuditFlags AuditFlags { get; }
}
