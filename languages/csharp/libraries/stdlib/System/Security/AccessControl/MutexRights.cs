using System.Security.AccessControl;

/// <summary>Specifies the access control rights that can be applied to named system mutex objects.</summary>
public enum MutexRights {

  /// <summary>The right to release a named mutex.</summary>
  Modify,

  /// <summary>The right to delete a named mutex.</summary>
  Delete,

  /// <summary>The right to open and copy the access rules and audit rules for a named mutex.</summary>
  ReadPermissions,

  /// <summary>The right to change the security and audit rules associated with a named mutex.</summary>
  ChangePermissions,

  /// <summary>The right to change the owner of a named mutex.</summary>
  TakeOwnership,

  /// <summary>The right to wait on a named mutex.</summary>
  Synchronize,

  /// <summary>The right to exert full control over a named mutex, and to modify its access rules and audit rules.</summary>
  FullControl,
}
