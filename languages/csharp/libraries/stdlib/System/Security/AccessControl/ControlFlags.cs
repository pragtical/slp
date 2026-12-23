using System.Security.AccessControl;

/// <summary>These flags affect the security descriptor behavior.</summary>
public enum ControlFlags {

  /// <summary>No control flags.</summary>
  None,

  /// <summary>Specifies that the owner `System.Security.Principal.SecurityIdentifier` was obtained by a defaulting mechanism. Set by resource managers only; should not be set by callers.</summary>
  OwnerDefaulted,

  /// <summary>Specifies that the group `System.Security.Principal.SecurityIdentifier` was obtained by a defaulting mechanism. Set by resource managers only; should not be set by callers.</summary>
  GroupDefaulted,

  /// <summary>Specifies that the DACL is not `null`. Set by resource managers or users.</summary>
  DiscretionaryAclPresent,

  /// <summary>Specifies that the DACL was obtained by a defaulting mechanism. Set by resource managers only.</summary>
  DiscretionaryAclDefaulted,

  /// <summary>Specifies that the SACL is not `null`. Set by resource managers or users.</summary>
  SystemAclPresent,

  /// <summary>Specifies that the SACL was obtained by a defaulting mechanism. Set by resource managers only.</summary>
  SystemAclDefaulted,

  /// <summary>Ignored.</summary>
  DiscretionaryAclUntrusted,

  /// <summary>Ignored.</summary>
  ServerSecurity,

  /// <summary>Ignored.</summary>
  DiscretionaryAclAutoInheritRequired,

  /// <summary>Ignored.</summary>
  SystemAclAutoInheritRequired,

  /// <summary>Specifies that the Discretionary Access Control List (DACL) has been automatically inherited from the parent. Set by resource managers only.</summary>
  DiscretionaryAclAutoInherited,

  /// <summary>Specifies that the System Access Control List (SACL) has been automatically inherited from the parent. Set by resource managers only.</summary>
  SystemAclAutoInherited,

  /// <summary>Specifies that the resource manager prevents auto-inheritance. Set by resource managers or users.</summary>
  DiscretionaryAclProtected,

  /// <summary>Specifies that the resource manager prevents auto-inheritance. Set by resource managers or users.</summary>
  SystemAclProtected,

  /// <summary>Specifies that the contents of the Reserved field are valid.</summary>
  RMControlValid,

  /// <summary>Specifies that the security descriptor binary representation is in the self-relative format. This flag is always set.</summary>
  SelfRelative,
}
