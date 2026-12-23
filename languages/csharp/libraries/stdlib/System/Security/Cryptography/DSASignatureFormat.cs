using System.Security.Cryptography;

/// <summary>Specifies the data format for signatures with the DSA family of algorithms.</summary>
public enum DSASignatureFormat {

  /// <summary>The signature format from IEEE P1363, which produces a fixed-size signature for a given key.</summary>
  IeeeP1363FixedFieldConcatenation,

  /// <summary>The signature format from IETF RFC 3279, which produces a variably-sized signature.</summary>
  Rfc3279DerSequence,
}
