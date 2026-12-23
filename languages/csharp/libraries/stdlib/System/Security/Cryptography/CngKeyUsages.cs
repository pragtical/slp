using System.Security.Cryptography;

/// <summary>Specifies the cryptographic operations that a Cryptography Next Generation (CNG) key may be used with.</summary>
public enum CngKeyUsages {

  /// <summary>No usage values are assigned to the key.</summary>
  None,

  /// <summary>The key can be used for encryption and decryption.</summary>
  Decryption,

  /// <summary>The key can be used for signing and verification.</summary>
  Signing,

  /// <summary>The key can be used for secret agreement generation and key exchange.</summary>
  KeyAgreement,

  /// <summary>The key can be used for all purposes.</summary>
  AllUsages,
}
