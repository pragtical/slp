using System.Collections.Generic;

/// <summary>Represents a collection of objects that can be individually accessed by index.</summary>
public interface IList<T> {

  /// <summary>Gets or sets the element at the specified index.</summary>
  /// <param name="index">The zero-based index of the element to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is not a valid index in the `System.Collections.Generic.IList`.</exception>
  /// <exception cref="T:System.NotSupportedException">The property is set and the `System.Collections.Generic.IList` is read-only.</exception>
  /// <returns>The element at the specified index.</returns>
  public T Item { get; set; }

  /// <summary>Determines the index of a specific item in the `System.Collections.Generic.IList`.</summary>
  /// <param name="item">The object to locate in the `System.Collections.Generic.IList`.</param>
  /// <returns>The index of `item` if found in the list; otherwise, -1.</returns>
  public int IndexOf(T item);

  /// <summary>Inserts an item to the `System.Collections.Generic.IList` at the specified index.</summary>
  /// <param name="index">The zero-based index at which `item` should be inserted.</param>
  /// <param name="item">The object to insert into the `System.Collections.Generic.IList`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is not a valid index in the `System.Collections.Generic.IList`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Generic.IList` is read-only.</exception>
  public void Insert(int index, T item);

  /// <summary>Removes the `System.Collections.Generic.IList` item at the specified index.</summary>
  /// <param name="index">The zero-based index of the item to remove.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is not a valid index in the `System.Collections.Generic.IList`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Generic.IList` is read-only.</exception>
  public void RemoveAt(int index);
}
