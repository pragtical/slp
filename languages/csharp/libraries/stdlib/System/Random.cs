using System;

/// <summary>Represents a pseudo-random number generator, which is an algorithm that produces a sequence of numbers that meet certain statistical requirements for randomness.</summary>
public class Random {

  /// <summary>Provides a thread-safe `System.Random` instance that may be used concurrently from any thread.</summary>
  /// <returns>A `System.Random` instance.</returns>
  public static Random Shared { get; }

  /// <summary>Initializes a new instance of the `System.Random` class using a default seed value.</summary>
  public Random();

  /// <summary>Initializes a new instance of the `System.Random` class, using the specified seed value.</summary>
  /// <param name="Seed">A number used to calculate a starting value for the pseudo-random number sequence. If a negative number is specified, the absolute value of the number is used.</param>
  public Random(int Seed);

  /// <summary>Creates a string filled with random hexadecimal characters.</summary>
  /// <param name="stringLength">The length of string to create.</param>
  /// <param name="lowercase">`true` if the hexadecimal characters should be lowercase; `false` if they should be uppercase. The default is `false`.</param>
  /// <returns>A string populated with random hexadecimal characters.</returns>
  public string GetHexString(int stringLength, bool lowercase = false);

  /// <summary>Fills a buffer with random hexadecimal characters.</summary>
  /// <param name="destination">The buffer to receive the characters.</param>
  /// <param name="lowercase">`true` if the hexadecimal characters should be lowercase; `false` if they should be uppercase. The default is `false`.</param>
  public void GetHexString(Span<char> destination, bool lowercase = false);

  /// <summary>Creates an array populated with items chosen at random from the provided set of choices.</summary>
  /// <param name="choices">The items to use to populate the array.</param>
  /// <param name="length">The length of array to return.</param>
  /// <exception cref="T:System.ArgumentException">`choices` is empty.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is not zero or a positive number.</exception>
  /// <returns>An array populated with random items.</returns>
  public T[] GetItems<T>(ReadOnlySpan<T> choices, int length);

  /// <summary>Fills the elements of a specified span with items chosen at random from the provided set of choices.</summary>
  /// <param name="choices">The items to use to populate the span.</param>
  /// <param name="destination">The span to be filled with items.</param>
  /// <exception cref="T:System.ArgumentException">`choices` is empty.</exception>
  public void GetItems<T>(ReadOnlySpan<T> choices, Span<T> destination);

  /// <summary>Creates an array populated with items chosen at random from the provided set of choices.</summary>
  /// <param name="choices">The items to use to populate the array.</param>
  /// <param name="length">The length of array to return.</param>
  /// <exception cref="T:System.ArgumentException">`choices` is empty.</exception>
  /// <exception cref="T:System.ArgumentNullException">`choices` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is not zero or a positive number.</exception>
  /// <returns>An array populated with random items.</returns>
  public T[] GetItems<T>(T[] choices, int length);

  /// <summary>Creates a string populated with characters chosen at random from `choices`.</summary>
  /// <param name="choices">The characters to use to populate the string.</param>
  /// <param name="length">The length of string to return.</param>
  /// <exception cref="T:System.ArgumentException">`choices` is empty.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is not zero or a positive number.</exception>
  /// <returns>A string populated with items selected at random from `choices`.</returns>
  public string GetString(ReadOnlySpan<char> choices, int length);

  /// <summary>Returns a non-negative random integer.</summary>
  /// <returns>A 32-bit signed integer that is greater than or equal to 0 and less than `System.Int32.MaxValue`.</returns>
  public int Next();

  /// <summary>Returns a non-negative random integer that is less than the specified maximum.</summary>
  /// <param name="maxValue">The exclusive upper bound of the random number to be generated. `maxValue` must be greater than or equal to 0.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`maxValue` is less than 0.</exception>
  /// <returns>A 32-bit signed integer that is greater than or equal to 0, and less than `maxValue`; that is, the range of return values ordinarily includes 0 but not `maxValue`. However, if `maxValue` equals 0, 0 is returned.</returns>
  public int Next(int maxValue);

