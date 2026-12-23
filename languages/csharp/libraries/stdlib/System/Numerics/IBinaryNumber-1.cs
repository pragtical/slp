using System.Numerics;

/// <summary>Defines a number that is represented in a base-2 format.</summary>
public interface IBinaryNumber<TSelf> {

  /// <summary>Gets an instance of the binary type in which all bits are set.</summary>
  public static TSelf AllBitsSet { get; }

  /// <summary>Determines if a value is a power of two.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is a power of two; otherwise, `false`.</returns>
  public static bool IsPow2(TSelf value);

  /// <summary>Computes the log2 of a value.</summary>
  /// <param name="value">The value whose log2 is to be computed.</param>
  /// <returns>The log2 of `value`.</returns>
  public static TSelf Log2(TSelf value);
}
