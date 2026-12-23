using System.Security.AccessControl;

/// <summary>Specifies which sections of a security descriptor to save or load.</summary>
public enum AccessControlSections {

  /// <summary>No sections.</summary>
  None,

  /// <summary>The system access control list (SACL).</summary>
  Audit,

  /// <summary>The discretionary access control list (DACL).</summary>
  Access,

  /// <summary>The owner.</summary>
  Owner,

  /// <summary>The primary group.</summary>
  Group,

  /// <summary>The entire security descriptor.</summary>
  All,
}
