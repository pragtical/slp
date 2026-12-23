using System.Security.Cryptography;

/// <summary>Defines methods that allow an `System.Security.Cryptography.AsymmetricAlgorithm` class to enumerate key container information, and import and export Microsoft Cryptographic API (CAPI)-compatible key blobs.</summary>
public interface ICspAsymmetricAlgorithm {

  /// <summary>Gets a `System.Security.Cryptography.CspKeyContainerInfo` object that describes additional information about a cryptographic key pair.</summary>
  /// <returns>A `System.Security.Cryptography.CspKeyContainerInfo` object that describes additional information about a cryptographic key pair.</returns>
  public CspKeyContainerInfo CspKeyContainerInfo { get; }

  /// <summary>Exports a blob that contains the key information associated with an `System.Security.Cryptography.AsymmetricAlgorithm` object.</summary>
  /// <param name="includePrivateParameters">`true` to include the private key; otherwise, `false`.</param>
  /// <returns>A byte array that contains the key information associated with an `System.Security.Cryptography.AsymmetricAlgorithm` object.</returns>
  public byte[] ExportCspBlob(bool includePrivateParameters);

  /// <summary>Imports a blob that represents asymmetric key information.</summary>
  /// <param name="rawData">A byte array that represents an asymmetric key blob.</param>
  public void ImportCspBlob(byte[] rawData);
}
