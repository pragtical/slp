using System.Security.Cryptography;

/// <summary>Defines a wrapper object to access the cryptographic service provider (CSP) implementation of the `System.Security.Cryptography.SHA256` algorithm.</summary>
public class SHA256CryptoServiceProvider : SHA256 {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.SHA256CryptoServiceProvider` class.</summary>
  public SHA256CryptoServiceProvider();

  /// <summary>Initializes, or reinitializes, an instance of a hash algorithm.</summary>
  public void Initialize();
}
