using System.Security.Cryptography;

/// <summary>Use `HpkeKem` from `System.Security.Cryptography.HpkeKem`.</summary>
public enum HpkeKem {

  /// <summary>Read `HpkeKem.DHKEM_P256_HKDF_SHA256` as a `HpkeKem` value.</summary>
  DHKEM_P256_HKDF_SHA256,

  /// <summary>Read `HpkeKem.DHKEM_P384_HKDF_SHA384` as a `HpkeKem` value.</summary>
  DHKEM_P384_HKDF_SHA384,

  /// <summary>Read `HpkeKem.DHKEM_P521_HKDF_SHA512` as a `HpkeKem` value.</summary>
  DHKEM_P521_HKDF_SHA512,

  /// <summary>Read `HpkeKem.DHKEM_X25519_HKDF_SHA256` as a `HpkeKem` value.</summary>
  DHKEM_X25519_HKDF_SHA256,

  /// <summary>Read `HpkeKem.MLKEM_512` as a `HpkeKem` value.</summary>
  MLKEM_512,

  /// <summary>Read `HpkeKem.MLKEM_768` as a `HpkeKem` value.</summary>
  MLKEM_768,

  /// <summary>Read `HpkeKem.MLKEM_1024` as a `HpkeKem` value.</summary>
  MLKEM_1024,

  /// <summary>Read `HpkeKem.MLKEM768_P256` as a `HpkeKem` value.</summary>
  MLKEM768_P256,

  /// <summary>Read `HpkeKem.MLKEM1024_P384` as a `HpkeKem` value.</summary>
  MLKEM1024_P384,
}
