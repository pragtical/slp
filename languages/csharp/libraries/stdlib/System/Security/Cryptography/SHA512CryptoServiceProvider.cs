using System.Security.Cryptography;

/// <summary>Defines a wrapper object to access the cryptographic service provider (CSP) implementation of the `System.Security.Cryptography.SHA512` algorithm.</summary>
public class SHA512CryptoServiceProvider : SHA512 {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.SHA512CryptoServiceProvider` class.</summary>
  public SHA512CryptoServiceProvider();

  /// <summary>Initializes, or reinitializes, an instance of a hash algorithm.</summary>
  public void Initialize();
}
