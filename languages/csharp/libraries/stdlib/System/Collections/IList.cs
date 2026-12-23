using System.Collections;

/// <summary>Represents a non-generic collection of objects that can be individually accessed by index.</summary>
public interface IList {

  /// <summary>Gets a value indicating whether the `System.Collections.IList` has a fixed size.</summary>
  /// <returns>`true` if the `System.Collections.IList` has a fixed size; otherwise, `false`.</returns>
  public bool IsFixedSize { get; }

  /// <summary>Gets a value indicating whether the `System.Collections.IList` is read-only.</summary>
  /// <returns>`true` if the `System.Collections.IList` is read-only; otherwise, `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets or sets the element at the specified index.</summary>
  /// <param name="index">The zero-based index of the element to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is not a valid index in the `System.Collections.IList`.</exception>
  /// <exception cref="T:System.NotSupportedException">The property is set and the `System.Collections.IList` is read-only.</exception>
  /// <returns>The element at the specified index.</returns>
  public object Item { get; set; }

  /// <summary>Adds an item to the `System.Collections.IList`.</summary>
  /// <param name="value">The object to add to the `System.Collections.IList`.</param>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.IList` is read-only. -or- The `System.Collections.IList` has a fixed size.</exception>
  /// <returns>The position into which the new element was inserted, or -1 to indicate that the item was not inserted into the collection.</returns>
  public int Add(object value);

  /// <summary>Removes all items from the `System.Collections.IList`.</summary>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.IList` is read-only.</exception>
  public void Clear();

  /// <summary>Determines whether the `System.Collections.IList` contains a specific value.</summary>
  /// <param name="value">The object to locate in the `System.Collections.IList`.</param>
  /// <returns>`true` if the `System.Object` is found in the `System.Collections.IList`; otherwise, `false`.</returns>
  public bool Contains(object value);

  /// <summary>Determines the index of a specific item in the `System.Collections.IList`.</summary>
  /// <param name="value">The object to locate in the `System.Collections.IList`.</param>
  /// <returns>The index of `value` if found in the list; otherwise, -1.</returns>
  public int IndexOf(object value);

  /// <summary>Inserts an item to the `System.Collections.IList` at the specified index.</summary>
  /// <param name="index">The zero-based index at which `value` should be inserted.</param>
  /// <param name="value">The object to insert into the `System.Collections.IList`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is not a valid index in the `System.Collections.IList`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.IList` is read-only. -or- The `System.Collections.IList` has a fixed size.</exception>
  /// <exception cref="T:System.NullReferenceException">`value` is null reference in the `System.Collections.IList`.</exception>
  public void Insert(int index, object value);

  /// <summary>Removes the first occurrence of a specific object from the `System.Collections.IList`.</summary>
  /// <param name="value">The object to remove from the `System.Collections.IList`.</param>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.IList` is read-only. -or- The `System.Collections.IList` has a fixed size.</exception>
  public void Remove(object value);

  /// <summary>Removes the `System.Collections.IList` item at the specified index.</summary>
  /// <param name="index">The zero-based index of the item to remove.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is not a valid index in the `System.Collections.IList`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.IList` is read-only. -or- The `System.Collections.IList` has a fixed size.</exception>
  public void RemoveAt(int index);
}
