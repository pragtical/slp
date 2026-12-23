using System.Security.AccessControl;

/// <summary>Specifies the access control rights that can be applied to named system semaphore objects.</summary>
public enum SemaphoreRights {

  /// <summary>The right to release a named semaphore.</summary>
  Modify,

  /// <summary>The right to delete a named semaphore.</summary>
  Delete,

  /// <summary>The right to open and copy the access rules and audit rules for a named semaphore.</summary>
  ReadPermissions,

  /// <summary>The right to change the security and audit rules associated with a named semaphore.</summary>
  ChangePermissions,

  /// <summary>The right to change the owner of a named semaphore.</summary>
  TakeOwnership,

  /// <summary>The right to wait on a named semaphore.</summary>
  Synchronize,

  /// <summary>The right to exert full control over a named semaphore, and to modify its access rules and audit rules.</summary>
  FullControl,
}
