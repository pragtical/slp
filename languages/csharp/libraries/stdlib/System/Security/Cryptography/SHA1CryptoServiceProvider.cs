using System.Security.Cryptography;

/// <summary>Computes the `System.Security.Cryptography.SHA1` hash value for the input data using the implementation provided by the cryptographic service provider (CSP). This class cannot be inherited.</summary>
public class SHA1CryptoServiceProvider : SHA1 {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.SHA1CryptoServiceProvider` class.</summary>
  public SHA1CryptoServiceProvider();

  /// <summary>Initializes an instance of `System.Security.Cryptography.SHA1CryptoServiceProvider`.</summary>
  public void Initialize();
}
