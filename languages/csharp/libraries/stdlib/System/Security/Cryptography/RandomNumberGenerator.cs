using System.Security.Cryptography;

/// <summary>Provides functionality for generating random values.</summary>
public class RandomNumberGenerator {

  /// <summary>Creates an instance of the default implementation of a cryptographic random number generator that can be used to generate random data.</summary>
  /// <returns>A new instance of a cryptographic random number generator.</returns>
  public static RandomNumberGenerator Create();

  /// <summary>Creates an instance of the specified implementation of a cryptographic random number generator.</summary>
  /// <param name="rngName">The name of the random number generator implementation to use.</param>
  /// <returns>A new instance of a cryptographic random number generator.</returns>
  public static RandomNumberGenerator Create(string rngName);

  /// <summary>When overridden in a derived class, releases all resources used by the current instance of the `System.Security.Cryptography.RandomNumberGenerator` class.</summary>
  public void Dispose();

  /// <summary>Fills a span with cryptographically strong random bytes.</summary>
  /// <param name="data">The span to fill with cryptographically strong random bytes.</param>
  public static void Fill(Span<byte> data);

  /// <summary>When overridden in a derived class, fills an array of bytes with a cryptographically strong random sequence of values.</summary>
  /// <param name="data">The array to fill with cryptographically strong random bytes.</param>
  public void GetBytes(byte[] data);

  /// <summary>Fills the specified byte array with a cryptographically strong random sequence of values.</summary>
  /// <param name="data">The array to fill with cryptographically strong random bytes.</param>
  /// <param name="offset">The index of the array to start the fill operation.</param>
  /// <param name="count">The number of bytes to fill.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is less than 0</exception>
  /// <exception cref="T:System.ArgumentException">`offset` plus `count` exceeds the length of `data`.</exception>
  public void GetBytes(byte[] data, int offset, int count);

  /// <summary>Creates an array of bytes with a cryptographically strong random sequence of values.</summary>
  /// <param name="count">The number of bytes of random values to create.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than zero.</exception>
  /// <returns>An array populated with cryptographically strong random values.</returns>
  public static byte[] GetBytes(int count);

  /// <summary>Fills a span with cryptographically strong random bytes.</summary>
  /// <param name="data">The span to fill with cryptographically strong random bytes.</param>
  public void GetBytes(Span<byte> data);

  /// <summary>Creates a string filled with cryptographically random hexadecimal characters.</summary>
  /// <param name="stringLength">The length of string to create.</param>
  /// <param name="lowercase">`true` if the hexadecimal characters should be lowercase; `false` if they should be uppercase. The default is `false`.</param>
  /// <returns>A string populated with random hexadecimal characters.</returns>
  public static string GetHexString(int stringLength, bool lowercase = false);

  /// <summary>Fills a buffer with cryptographically random hexadecimal characters.</summary>
  /// <param name="destination">The buffer to receive the characters.</param>
  /// <param name="lowercase">`true` if the hexadecimal characters should be lowercase; `false` if they should be uppercase. The default is `false`.</param>
  public static void GetHexString(Span<char> destination, bool lowercase = false);

  /// <summary>Generates a random integer between 0 (inclusive) and a specified exclusive upper bound using a cryptographically strong random number generator.</summary>
  /// <param name="toExclusive">The exclusive upper bound of the random range.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `toExclusive` parameter is less than or equal to 0.</exception>
  /// <returns>A random integer between 0 (inclusive) and `toExclusive` (exclusive).</returns>
  public static int GetInt32(int toExclusive);

  /// <summary>Generates a random integer between a specified inclusive lower bound and a specified exclusive upper bound using a cryptographically strong random number generator.</summary>
  /// <param name="fromInclusive">The inclusive lower bound of the random range.</param>
  /// <param name="toExclusive">The exclusive upper bound of the random range.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `toExclusive` parameter is less than or equal to the `fromInclusive` parameter.</exception>
  /// <returns>A random integer between `fromInclusive` (inclusive) and `toExclusive` (exclusive).</returns>
  public static int GetInt32(int fromInclusive, int toExclusive);

  /// <summary>Creates an array populated with items chosen at random from choices.</summary>
  /// <param name="choices">The items to use to populate the array.</param>
  /// <param name="length">The length of array to return populated with items.</param>
  /// <exception cref="T:System.ArgumentException">`choices` is empty.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is not zero or a positive number.</exception>
  /// <returns>An array populated with random choices.</returns>
  public static T[] GetItems<T>(ReadOnlySpan<T> choices, int length);

  /// <summary>Fills the elements of a specified span with items chosen at random from the provided set of choices.</summary>
  /// <param name="choices">The items to use to fill the buffer.</param>
  /// <param name="destination">The buffer to receive the items.</param>
  /// <exception cref="T:System.ArgumentException">`choices` is empty.</exception>
  public static void GetItems<T>(ReadOnlySpan<T> choices, Span<T> destination);

  /// <summary>When overridden in a derived class, fills an array of bytes with a cryptographically strong random sequence of nonzero values.</summary>
  /// <param name="data">The array to fill with cryptographically strong random nonzero bytes.</param>
  public void GetNonZeroBytes(byte[] data);

  /// <summary>Fills a byte span with a cryptographically strong random sequence of nonzero values.</summary>
  /// <param name="data">The span to fill with cryptographically strong random nonzero bytes.</param>
  public void GetNonZeroBytes(Span<byte> data);

  /// <summary>Creates a string populated with characters chosen at random from choices.</summary>
  /// <param name="choices">The characters to use to populate the string.</param>
  /// <param name="length">The length of string to return.</param>
  /// <exception cref="T:System.ArgumentException">`choices` is empty.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is not zero or a positive number.</exception>
  /// <returns>A string populated with random choices.</returns>
  public static string GetString(ReadOnlySpan<char> choices, int length);

  /// <summary>Performs an in-place shuffle of a span using cryptographically random number generation.</summary>
  /// <param name="values">The span to shuffle.</param>
  public static void Shuffle<T>(Span<T> values);
}
