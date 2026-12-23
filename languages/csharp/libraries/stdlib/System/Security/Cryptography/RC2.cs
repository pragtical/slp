using System.Security.Cryptography;

/// <summary>Represents the base class from which all implementations of the `System.Security.Cryptography.RC2` algorithm must derive.</summary>
public class RC2 : SymmetricAlgorithm {

  /// <summary>Gets or sets the effective size of the secret key used by the `System.Security.Cryptography.RC2` algorithm in bits.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The effective key size is invalid.</exception>
  /// <returns>The effective key size used by the `System.Security.Cryptography.RC2` algorithm.</returns>
  public int EffectiveKeySize { get; set; }

  /// <summary>Gets or sets the size of the secret key used by the `System.Security.Cryptography.RC2` algorithm in bits.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The value for the RC2 key size is less than the effective key size value.</exception>
  /// <returns>The size of the secret key used by the `System.Security.Cryptography.RC2` algorithm.</returns>
  public int KeySize { get; set; }

  /// <summary>Creates an instance of a cryptographic object to perform the `System.Security.Cryptography.RC2` algorithm.</summary>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The algorithm was used with Federal Information Processing Standards (FIPS) mode enabled, but is not FIPS compatible.</exception>
  /// <returns>An instance of a cryptographic object.</returns>
  public static RC2 Create();

  /// <summary>Creates an instance of a cryptographic object to perform the specified implementation of the `System.Security.Cryptography.RC2` algorithm.</summary>
  /// <param name="AlgName">The name of the specific implementation of `System.Security.Cryptography.RC2` to use.</param>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The algorithm described by the `AlgName` parameter was used with Federal Information Processing Standards (FIPS) mode enabled, but is not FIPS compatible.</exception>
  /// <returns>An instance of a cryptographic object.</returns>
  public static RC2 Create(string AlgName);
}
