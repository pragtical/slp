using System.Security.Cryptography.X509Certificates;

/// <summary>Specifies the way to open the X.509 certificate store.</summary>
public enum OpenFlags {

  /// <summary>Open the X.509 certificate store for reading only.</summary>
  ReadOnly,

  /// <summary>Open the X.509 certificate store for both reading and writing.</summary>
  ReadWrite,

  /// <summary>Open the X.509 certificate store for the highest access allowed.</summary>
  MaxAllowed,

  /// <summary>Opens only existing stores; if no store exists, the `System.Security.Cryptography.X509Certificates.X509Store.Open(System.Security.Cryptography.X509Certificates.OpenFlags)` method will not create a new store.</summary>
  OpenExistingOnly,

  /// <summary>Open the X.509 certificate store and include archived certificates.</summary>
  IncludeArchived,
}
