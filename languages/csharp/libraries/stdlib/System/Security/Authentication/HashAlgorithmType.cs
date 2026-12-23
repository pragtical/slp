using System.Security.Authentication;

/// <summary>Specifies the algorithm used for generating message authentication codes (MACs).</summary>
public enum HashAlgorithmType {

  /// <summary>No hashing algorithm is used.</summary>
  None,

  /// <summary>The Message Digest 5 (MD5) hashing algorithm. Due to collision problems with MD5, Microsoft recommends SHA-256.</summary>
  Md5,

  /// <summary>The Secure Hashing Algorithm (SHA1). Due to collision problems with SHA-1, Microsoft recommends SHA-256.</summary>
  Sha1,

  /// <summary>The Secure Hashing Algorithm 2 (SHA-2), using a 256-bit digest.</summary>
  Sha256,

  /// <summary>The Secure Hashing Algorithm 2 (SHA-2), using a 384-bit digest.</summary>
  Sha384,

  /// <summary>The Secure Hashing Algorithm 2 (SHA-2), using a 512-bit digest.</summary>
  Sha512,
}
