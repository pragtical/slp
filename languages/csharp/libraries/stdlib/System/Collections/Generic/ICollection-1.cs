using System.Collections.Generic;

/// <summary>Defines methods to manipulate generic collections.</summary>
public interface ICollection<T> {

  /// <summary>Gets the number of elements contained in the `System.Collections.Generic.ICollection`.</summary>
  /// <returns>The number of elements contained in the `System.Collections.Generic.ICollection`.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether the `System.Collections.Generic.ICollection` is read-only.</summary>
  /// <returns>`true` if the `System.Collections.Generic.ICollection` is read-only; otherwise, `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Adds an item to the `System.Collections.Generic.ICollection`.</summary>
  /// <param name="item">The object to add to the `System.Collections.Generic.ICollection`.</param>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Generic.ICollection` is read-only.</exception>
  public void Add(T item);

  /// <summary>Removes all items from the `System.Collections.Generic.ICollection`.</summary>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Generic.ICollection` is read-only.</exception>
  public void Clear();

  /// <summary>Determines whether the `System.Collections.Generic.ICollection` contains a specific value.</summary>
  /// <param name="item">The object to locate in the `System.Collections.Generic.ICollection`.</param>
  /// <returns>`true` if `item` is found in the `System.Collections.Generic.ICollection`; otherwise, `false`.</returns>
  public bool Contains(T item);

  /// <summary>Copies the elements of the `System.Collections.Generic.ICollection` to an `System.Array`, starting at a particular `System.Array` index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.Generic.ICollection`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`arrayIndex` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source `System.Collections.Generic.ICollection` is greater than the available space from `arrayIndex` to the end of the destination `array`.</exception>
  public void CopyTo(T[] array, int arrayIndex);

  /// <summary>Removes the first occurrence of a specific object from the `System.Collections.Generic.ICollection`.</summary>
  /// <param name="item">The object to remove from the `System.Collections.Generic.ICollection`.</param>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Generic.ICollection` is read-only.</exception>
  /// <returns>`true` if `item` was successfully removed from the `System.Collections.Generic.ICollection`; otherwise, `false`. This method also returns `false` if `item` is not found in the original `System.Collections.Generic.ICollection`.</returns>
  public bool Remove(T item);
}
