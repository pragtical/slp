using System.Collections;

/// <summary>Defines methods to support the comparison of objects for equality.</summary>
public interface IEqualityComparer {

  /// <summary>Determines whether the specified objects are equal.</summary>
  /// <param name="x">The first object to compare.</param>
  /// <param name="y">The second object to compare.</param>
  /// <exception cref="T:System.ArgumentException">`x` and `y` are of different types and neither one can handle comparisons with the other.</exception>
  /// <returns>`true` if the specified objects are equal; otherwise, `false`.</returns>
  public bool Equals(object x, object y);

  /// <summary>Returns a hash code for the specified object.</summary>
  /// <param name="obj">The `System.Object` for which a hash code is to be returned.</param>
  /// <exception cref="T:System.ArgumentNullException">The type of `obj` is a reference type and `obj` is `null`.</exception>
  /// <returns>A hash code for the specified object.</returns>
  public int GetHashCode(object obj);
}
