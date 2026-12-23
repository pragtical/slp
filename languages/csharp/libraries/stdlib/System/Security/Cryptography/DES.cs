using System.Security.Cryptography;

/// <summary>Represents the base class for the Data Encryption Standard (DES) algorithm from which all `System.Security.Cryptography.DES` implementations must derive.</summary>
public class DES : SymmetricAlgorithm {

  /// <summary>Gets or sets the secret key for the Data Encryption Standard (`System.Security.Cryptography.DES`) algorithm.</summary>
  /// <exception cref="T:System.ArgumentNullException">An attempt was made to set the key to `null`.</exception>
  /// <exception cref="T:System.ArgumentException">An attempt was made to set a key whose length is not equal to `System.Security.Cryptography.SymmetricAlgorithm.BlockSizeValue`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An attempt was made to set a weak key (see `System.Security.Cryptography.DES.IsWeakKey(System.Byte[])`) or a semi-weak key (see `System.Security.Cryptography.DES.IsSemiWeakKey(System.Byte[])`).</exception>
  /// <returns>The secret key for the `System.Security.Cryptography.DES` algorithm.</returns>
  public byte[] Key { get; set; }

  /// <summary>Creates an instance of a cryptographic object to perform the Data Encryption Standard (`System.Security.Cryptography.DES`) algorithm.</summary>
  /// <returns>A cryptographic object.</returns>
  public static DES Create();

  /// <summary>Creates an instance of a cryptographic object to perform the specified implementation of the Data Encryption Standard (`System.Security.Cryptography.DES`) algorithm.</summary>
  /// <param name="algName">The name of the specific implementation of `System.Security.Cryptography.DES` to use.</param>
  /// <returns>A cryptographic object.</returns>
  public static DES Create(string algName);

  /// <summary>Determines whether the specified key is semi-weak.</summary>
  /// <param name="rgbKey">The secret key to test for semi-weakness.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The size of the `rgbKey` parameter is not valid.</exception>
  /// <returns>`true` if the key is semi-weak; otherwise, `false`.</returns>
  public static bool IsSemiWeakKey(byte[] rgbKey);

  /// <summary>Determines whether the specified key is weak.</summary>
  /// <param name="rgbKey">The secret key to test for weakness.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The size of the `rgbKey` parameter is not valid.</exception>
  /// <returns>`true` if the key is weak; otherwise, `false`.</returns>
  public static bool IsWeakKey(byte[] rgbKey);
}
