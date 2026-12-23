using System.Collections;

/// <summary>Defines methods to support the comparison of objects for structural equality.</summary>
public interface IStructuralEquatable {

  /// <summary>Determines whether an object is structurally equal to the current instance.</summary>
  /// <param name="other">The object to compare with the current instance.</param>
  /// <param name="comparer">An object that determines whether the current instance and `other` are equal.</param>
  /// <returns>`true` if the two objects are equal; otherwise, `false`.</returns>
  public bool Equals(object other, IEqualityComparer comparer);

  /// <summary>Returns a hash code for the current instance.</summary>
  /// <param name="comparer">An object that computes the hash code of the current object.</param>
  /// <returns>The hash code for the current instance.</returns>
  public int GetHashCode(IEqualityComparer comparer);
}
