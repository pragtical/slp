using System.Reflection;

/// <summary>Specifies the hash algorithms used for hashing assembly files and for generating the strong name.</summary>
public enum AssemblyHashAlgorithm {

  /// <summary>A mask indicating that there is no hash algorithm. If you specify `System.Reflection.AssemblyHashAlgorithm.None` for a multi-module assembly, the common language runtime defaults to the SHA-1 algorithm, since multi-module assemblies need to generate a hash.</summary>
  None,

  /// <summary>Retrieves the MD5 message-digest algorithm. Due to collision problems with MD5, Microsoft recommends SHA-256. MD5 was developed by Rivest in 1991. It is basically MD4 with safety-belts and, while it is slightly slower than MD4, it helps provide more security. The algorithm consists of four distinct rounds, which has a slightly different design from that of MD4. Message-digest size, as well as padding requirements, remain the same.</summary>
  MD5,

  /// <summary>Retrieves a revision of the Secure Hash Algorithm that corrects an unpublished flaw in SHA. Due to collision problems with SHA-1, Microsoft recommends SHA-256.</summary>
  Sha1,

  /// <summary>Retrieves a version of the Secure Hash Algorithm with a hash size of 256 bits.</summary>
  Sha256,

  /// <summary>Retrieves a version of the Secure Hash Algorithm with a hash size of 384 bits.</summary>
  Sha384,

  /// <summary>Retrieves a version of the Secure Hash Algorithm with a hash size of 512 bits.</summary>
  Sha512,
}
