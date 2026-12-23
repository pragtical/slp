using System.Security.Cryptography;

/// <summary>Computes the `System.Security.Cryptography.SHA256` hash for the input data using the managed library.</summary>
public class SHA256Managed : SHA256 {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.SHA256Managed` class using the managed library.</summary>
  /// <exception cref="T:System.InvalidOperationException">The Federal Information Processing Standards (FIPS) security setting is enabled. This implementation is not part of the Windows Platform FIPS-validated cryptographic algorithms.</exception>
  public SHA256Managed();

  /// <summary>Initializes an instance of `System.Security.Cryptography.SHA256Managed`.</summary>
  public void Initialize();
}
