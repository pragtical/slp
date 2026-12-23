using System;

/// <summary>Combines the hash code for multiple values into a single hash code.</summary>
public struct HashCode {

  /// <summary>Adds a span of bytes to the hash code.</summary>
  /// <param name="value">The span to add.</param>
  public void AddBytes(ReadOnlySpan<byte> value);

  /// <summary>Adds a single value to the hash code.</summary>
  /// <param name="value">The value to add to the hash code.</param>
  public void Add<T>(T value);

  /// <summary>Adds a single value to the hash code, specifying the type that provides the hash code function.</summary>
  /// <param name="value">The value to add to the hash code.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` to use to calculate the hash code. This value can be a null reference (Nothing in Visual Basic), which will use the default equality comparer for `T`.</param>
  public void Add<T>(T value, IEqualityComparer<T> comparer);

  /// <summary>Diffuses the hash code returned by the specified value.</summary>
  /// <param name="value1">The value to add to the hash code.</param>
  /// <returns>The hash code that represents the single value.</returns>
  public static int Combine<T1>(T1 value1);

  /// <summary>Combines two values into a hash code.</summary>
  /// <param name="value1">The first value to combine into the hash code.</param>
  /// <param name="value2">The second value to combine into the hash code.</param>
  /// <returns>The hash code that represents the two values.</returns>
  public static int Combine<T1,T2>(T1 value1, T2 value2);

  /// <summary>Combines three values into a hash code.</summary>
  /// <param name="value1">The first value to combine into the hash code.</param>
  /// <param name="value2">The second value to combine into the hash code.</param>
  /// <param name="value3">The third value to combine into the hash code.</param>
  /// <returns>The hash code that represents the three values.</returns>
  public static int Combine<T1,T2,T3>(T1 value1, T2 value2, T3 value3);

  /// <summary>Combines four values into a hash code.</summary>
  /// <param name="value1">The first value to combine into the hash code.</param>
  /// <param name="value2">The second value to combine into the hash code.</param>
  /// <param name="value3">The third value to combine into the hash code.</param>
  /// <param name="value4">The fourth value to combine into the hash code.</param>
  /// <returns>The hash code that represents the four values.</returns>
  public static int Combine<T1,T2,T3,T4>(T1 value1, T2 value2, T3 value3, T4 value4);

  /// <summary>Combines five values into a hash code.</summary>
  /// <param name="value1">The first value to combine into the hash code.</param>
  /// <param name="value2">The second value to combine into the hash code.</param>
  /// <param name="value3">The third value to combine into the hash code.</param>
  /// <param name="value4">The fourth value to combine into the hash code.</param>
  /// <param name="value5">The fifth value to combine into the hash code.</param>
  /// <returns>The hash code that represents the five values.</returns>
  public static int Combine<T1,T2,T3,T4,T5>(T1 value1, T2 value2, T3 value3, T4 value4, T5 value5);

  /// <summary>Combines six values into a hash code.</summary>
  /// <param name="value1">The first value to combine into the hash code.</param>
  /// <param name="value2">The second value to combine into the hash code.</param>
  /// <param name="value3">The third value to combine into the hash code.</param>
  /// <param name="value4">The fourth value to combine into the hash code.</param>
  /// <param name="value5">The fifth value to combine into the hash code.</param>
  /// <param name="value6">The sixth value to combine into the hash code.</param>
  /// <returns>The hash code that represents the six values.</returns>
  public static int Combine<T1,T2,T3,T4,T5,T6>(T1 value1, T2 value2, T3 value3, T4 value4, T5 value5, T6 value6);

  /// <summary>Combines seven values into a hash code.</summary>
  /// <param name="value1">The first value to combine into the hash code.</param>
  /// <param name="value2">The second value to combine into the hash code.</param>
  /// <param name="value3">The third value to combine into the hash code.</param>
  /// <param name="value4">The fourth value to combine into the hash code.</param>
  /// <param name="value5">The fifth value to combine into the hash code.</param>
  /// <param name="value6">The sixth value to combine into the hash code.</param>
  /// <param name="value7">The seventh value to combine into the hash code.</param>
  /// <returns>The hash code that represents the seven values.</returns>
  public static int Combine<T1,T2,T3,T4,T5,T6,T7>(T1 value1, T2 value2, T3 value3, T4 value4, T5 value5, T6 value6, T7 value7);

  /// <summary>Combines eight values into a hash code.</summary>
  /// <param name="value1">The first value to combine into the hash code.</param>
  /// <param name="value2">The second value to combine into the hash code.</param>
  /// <param name="value3">The third value to combine into the hash code.</param>
  /// <param name="value4">The fourth value to combine into the hash code.</param>
  /// <param name="value5">The fifth value to combine into the hash code.</param>
  /// <param name="value6">The sixth value to combine into the hash code.</param>
  /// <param name="value7">The seventh value to combine into the hash code.</param>
  /// <param name="value8">The eighth value to combine into the hash code.</param>
  /// <returns>The hash code that represents the eight values.</returns>
  public static int Combine<T1,T2,T3,T4,T5,T6,T7,T8>(T1 value1, T2 value2, T3 value3, T4 value4, T5 value5, T6 value6, T7 value7, T8 value8);

  /// <summary>This method is not supported and should not be called.</summary>
  /// <param name="obj">Ignored.</param>
  /// <exception cref="T:System.NotSupportedException">Always thrown when this method is called.</exception>
  /// <returns>This method will always throw a `System.NotSupportedException`.</returns>
  public bool Equals(object obj);

  /// <summary>This method is not supported and should not be called.</summary>
  /// <exception cref="T:System.NotSupportedException">Always thrown when this method is called.</exception>
  /// <returns>This method will always throw a `System.NotSupportedException`.</returns>
  public int GetHashCode();

  /// <summary>Calculates the final hash code after consecutive `erload:System.HashCode.Add` invocations.</summary>
  /// <returns>The calculated hash code.</returns>
  public int ToHashCode();
}
