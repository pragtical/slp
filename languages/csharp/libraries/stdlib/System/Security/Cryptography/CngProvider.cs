using System.Security.Cryptography;

/// <summary>Encapsulates the name of a key storage provider (KSP) for use with Cryptography Next Generation (CNG) objects.</summary>
public class CngProvider {

  /// <summary>Gets a `System.Security.Cryptography.CngProvider` object that specifies the Microsoft Platform Crypto Storage Provider.</summary>
  /// <returns>An object that specifies the Microsoft Platform Crypto Storage Provider.</returns>
  public static CngProvider MicrosoftPlatformCryptoProvider { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngProvider` object that specifies the Microsoft Smart Card Key Storage Provider.</summary>
  /// <returns>An object that specifies the Microsoft Smart Card Key Storage Provider.</returns>
  public static CngProvider MicrosoftSmartCardKeyStorageProvider { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngProvider` object that specifies the Microsoft Software Key Storage Provider.</summary>
  /// <returns>An object that specifies the Microsoft Software Key Storage Provider.</returns>
  public static CngProvider MicrosoftSoftwareKeyStorageProvider { get; }

  /// <summary>Gets the name of the key storage provider (KSP) that the current `System.Security.Cryptography.CngProvider` object specifies.</summary>
  /// <returns>The embedded KSP name.</returns>
  public string Provider { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CngProvider` class.</summary>
  /// <param name="provider">The name of the key storage provider (KSP) to initialize.</param>
  /// <exception cref="T:System.ArgumentNullException">The `provider` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `provider` parameter length is 0 (zero).</exception>
  public CngProvider(string provider);

  /// <summary>Compares the specified object to the current `System.Security.Cryptography.CngProvider` object.</summary>
  /// <param name="obj">An object to be compared to the current `System.Security.Cryptography.CngProvider` object.</param>
  /// <returns>`true` if the `obj` parameter is a `System.Security.Cryptography.CngProvider` that specifies the same key storage provider(KSP) as the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Compares the specified `System.Security.Cryptography.CngProvider` object to the current `System.Security.Cryptography.CngProvider` object.</summary>
  /// <param name="other">An object to be compared to the current `System.Security.Cryptography.CngProvider` object.</param>
  /// <returns>`true` if the `other` parameter specifies the same key storage provider (KSP) as the current object; otherwise, `false`.</returns>
  public bool Equals(CngProvider other);

  /// <summary>Generates a hash value for the name of the key storage provider (KSP) that is embedded in the current `System.Security.Cryptography.CngProvider` object.</summary>
  /// <returns>The hash value of the embedded KSP name.</returns>
  public int GetHashCode();

  /// <summary>Gets the name of the key storage provider (KSP) that the current `System.Security.Cryptography.CngProvider` object specifies.</summary>
  /// <returns>The embedded KSP name.</returns>
  public string ToString();
}
