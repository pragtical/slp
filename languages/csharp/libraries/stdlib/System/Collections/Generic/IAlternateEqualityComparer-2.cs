using System.Collections.Generic;

/// <summary>Implemented by an `System.Collections.Generic.IEqualityComparer` to support comparing a `TAlternate` instance with a `T` instance.</summary>
public interface IAlternateEqualityComparer<TAlternate,T> {

  /// <summary>Determines whether the specified `alternate` equals the specified `other`.</summary>
  /// <param name="alternate">The instance of type `TAlternate` to compare.</param>
  /// <param name="other">The instance of type `T` to compare.</param>
  /// <returns>`true` if the specified instances are equal; otherwise, `false`.</returns>
  public bool Equals(TAlternate alternate, T other);

  /// <summary>Returns a hash code for the specified alternate instance.</summary>
  /// <param name="alternate">The instance of type `TAlternate` for which to get a hash code.</param>
  /// <returns>A hash code for the specified instance.</returns>
  public int GetHashCode(TAlternate alternate);

  /// <summary>Creates a `T` that is considered by `System.Collections.Generic.IAlternateEqualityComparer.Equals(,)` to be equal to the specified `alternate`.</summary>
  /// <param name="alternate">The instance of type `TAlternate` for which an equal `T` is required.</param>
  /// <returns>A `T` considered equal to the specified `alternate`.</returns>
  public T Create(TAlternate alternate);
}
