using System.Security.Cryptography.X509Certificates;

/// <summary>The exception that is thrown when importing a PKCS#12/PFX has failed due to violating a specified limit.</summary>
public class Pkcs12LoadLimitExceededException : CryptographicException {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.Pkcs12LoadLimitExceededException` class.</summary>
  /// <param name="propertyName">The name of the property representing the limit that was exceeded.</param>
  public Pkcs12LoadLimitExceededException(string propertyName);
}
