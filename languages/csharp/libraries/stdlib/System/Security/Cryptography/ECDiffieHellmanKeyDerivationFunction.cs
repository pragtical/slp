using System.Security.Cryptography;

/// <summary>Specifies the key derivation function that the `System.Security.Cryptography.ECDiffieHellmanCng` class will use to convert secret agreements into key material.</summary>
public enum ECDiffieHellmanKeyDerivationFunction {

  /// <summary>A hash algorithm is used to generate key material. The `System.Security.Cryptography.ECDiffieHellmanCng.HashAlgorithm` property specifies the name of the algorithm to use. If the algorithm name is not specified, `System.Security.Cryptography.SHA256` is used as the default algorithm. You can also specify the `System.Security.Cryptography.ECDiffieHellmanCng.SecretPrepend` and `System.Security.Cryptography.ECDiffieHellmanCng.SecretAppend` properties, but they are not required. The amount of key material that is generated is equivalent to the size of the hash value for the specified algorithm.</summary>
  Hash,

  /// <summary>A Hash-based Message Authentication Code (HMAC) algorithm is used to generate key material. The `System.Security.Cryptography.ECDiffieHellmanCng.HmacKey` property specifies the key to use. Either this property must be set or the `System.Security.Cryptography.ECDiffieHellmanCng.UseSecretAgreementAsHmacKey` property must be set to `true`; otherwise, a `System.Security.Cryptography.CryptographicException` is thrown when you use `System.Security.Cryptography.ECDiffieHellmanKeyDerivationFunction.Hmac`. If both properties are set, the secret agreement is used as the HMAC key. You can also specify the `System.Security.Cryptography.ECDiffieHellmanCng.SecretPrepend` and `System.Security.Cryptography.ECDiffieHellmanCng.SecretAppend` properties, but they are not required. The amount of key material that is generated is equivalent to the size of the HMAC value.</summary>
  Hmac,

  /// <summary>The Transport Layer Security (TLS) protocol is used to generate key material. The `System.Security.Cryptography.ECDiffieHellmanCng.Seed` and `System.Security.Cryptography.ECDiffieHellmanCng.Label` properties must be set; otherwise, a `System.Security.Cryptography.CryptographicException` is thrown when you use `System.Security.Cryptography.ECDiffieHellmanKeyDerivationFunction.Tls`. This value generates 160 bits of key material.</summary>
  Tls,
}
