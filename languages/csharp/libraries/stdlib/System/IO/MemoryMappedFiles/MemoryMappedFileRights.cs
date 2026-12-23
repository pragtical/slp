using System.IO.MemoryMappedFiles;

/// <summary>Specifies access rights to a memory-mapped file that is not associated with a file on disk.</summary>
public enum MemoryMappedFileRights {

  /// <summary>The right to read and write to a file with the restriction that write operations will not be seen by other processes.</summary>
  CopyOnWrite,

  /// <summary>The right to add data to a file or remove data from a file.</summary>
  Write,

  /// <summary>The right to open and copy a file as read-only.</summary>
  Read,

  /// <summary>The right to open and copy a file, and the right to add data to a file or remove data from a file.</summary>
  ReadWrite,

  /// <summary>The right to run an application file.</summary>
  Execute,

  /// <summary>The right to open and copy a folder or file as read-only, and to run application files. This right includes the `System.IO.MemoryMappedFiles.MemoryMappedFileRights.Read` right and the `System.IO.MemoryMappedFiles.MemoryMappedFileRights.Execute` right.</summary>
  ReadExecute,

  /// <summary>The right to open and copy a file, the right to add data to a file or remove data from a file, and the right to run an application file.</summary>
  ReadWriteExecute,

  /// <summary>The right to delete a file.</summary>
  Delete,

  /// <summary>The right to open and copy access and audit rules from a file. This does not include the right to read data, file system attributes, or extended file system attributes.</summary>
  ReadPermissions,

  /// <summary>The right to change the security and audit rules associated with a file.</summary>
  ChangePermissions,

  /// <summary>The right to change the owner of a file.</summary>
  TakeOwnership,

  /// <summary>The right to exert full control over a file, and to modify access control and audit rules. This value represents the right to do anything with a file and is the combination of all rights in this enumeration.</summary>
  FullControl,

  /// <summary>The right to get or set permissions on a file.</summary>
  AccessSystemSecurity,
}
