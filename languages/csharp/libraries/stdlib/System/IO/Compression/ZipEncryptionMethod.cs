using System.IO.Compression;

/// <summary>Use `ZipEncryptionMethod` from `System.IO.Compression.ZipEncryptionMethod`.</summary>
public enum ZipEncryptionMethod {

  /// <summary>Read `ZipEncryptionMethod.Unknown` as a `ZipEncryptionMethod` value.</summary>
  Unknown,

  /// <summary>Read `ZipEncryptionMethod.None` as a `ZipEncryptionMethod` value.</summary>
  None,

  /// <summary>Read `ZipEncryptionMethod.ZipCrypto` as a `ZipEncryptionMethod` value.</summary>
  ZipCrypto,

  /// <summary>Read `ZipEncryptionMethod.Aes128` as a `ZipEncryptionMethod` value.</summary>
  Aes128,

  /// <summary>Read `ZipEncryptionMethod.Aes192` as a `ZipEncryptionMethod` value.</summary>
  Aes192,

  /// <summary>Read `ZipEncryptionMethod.Aes256` as a `ZipEncryptionMethod` value.</summary>
  Aes256,
}
