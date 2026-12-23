using System.Security.Cryptography.X509Certificates;

/// <summary>Provides a simple structure for storing X509 chain status and error information.</summary>
public struct X509ChainStatus {

  /// <summary>Specifies the status of the X509 chain.</summary>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509ChainStatusFlags` value.</returns>
  public X509ChainStatusFlags Status { get; set; }

  /// <summary>Specifies a description of the `System.Security.Cryptography.X509Certificates.X509Chain.ChainStatus` value.</summary>
  /// <returns>A localizable string.</returns>
  public string StatusInformation { get; set; }
}
