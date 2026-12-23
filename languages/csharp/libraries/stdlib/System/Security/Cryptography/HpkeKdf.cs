using System.Security.Cryptography;

/// <summary>Use `HpkeKdf` from `System.Security.Cryptography.HpkeKdf`.</summary>
public enum HpkeKdf {

  /// <summary>Read `HpkeKdf.HKDF_SHA256` as a `HpkeKdf` value.</summary>
  HKDF_SHA256,

  /// <summary>Read `HpkeKdf.HKDF_SHA384` as a `HpkeKdf` value.</summary>
  HKDF_SHA384,

  /// <summary>Read `HpkeKdf.HKDF_SHA512` as a `HpkeKdf` value.</summary>
  HKDF_SHA512,

  /// <summary>Read `HpkeKdf.SHAKE128` as a `HpkeKdf` value.</summary>
  SHAKE128,

  /// <summary>Read `HpkeKdf.SHAKE256` as a `HpkeKdf` value.</summary>
  SHAKE256,
}
