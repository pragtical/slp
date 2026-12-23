using System.Security.AccessControl;

/// <summary>Specifies the conditions for auditing attempts to access a securable object.</summary>
public enum AuditFlags {

  /// <summary>No access attempts are to be audited.</summary>
  None,

  /// <summary>Successful access attempts are to be audited.</summary>
  Success,

  /// <summary>Failed access attempts are to be audited.</summary>
  Failure,
}
