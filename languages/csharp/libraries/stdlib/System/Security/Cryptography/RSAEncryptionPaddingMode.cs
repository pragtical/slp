using System.Security.Cryptography;

/// <summary>Specifies the padding mode to use with RSA encryption or decryption operations.</summary>
public enum RSAEncryptionPaddingMode {

  /// <summary>PKCS #1 v1.5. It is supported for compatibility with existing applications.</summary>
  Pkcs1,

  /// <summary>Optimal Asymmetric Encryption Padding. It is recommended for new applications.</summary>
  Oaep,
}
