using System.Security.Cryptography;

/// <summary>Defines a wrapper object to access the cryptographic service provider (CSP) implementation of the `System.Security.Cryptography.SHA384` algorithm.</summary>
public class SHA384CryptoServiceProvider : SHA384 {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.SHA384CryptoServiceProvider` class.</summary>
  public SHA384CryptoServiceProvider();

  /// <summary>Initializes, or reinitializes, an instance of a hash algorithm.</summary>
  public void Initialize();
}
