using System.IO.Pipes;

/// <summary>Defines the access rights to use when you create access and audit rules.</summary>
public enum PipeAccessRights {

  /// <summary>Specifies the right to read data from the pipe. This does not include the right to read file system attributes, extended file system attributes, or access and audit rules.</summary>
  ReadData,

  /// <summary>Specifies the right to write data to a pipe. This does not include the right to write file system attributes or extended file system attributes.</summary>
  WriteData,

  /// <summary>Specifies the right to create a new pipe. Setting this right also sets the `System.IO.Pipes.PipeAccessRights.Synchronize` right.</summary>
  CreateNewInstance,

  /// <summary>Specifies the right to read extended file system attributes from a pipe. This does not include the right to read data, file system attributes, or access and audit rules.</summary>
  ReadExtendedAttributes,

  /// <summary>Specifies the right to write extended file system attributes to a pipe. This does not include the right to write file attributes or data.</summary>
  WriteExtendedAttributes,

  /// <summary>Specifies the right to read file system attributes from a pipe. This does not include the right to read data, extended file system attributes, or access and audit rules.</summary>
  ReadAttributes,

  /// <summary>Specifies the right to write file system attributes to a pipe. This does not include the right to write data or extended file system attributes.</summary>
  WriteAttributes,

  /// <summary>Specifies the right to write to the pipe. This right includes the `System.IO.Pipes.PipeAccessRights.WriteAttributes`, `System.IO.Pipes.PipeAccessRights.WriteData`, and `System.IO.Pipes.PipeAccessRights.WriteExtendedAttributes` rights.</summary>
  Write,

  /// <summary>Specifies the right to delete a pipe.</summary>
  Delete,

  /// <summary>Specifies the right to read access and audit rules from the pipe. This does not include the right to read data, file system attributes, or extended file system attributes.</summary>
  ReadPermissions,

  /// <summary>Specifies the right to read from the pipe. This right includes the `System.IO.Pipes.PipeAccessRights.ReadAttributes`, `System.IO.Pipes.PipeAccessRights.ReadData`, `System.IO.Pipes.PipeAccessRights.ReadExtendedAttributes`, and `System.IO.Pipes.PipeAccessRights.ReadPermissions` rights.</summary>
  Read,

  /// <summary>Specifies the right to read and write from the pipe. This right includes the `System.IO.Pipes.PipeAccessRights.ReadAttributes`, `System.IO.Pipes.PipeAccessRights.ReadData`, `System.IO.Pipes.PipeAccessRights.ReadExtendedAttributes`, `System.IO.Pipes.PipeAccessRights.ReadPermissions`, `System.IO.Pipes.PipeAccessRights.WriteAttributes`, `System.IO.Pipes.PipeAccessRights.WriteData`, and `System.IO.Pipes.PipeAccessRights.WriteExtendedAttributes` rights.</summary>
  ReadWrite,

  /// <summary>Specifies the right to change the security and audit rules that are associated with a pipe.</summary>
  ChangePermissions,

  /// <summary>Specifies the right to change the owner of a pipe. Note that owners of a pipe have full access to that resource.</summary>
  TakeOwnership,

  /// <summary>Specifies whether the application can wait for a pipe handle to synchronize with the completion of an I/O operation. This value is automatically set when allowing access to the pipe and automatically excluded when denying access to the pipe. The right to create a pipe requires this value. Note that if you do not explicitly set this value when you create a pipe, the value will be set automatically for you.</summary>
  Synchronize,

  /// <summary>Specifies the right to exert full control over a pipe, and to modify access control and audit rules. This value represents the combination of all rights in this enumeration.</summary>
  FullControl,

  /// <summary>Specifies the right to make changes to the system access control list (SACL).</summary>
  AccessSystemSecurity,
}
