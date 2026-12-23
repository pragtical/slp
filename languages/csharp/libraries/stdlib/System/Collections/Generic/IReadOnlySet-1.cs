using System.Collections.Generic;

/// <summary>Provides a readonly abstraction of a set.</summary>
public interface IReadOnlySet<T> {

  /// <summary>Determines if the set contains a specific item.</summary>
  /// <param name="item">The item to check if the set contains.</param>
  /// <returns>`true` if found; otherwise `false`.</returns>
  public bool Contains(T item);

  /// <summary>Determines whether the current set is a proper (strict) subset of a specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  /// <returns>`true` if the current set is a proper subset of other; otherwise `false`.</returns>
  public bool IsProperSubsetOf(IEnumerable<T> other);

  /// <summary>Determines whether the current set is a proper (strict) superset of a specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  /// <returns>`true` if the collection is a proper superset of other; otherwise `false`.</returns>
  public bool IsProperSupersetOf(IEnumerable<T> other);

  /// <summary>Determine whether the current set is a subset of a specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  /// <returns>`true` if the current set is a subset of other; otherwise `false`.</returns>
  public bool IsSubsetOf(IEnumerable<T> other);

  /// <summary>Determine whether the current set is a super set of a specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  /// <returns>`true` if the current set is a super set of other; otherwise `false`.</returns>
  public bool IsSupersetOf(IEnumerable<T> other);

  /// <summary>Determines whether the current set overlaps with the specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  /// <returns>`true`if the current set and other share at least one common element; otherwise, `false`.</returns>
  public bool Overlaps(IEnumerable<T> other);

  /// <summary>Determines whether the current set and the specified collection contain the same elements.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  /// <returns>`true` if the current set is equal to other; otherwise, `false`.</returns>
  public bool SetEquals(IEnumerable<T> other);
}
