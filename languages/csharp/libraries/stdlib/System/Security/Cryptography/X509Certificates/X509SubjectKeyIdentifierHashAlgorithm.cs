using System.Security.Cryptography.X509Certificates;

/// <summary>Defines the type of hash algorithm to use with the `System.Security.Cryptography.X509Certificates.X509SubjectKeyIdentifierExtension` class.</summary>
public enum X509SubjectKeyIdentifierHashAlgorithm {

  /// <summary>The SKI is composed of the 160-bit SHA-1 hash of the value of the public key (excluding the tag, length, and number of unused bits).</summary>
  Sha1,

  /// <summary>The SKI is composed of a four-bit type field with the value 0100, followed by the least significant 60 bits of the SHA-1 hash of the value of the public key (excluding the tag, length, and number of unused bit string bits)</summary>
  ShortSha1,

  /// <summary>The subject key identifier (SKI) is composed of a 160-bit SHA-1 hash of the encoded public key (including the tag, length, and number of unused bits).</summary>
  CapiSha1,

  /// <summary>The SHA-256 hash over the SubjectPublicKeyInfo as described in RFC 7093.</summary>
  Sha256,

  /// <summary>The SHA-384 hash over the SubjectPublicKeyInfo as described in RFC 7093.</summary>
  Sha384,

  /// <summary>The SHA-512 hash over the SubjectPublicKeyInfo as described in RFC 7093.</summary>
  Sha512,

  /// <summary>The SHA-256 hash over the subjectPublicKey truncated to the leftmost 160-bits as described in RFC 7093.</summary>
  ShortSha256,

  /// <summary>The SHA-384 hash over the subjectPublicKey truncated to the leftmost 160-bits as described in RFC 7093.</summary>
  ShortSha384,

  /// <summary>The SHA-512 hash over the subjectPublicKey truncated to the leftmost 160-bits as described in RFC 7093.</summary>
  ShortSha512,
}
