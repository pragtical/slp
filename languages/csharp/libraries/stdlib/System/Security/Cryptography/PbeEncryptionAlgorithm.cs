using System.Security.Cryptography;

/// <summary>Specifies encryption algorithms to be used with Password-Based Encryption (PBE).</summary>
public enum PbeEncryptionAlgorithm {

  /// <summary>Indicates that no encryption algorithm has been selected.</summary>
  Unknown,

  /// <summary>Indicates the encryption should be performed with the AES-128 algorithm in CBC mode with PKCS#7 padding.</summary>
  Aes128Cbc,

  /// <summary>Indicates the encryption should be performed with the AES-192 algorithm in CBC mode with PKCS#7 padding.</summary>
  Aes192Cbc,

  /// <summary>Indicates that encryption be performed with the AES-256 algorithm in CBC mode with PKCS#7 padding.</summary>
  Aes256Cbc,

  /// <summary>Indicates the encryption should be performed with the TripleDES algorithm in CBC mode with a 192-bit key derived using the Key Derivation Function (KDF) from PKCS#12.</summary>
  TripleDes3KeyPkcs12,
}
