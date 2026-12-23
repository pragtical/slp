using System.Security.AccessControl;

/// <summary>Specifies the access control rights that can be applied to named system event objects.</summary>
public enum EventWaitHandleRights {

  /// <summary>The right to set or reset the signaled state of a named event.</summary>
  Modify,

  /// <summary>The right to delete a named event.</summary>
  Delete,

  /// <summary>The right to open and copy the access rules and audit rules for a named event.</summary>
  ReadPermissions,

  /// <summary>The right to change the security and audit rules associated with a named event.</summary>
  ChangePermissions,

  /// <summary>The right to change the owner of a named event.</summary>
  TakeOwnership,

  /// <summary>The right to wait on a named event.</summary>
  Synchronize,

  /// <summary>The right to exert full control over a named event, and to modify its access rules and audit rules.</summary>
  FullControl,
}
