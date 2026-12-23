using System.Security.Cryptography;

/// <summary>Specifies options for opening a key.</summary>
public enum CngKeyOpenOptions {

  /// <summary>No key open options are specified.</summary>
  None,

  /// <summary>If the `System.Security.Cryptography.CngKeyOpenOptions.MachineKey` value is not specified, a user key is opened instead.</summary>
  UserKey,

  /// <summary>A machine-wide key is opened.</summary>
  MachineKey,

  /// <summary>UI prompting is suppressed.</summary>
  Silent,
}