  /// <summary>Returns a random integer that is within a specified range.</summary>
  /// <param name="minValue">The inclusive lower bound of the random number returned.</param>
  /// <param name="maxValue">The exclusive upper bound of the random number returned. `maxValue` must be greater than or equal to `minValue`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`minValue` is greater than `maxValue`.</exception>
  /// <returns>A 32-bit signed integer greater than or equal to `minValue` and less than `maxValue`; that is, the range of return values includes `minValue` but not `maxValue`. If `minValue` equals `maxValue`, `minValue` is returned.</returns>
  public int Next(int minValue, int maxValue);

  /// <summary>Call `NextBinaryFloat()` to obtain a `T` value.</summary>
  public T NextBinaryFloat<T>();

  /// <summary>Fills the elements of a specified array of bytes with random numbers.</summary>
  /// <param name="buffer">The array to be filled with random numbers.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  public void NextBytes(byte[] buffer);

  /// <summary>Fills the elements of a specified span of bytes with random numbers.</summary>
  /// <param name="buffer">The array to be filled with random numbers.</param>
  public void NextBytes(Span<byte> buffer);

  /// <summary>Returns a random floating-point number that is greater than or equal to 0.0, and less than 1.0.</summary>
  /// <returns>A double-precision floating point number that is greater than or equal to 0.0, and less than 1.0.</returns>
  public double NextDouble();

  /// <summary>Returns a non-negative random integer.</summary>
  /// <returns>A 64-bit signed integer that is greater than or equal to 0 and less than `System.Int64.MaxValue`.</returns>
  public long NextInt64();

  /// <summary>Returns a non-negative random integer that is less than the specified maximum.</summary>
  /// <param name="maxValue">The exclusive upper bound of the random number to be generated. `maxValue` must be greater than or equal to 0.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`maxValue` is less than 0.</exception>
  /// <returns>A 64-bit signed integer that is greater than or equal to 0, and less than `maxValue`; that is, the range of return values ordinarily includes 0 but not `maxValue`. However, if `maxValue` equals 0, `maxValue` is returned.</returns>
  public long NextInt64(long maxValue);

  /// <summary>Returns a random integer that is within a specified range.</summary>
  /// <param name="minValue">The inclusive lower bound of the random number returned.</param>
  /// <param name="maxValue">The exclusive upper bound of the random number returned. `maxValue` must be greater than or equal to `minValue`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`minValue` is greater than `maxValue`.</exception>
  /// <returns>A 64-bit signed integer greater than or equal to `minValue` and less than `maxValue`; that is, the range of return values includes `minValue` but not `maxValue`. If minValue equals `maxValue`, `minValue` is returned.</returns>
  public long NextInt64(long minValue, long maxValue);

  /// <summary>Call `NextInteger()` to obtain a `T` value.</summary>
  public T NextInteger<T>();

  /// <summary>Call `NextInteger(maxValue)` to obtain a `T` value.</summary>
  public T NextInteger<T>(T maxValue);

  /// <summary>Call `NextInteger(minValue, maxValue)` to obtain a `T` value.</summary>
  public T NextInteger<T>(T minValue, T maxValue);

  /// <summary>Returns a random floating-point number that is greater than or equal to 0.0, and less than 1.0.</summary>
  /// <returns>A single-precision floating point number that is greater than or equal to 0.0, and less than 1.0.</returns>
  public float NextSingle();

  /// <summary>Performs an in-place shuffle of a span.</summary>
  /// <param name="values">The span to shuffle.</param>
  public void Shuffle<T>(Span<T> values);

  /// <summary>Performs an in-place shuffle of an array.</summary>
  /// <param name="values">The array to shuffle.</param>
  /// <exception cref="T:System.ArgumentNullException">`values` is `null`.</exception>
  public void Shuffle<T>(T[] values);
}
