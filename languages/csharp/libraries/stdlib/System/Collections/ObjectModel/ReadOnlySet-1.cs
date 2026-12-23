using System.Collections.ObjectModel;

/// <summary>Represents a read-only, generic set of values.</summary>
public class ReadOnlySet<T> {

  /// <summary>Gets the number of elements contained in the `System.Collections.Generic.ICollection`.</summary>
  /// <returns>The number of elements contained in the `System.Collections.Generic.ICollection`.</returns>
  public int Count { get; }

  /// <summary>Gets an empty `System.Collections.ObjectModel.ReadOnlySet`.</summary>
  public static ReadOnlySet<T> Empty { get; }

  /// <summary>Initializes a new instance of the `System.Collections.ObjectModel.ReadOnlySet` class that is a wrapper around the specified set.</summary>
  /// <param name="set">The set to wrap.</param>
  public ReadOnlySet(ISet<T> set);

  /// <summary>Determines whether the `System.Collections.Generic.ICollection` contains a specific value.</summary>
  /// <param name="item">The object to locate in the `System.Collections.Generic.ICollection`.</param>
  /// <returns>`true` if `item` is found in the `System.Collections.Generic.ICollection`; otherwise, `false`.</returns>
  public bool Contains(T item);

  /// <summary>Returns an enumerator that iterates through the collection.</summary>
  /// <returns>An enumerator that can be used to iterate through the collection.</returns>
  public IEnumerator<T> GetEnumerator();

  /// <summary>Determines whether the current set is a proper (strict) subset of a specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set is a proper subset of other; otherwise `false`.</returns>
  public bool IsProperSubsetOf(IEnumerable<T> other);

  /// <summary>Determines whether the current set is a proper (strict) superset of a specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the collection is a proper superset of other; otherwise `false`.</returns>
  public bool IsProperSupersetOf(IEnumerable<T> other);

  /// <summary>Determines whether the current set is a subset of a specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set is a subset of other; otherwise `false`.</returns>
  public bool IsSubsetOf(IEnumerable<T> other);

  /// <summary>Determines whether the current set is a super set of a specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set is a subset of other; otherwise `false`.</returns>
  public bool IsSupersetOf(IEnumerable<T> other);

  /// <summary>Determines whether the current set overlaps with the specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true`if the current set and other share at least one common element; otherwise, `false`.</returns>
  public bool Overlaps(IEnumerable<T> other);

  /// <summary>Determines whether the current set and the specified collection contain the same elements.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set is equal to other; otherwise, `false`.</returns>
  public bool SetEquals(IEnumerable<T> other);
}
