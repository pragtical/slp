using System.Security.AccessControl;

/// <summary>Specifies the access control rights that can be applied to registry objects.</summary>
public enum RegistryRights {

  /// <summary>The right to query the name/value pairs in a registry key.</summary>
  QueryValues,

  /// <summary>The right to create, delete, or set name/value pairs in a registry key.</summary>
  SetValue,

  /// <summary>The right to create subkeys of a registry key.</summary>
  CreateSubKey,

  /// <summary>The right to list the subkeys of a registry key.</summary>
  EnumerateSubKeys,

  /// <summary>The right to request notification of changes on a registry key.</summary>
  Notify,

  /// <summary>Reserved for system use.</summary>
  CreateLink,

  /// <summary>The right to delete a registry key.</summary>
  Delete,

  /// <summary>The right to open and copy the access rules and audit rules for a registry key.</summary>
  ReadPermissions,

  /// <summary>The right to create, delete, and set the name/value pairs in a registry key, to create or delete subkeys, to request notification of changes, to enumerate its subkeys, and to read its access rules and audit rules.</summary>
  WriteKey,

  /// <summary>Same as `System.Security.AccessControl.RegistryRights.ReadKey`.</summary>
  ExecuteKey,

  /// <summary>The right to query the name/value pairs in a registry key, to request notification of changes, to enumerate its subkeys, and to read its access rules and audit rules.</summary>
  ReadKey,

  /// <summary>The right to change the access rules and audit rules associated with a registry key.</summary>
  ChangePermissions,

  /// <summary>The right to change the owner of a registry key.</summary>
  TakeOwnership,

  /// <summary>The right to exert full control over a registry key, and to modify its access rules and audit rules.</summary>
  FullControl,
}
