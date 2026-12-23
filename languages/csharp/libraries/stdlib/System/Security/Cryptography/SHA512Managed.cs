using System.Security.Cryptography;

/// <summary>Computes the `System.Security.Cryptography.SHA512` hash algorithm for the input data using the managed library.</summary>
public class SHA512Managed : SHA512 {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.SHA512Managed` class.</summary>
  /// <exception cref="T:System.InvalidOperationException">The Federal Information Processing Standards (FIPS) security setting is enabled. This implementation is not part of the Windows Platform FIPS-validated cryptographic algorithms.</exception>
  public SHA512Managed();

  /// <summary>Initializes an instance of the `System.Security.Cryptography.SHA512Managed` class using the managed library.</summary>
  public void Initialize();
}
