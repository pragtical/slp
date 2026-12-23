using System.Security.AccessControl;

/// <summary>Specifies how Access Control Entries (ACEs) are propagated to child objects. These flags are significant only if inheritance flags are present.</summary>
public enum PropagationFlags {

  /// <summary>Specifies that no inheritance flags are set.</summary>
  None,

  /// <summary>Specifies that the ACE is not propagated to child objects.</summary>
  NoPropagateInherit,

  /// <summary>Specifies that the ACE is propagated only to child objects. This includes both container and leaf child objects.</summary>
  InheritOnly,
}
