using System.Security.Cryptography;

/// <summary>Computes the `System.Security.Cryptography.MD5` hash value for the input data using the implementation provided by the cryptographic service provider (CSP). This class cannot be inherited.</summary>
public class MD5CryptoServiceProvider : MD5 {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.MD5CryptoServiceProvider` class.</summary>
  /// <exception cref="T:System.InvalidOperationException">A FIPS-compliant algorithm policy is not being used.</exception>
  public MD5CryptoServiceProvider();

  /// <summary>Initializes an instance of `System.Security.Cryptography.MD5CryptoServiceProvider`.</summary>
  public void Initialize();
}
