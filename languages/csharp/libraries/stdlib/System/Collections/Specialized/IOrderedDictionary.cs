using System.Collections.Specialized;

/// <summary>Represents an indexed collection of key/value pairs.</summary>
public interface IOrderedDictionary {

  /// <summary>Gets or sets the element at the specified index.</summary>
  /// <param name="index">The zero-based index of the element to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0. -or- `index` is equal to or greater than `System.Collections.ICollection.Count`.</exception>
  /// <returns>The element at the specified index.</returns>
  public object Item { get; set; }

  /// <summary>Returns an enumerator that iterates through the `System.Collections.Specialized.IOrderedDictionary` collection.</summary>
  /// <returns>An `System.Collections.IDictionaryEnumerator` for the entire `System.Collections.Specialized.IOrderedDictionary` collection.</returns>
  public IDictionaryEnumerator GetEnumerator();

  /// <summary>Inserts a key/value pair into the collection at the specified index.</summary>
  /// <param name="index">The zero-based index at which the key/value pair should be inserted.</param>
  /// <param name="key">The object to use as the key of the element to add.</param>
  /// <param name="value">The object to use as the value of the element to add. The value can be `null`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0. -or- `index` is greater than `System.Collections.ICollection.Count`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">An element with the same key already exists in the `System.Collections.Specialized.IOrderedDictionary` collection.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Specialized.IOrderedDictionary` collection is read-only. -or- The `System.Collections.Specialized.IOrderedDictionary` collection has a fixed size.</exception>
  public void Insert(int index, object key, object value);

  /// <summary>Removes the element at the specified index.</summary>
  /// <param name="index">The zero-based index of the element to remove.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0. -or- `index` is equal to or greater than `System.Collections.ICollection.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Specialized.IOrderedDictionary` collection is read-only. -or- The `System.Collections.Specialized.IOrderedDictionary` collection has a fixed size.</exception>
  public void RemoveAt(int index);
}
