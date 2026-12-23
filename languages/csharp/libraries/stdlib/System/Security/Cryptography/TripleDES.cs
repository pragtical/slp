using System.Security.Cryptography;

/// <summary>Represents the base class for Triple Data Encryption Standard algorithms from which all `System.Security.Cryptography.TripleDES` implementations must derive.</summary>
public class TripleDES : SymmetricAlgorithm {

  /// <summary>Gets or sets the secret key for the `System.Security.Cryptography.TripleDES` algorithm.</summary>
  /// <exception cref="T:System.ArgumentNullException">An attempt was made to set the key to `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An attempt was made to set a key whose length is invalid. -or- An attempt was made to set a weak key (see `System.Security.Cryptography.TripleDES.IsWeakKey(System.Byte[])`).</exception>
  /// <returns>The secret key for the `System.Security.Cryptography.TripleDES` algorithm.</returns>
  public byte[] Key { get; set; }

  /// <summary>Creates an instance of a cryptographic object to perform the `System.Security.Cryptography.TripleDES` algorithm.</summary>
  /// <returns>An instance of a cryptographic object.</returns>
  public static TripleDES Create();

  /// <summary>Creates an instance of a cryptographic object to perform the specified implementation of the `System.Security.Cryptography.TripleDES` algorithm.</summary>
  /// <param name="str">The name of the specific implementation of `System.Security.Cryptography.TripleDES` to use.</param>
  /// <returns>An instance of a cryptographic object.</returns>
  public static TripleDES Create(string str);

  /// <summary>Determines whether the specified key is weak.</summary>
  /// <param name="rgbKey">The secret key to test for weakness.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The size of the `rgbKey` parameter is not valid.</exception>
  /// <returns>`true` if the key is weak; otherwise, `false`.</returns>
  public static bool IsWeakKey(byte[] rgbKey);
}
