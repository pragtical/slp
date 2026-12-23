using System.Security.Cryptography;

/// <summary>Computes the `System.Security.Cryptography.SHA1` hash for the input data using the managed library.</summary>
public class SHA1Managed : SHA1 {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.SHA1Managed` class.</summary>
  /// <exception cref="T:System.InvalidOperationException">This class is not compliant with the FIPS algorithm.</exception>
  public SHA1Managed();

  /// <summary>Initializes an instance of `System.Security.Cryptography.SHA1Managed`.</summary>
  public void Initialize();
}
