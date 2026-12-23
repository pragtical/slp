using System.Security.Cryptography;

/// <summary>Computes masks according to PKCS #1 for use by key exchange algorithms.</summary>
public class PKCS1MaskGenerationMethod : MaskGenerationMethod {

  /// <summary>Gets or sets the name of the hash algorithm type to use for generating the mask.</summary>
  /// <returns>The name of the type that implements the hash algorithm to use for computing the mask.</returns>
  public string HashName { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.PKCS1MaskGenerationMethod` class.</summary>
  public PKCS1MaskGenerationMethod();

  /// <summary>Generates and returns a mask from the specified random seed of the specified length.</summary>
  /// <param name="rgbSeed">The random seed to use for computing the mask.</param>
  /// <param name="cbReturn">The length of the generated mask in bytes.</param>
  /// <returns>A randomly generated mask whose length is equal to the `cbReturn` parameter.</returns>
  public byte[] GenerateMask(byte[] rgbSeed, int cbReturn);
}
