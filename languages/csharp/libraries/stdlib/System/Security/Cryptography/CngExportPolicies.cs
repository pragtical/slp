using System.Security.Cryptography;

/// <summary>Specifies the key export policies for a key.</summary>
public enum CngExportPolicies {

  /// <summary>The key is not exportable.</summary>
  None,

  /// <summary>The private key can be exported multiple times.</summary>
  AllowExport,

  /// <summary>The private key can be exported multiple times as plaintext.</summary>
  AllowPlaintextExport,

  /// <summary>The private key can be exported one time for archiving purposes.</summary>
  AllowArchiving,

  /// <summary>The private key can be exported one time as plaintext.</summary>
  AllowPlaintextArchiving,
}
