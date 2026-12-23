using System.Security.Cryptography;

/// <summary>Represents the abstract class from which all mask generator algorithms must derive.</summary>
public class MaskGenerationMethod {

  /// <summary>When overridden in a derived class, generates a mask with the specified length using the specified random seed.</summary>
  /// <param name="rgbSeed">The random seed to use to compute the mask.</param>
  /// <param name="cbReturn">The length of the generated mask in bytes.</param>
  /// <returns>A randomly generated mask whose length is equal to the `cbReturn` parameter.</returns>
  public byte[] GenerateMask(byte[] rgbSeed, int cbReturn);
}
