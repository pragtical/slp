using System.Security.AccessControl;

/// <summary>Specifies the section of a security descriptor to be queried or set.</summary>
public enum SecurityInfos {

  /// <summary>Specifies the owner identifier.</summary>
  Owner,

  /// <summary>Specifies the primary group identifier.</summary>
  Group,

  /// <summary>Specifies the discretionary access control list (DACL).</summary>
  DiscretionaryAcl,

  /// <summary>Specifies the system access control list (SACL).</summary>
  SystemAcl,
}
