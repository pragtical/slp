using System.Security.Cryptography;

/// <summary>Provides a Cryptography Next Generation (CNG) implementation of the Module-Lattice-Based Digital Signature Algorithm (ML-DSA).</summary>
public class MLDsaCng : MLDsa {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.MLDsaCng` class by using the specified `System.Security.Cryptography.CngKey`.</summary>
  /// <param name="key">The key that will be used as input to the cryptographic operations performed by the current object.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`key` does not specify a Module-Lattice-Based Digital Signature Algorithm (ML-DSA) group.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) classes are not supported on this system.</exception>
  public MLDsaCng(CngKey key);

  /// <summary>Gets a new `System.Security.Cryptography.CngKey` representing the key used by the current instance.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  public CngKey GetKey();
}
