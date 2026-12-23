using System.Collections.Generic;

/// <summary>Defines methods to support the comparison of objects for equality.</summary>
public interface IEqualityComparer<T> {

  /// <summary>Determines whether the specified objects are equal.</summary>
  /// <param name="x">The first object of type `T` to compare.</param>
  /// <param name="y">The second object of type `T` to compare.</param>
  /// <returns>`true` if the specified objects are equal; otherwise, `false`.</returns>
  public bool Equals(T x, T y);

  /// <summary>Returns a hash code for the specified object.</summary>
  /// <param name="obj">The `System.Object` for which a hash code is to be returned.</param>
  /// <exception cref="T:System.ArgumentNullException">The type of `obj` is a reference type and `obj` is `null`.</exception>
  /// <returns>A hash code for the specified object.</returns>
  public int GetHashCode(T obj);
}
