using System.Collections.Generic;

/// <summary>An `System.Collections.Generic.IEqualityComparer` that uses reference equality (`System.Object.ReferenceEquals(System.Object,System.Object)`) instead of value equality (`System.Object.Equals(System.Object)`) when comparing two object instances.</summary>
public class ReferenceEqualityComparer {

  /// <summary>Gets the singleton `System.Collections.Generic.ReferenceEqualityComparer` instance.</summary>
  public static ReferenceEqualityComparer Instance { get; }

  /// <summary>Determines whether two object references refer to the same object instance.</summary>
  /// <param name="x">The first object to compare.</param>
  /// <param name="y">The second object to compare.</param>
  /// <returns>`true` if both `x` and `y` refer to the same object instance or if both are `null`; otherwise, `false`.</returns>
  public bool Equals(object x, object y);

  /// <summary>Returns a hash code for the specified object. The returned hash code is based on the object identity, not on the contents of the object.</summary>
  /// <param name="obj">The object for which to retrieve the hash code.</param>
  /// <returns>A hash code for the identity of `obj`.</returns>
  public int GetHashCode(object obj);
}
