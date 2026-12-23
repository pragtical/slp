using System.Runtime.Intrinsics;

/// <summary>Represents a 256-bit vector of a specified numeric type that is suitable for low-level optimization of parallel algorithms.</summary>
public struct Vector256<T> {

  /// <summary>Gets a new `System.Runtime.Intrinsics.Vector256` with all bits set to 1.</summary>
  /// <exception cref="T:System.NotSupportedException">The type of the current instance (`T`) is not supported.</exception>
  public static Vector256<T> AllBitsSet { get; }

  /// <summary>Gets the number of `T` that are in a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <exception cref="T:System.NotSupportedException">The type of the current instance (`T`) is not supported.</exception>
  public static int Count { get; }

  /// <summary>Gets a new `System.Runtime.Intrinsics.Vector256` with the elements set to their index.</summary>
  /// <exception cref="T:System.NotSupportedException">The type of the vector (`T`) is not supported.</exception>
  public static Vector256<T> Indices { get; }

  /// <summary>Gets a value that indicates whether `T` is supported.</summary>
  /// <returns>`true` if `T` is supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>Gets a new `System.Runtime.Intrinsics.Vector256` with all elements initialized to one.</summary>
  /// <exception cref="T:System.NotSupportedException">The type of the current instance (`T`) is not supported.</exception>
  public static Vector256<T> One { get; }

  /// <summary>Gets a new `System.Runtime.Intrinsics.Vector256` with all elements initialized to zero.</summary>
  /// <exception cref="T:System.NotSupportedException">The type of the current instance (`T`) is not supported.</exception>
  public static Vector256<T> Zero { get; }

  /// <summary>Gets the element at the specified index.</summary>
  /// <param name="index">The index of the element to get.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than the number of elements.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of the vector (`T`) is not supported.</exception>
  /// <returns>The value of the element at `index`.</returns>
  public T Item { get; }

  /// <summary>Determines whether the specified object is equal to the current instance.</summary>
  /// <param name="obj">The object to compare with the current instance.</param>
  /// <exception cref="T:System.NotSupportedException">The type of the current instance (`T`) is not supported.</exception>
  /// <returns>`true` if `obj` is a `System.Runtime.Intrinsics.Vector256` and is equal to the current instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Determines whether the specified `System.Runtime.Intrinsics.Vector256` is equal to the current instance.</summary>
  /// <param name="other">The `System.Runtime.Intrinsics.Vector256` to compare with the current instance.</param>
  /// <exception cref="T:System.NotSupportedException">The type of the current instance (`T`) is not supported.</exception>
  /// <returns>`true` if `other` is equal to the current instance; otherwise, `false`.</returns>
  public bool Equals(Vector256<T> other);

  /// <summary>Gets the hash code for the instance.</summary>
  /// <exception cref="T:System.NotSupportedException">The type of the current instance (`T`) is not supported.</exception>
  /// <returns>The hash code for the instance.</returns>
  public int GetHashCode();

  /// <summary>Converts the current instance to an equivalent string representation.</summary>
  /// <exception cref="T:System.NotSupportedException">The type of the current instance (`T`) is not supported.</exception>
  /// <returns>An equivalent string representation of the current instance.</returns>
  public string ToString();
}
