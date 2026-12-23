using System.Security.Authentication;

/// <summary>Defines the possible cipher algorithms for the `System.Net.Security.SslStream` class.</summary>
public enum CipherAlgorithmType {

  /// <summary>No encryption algorithm is used.</summary>
  None,

  /// <summary>No encryption is used with a Null cipher algorithm.</summary>
  Null,

  /// <summary>The Data Encryption Standard (DES) algorithm.</summary>
  Des,

  /// <summary>Rivest's Code 2 (RC2) algorithm.</summary>
  Rc2,

  /// <summary>The Triple Data Encryption Standard (3DES) algorithm.</summary>
  TripleDes,

  /// <summary>The Advanced Encryption Standard (AES) algorithm with a 128 bit key.</summary>
  Aes128,

  /// <summary>The Advanced Encryption Standard (AES) algorithm with a 192 bit key.</summary>
  Aes192,

  /// <summary>The Advanced Encryption Standard (AES) algorithm with a 256 bit key.</summary>
  Aes256,

  /// <summary>The Advanced Encryption Standard (AES) algorithm.</summary>
  Aes,

  /// <summary>Rivest's Code 4 (RC4) algorithm.</summary>
  Rc4,
}
