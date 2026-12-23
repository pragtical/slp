using System.Security.Cryptography;

/// <summary>Specifies options used for key creation.</summary>
public enum CngKeyCreationOptions {

  /// <summary>No key creation options are used.</summary>
  None,

  /// <summary>A machine-wide key is created.</summary>
  MachineKey,

  /// <summary>The existing key is overwritten during key creation.</summary>
  OverwriteExistingKey,

  /// <summary>Indicates a key should be protected with Virtualization-based security (VBS).</summary>
  PreferVbs,

  /// <summary>Indicates a key must be protected with Virtualization-based security (VBS).</summary>
  RequireVbs,

  /// <summary>Instructs Virtualization-based security (VBS) to protect the client key with a per-boot key when combined with `System.Security.Cryptography.CngKeyCreationOptions.RequireVbs` or `System.Security.Cryptography.CngKeyCreationOptions.PreferVbs`.</summary>
  UsePerBootKey,
}
