using System.Security.Cryptography;

/// <summary>Determines the set of valid key sizes for the symmetric cryptographic algorithms.</summary>
public class KeySizes {

  /// <summary>Specifies the maximum key size.</summary>
  /// <returns>The maximum key size.</returns>
  public int MaxSize { get; }

  /// <summary>Specifies the minimum key size.</summary>
  /// <returns>The minimum key size.</returns>
  public int MinSize { get; }

  /// <summary>Specifies the interval between valid key sizes.</summary>
  /// <returns>The interval between valid key sizes.</returns>
  public int SkipSize { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.KeySizes` class with the specified key values.</summary>
  /// <param name="minSize">The minimum valid key size.</param>
  /// <param name="maxSize">The maximum valid key size.</param>
  /// <param name="skipSize">The interval between valid key sizes.</param>
  public KeySizes(int minSize, int maxSize, int skipSize);
}
