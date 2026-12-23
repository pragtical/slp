using System.Security.Cryptography.X509Certificates;

/// <summary>Defines how the certificate key can be used. If this value is not defined, the key can be used for any purpose.</summary>
public enum X509KeyUsageFlags {

  /// <summary>No key usage parameters.</summary>
  None,

  /// <summary>The key can be used for encryption only.</summary>
  EncipherOnly,

  /// <summary>The key can be used to sign a certificate revocation list (CRL).</summary>
  CrlSign,

  /// <summary>The key can be used to sign certificates.</summary>
  KeyCertSign,

  /// <summary>The key can be used to determine key agreement, such as a key created using the Diffie-Hellman key agreement algorithm.</summary>
  KeyAgreement,

  /// <summary>The key can be used for data encryption.</summary>
  DataEncipherment,

  /// <summary>The key can be used for key encryption.</summary>
  KeyEncipherment,

  /// <summary>The key can be used for authentication.</summary>
  NonRepudiation,

  /// <summary>The key can be used as a digital signature.</summary>
  DigitalSignature,

  /// <summary>The key can be used for decryption only.</summary>
  DecipherOnly,
}
