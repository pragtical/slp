using System.Security.AccessControl;

/// <summary>Specifies the inheritance and auditing behavior of an access control entry (ACE).</summary>
public enum AceFlags {

  /// <summary>No ACE flags are set.</summary>
  None,

  /// <summary>The access mask is propagated onto child leaf objects.</summary>
  ObjectInherit,

  /// <summary>The access mask is propagated to child container objects.</summary>
  ContainerInherit,

  /// <summary>The access checks do not apply to the object; they only apply to its children.</summary>
  NoPropagateInherit,

  /// <summary>The access mask is propagated only to child objects. This includes both container and leaf child objects.</summary>
  InheritOnly,

  /// <summary>A logical `OR` of `System.Security.AccessControl.AceFlags.ObjectInherit`, `System.Security.AccessControl.AceFlags.ContainerInherit`, `System.Security.AccessControl.AceFlags.NoPropagateInherit`, and `System.Security.AccessControl.AceFlags.InheritOnly`.</summary>
  InheritanceFlags,

  /// <summary>An ACE is inherited from a parent container rather than being explicitly set for an object.</summary>
  Inherited,

  /// <summary>Successful access attempts are audited.</summary>
  SuccessfulAccess,

  /// <summary>Failed access attempts are audited.</summary>
  FailedAccess,

  /// <summary>All access attempts are audited.</summary>
  AuditFlags,
}
