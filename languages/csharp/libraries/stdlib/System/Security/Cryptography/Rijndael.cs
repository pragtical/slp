using System.Security.Cryptography;

/// <summary>Represents the base class from which all implementations of the `System.Security.Cryptography.Rijndael` symmetric encryption algorithm must inherit.</summary>
public class Rijndael : SymmetricAlgorithm {

  /// <summary>Creates a cryptographic object to perform the `System.Security.Cryptography.Rijndael` algorithm.</summary>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The algorithm was used with Federal Information Processing Standards (FIPS) mode enabled, but is not FIPS compatible.</exception>
  /// <returns>A cryptographic object.</returns>
  public static Rijndael Create();

  /// <summary>Creates a cryptographic object to perform the specified implementation of the `System.Security.Cryptography.Rijndael` algorithm.</summary>
  /// <param name="algName">The name of the specific implementation of `System.Security.Cryptography.Rijndael` to create.</param>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The algorithm described by the `algName` parameter was used with Federal Information Processing Standards (FIPS) mode enabled, but is not FIPS compatible.</exception>
  /// <returns>A cryptographic object.</returns>
  public static Rijndael Create(string algName);
}
