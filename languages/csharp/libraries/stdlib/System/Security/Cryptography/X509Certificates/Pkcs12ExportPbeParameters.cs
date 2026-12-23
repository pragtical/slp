using System.Security.Cryptography.X509Certificates;

/// <summary>Specifies the export Password Based Enryption (PBE) parameters with PKCS12 / PFX.</summary>
public enum Pkcs12ExportPbeParameters {

  /// <summary>The default parameters.</summary>
  Default,

  /// <summary>Uses PBE with Triple-DES and SHA-1.</summary>
  Pkcs12TripleDesSha1,

  /// <summary>Uses PBE with AES-256 and SHA-256.</summary>
  Pbes2Aes256Sha256,
}
