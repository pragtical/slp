using System.Security.Cryptography;

/// <summary>Use `HpkeAead` from `System.Security.Cryptography.HpkeAead`.</summary>
public enum HpkeAead {

  /// <summary>Read `HpkeAead.AES_128_GCM` as a `HpkeAead` value.</summary>
  AES_128_GCM,

  /// <summary>Read `HpkeAead.AES_256_GCM` as a `HpkeAead` value.</summary>
  AES_256_GCM,

  /// <summary>Read `HpkeAead.ChaCha20Poly1305` as a `HpkeAead` value.</summary>
  ChaCha20Poly1305,
}
