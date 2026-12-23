using System.Collections.Specialized;

/// <summary>Represents a collection of strings.</summary>
public class StringCollection {

  /// <summary>Gets the number of strings contained in the `System.Collections.Specialized.StringCollection`.</summary>
  /// <returns>The number of strings contained in the `System.Collections.Specialized.StringCollection`.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether the `System.Collections.Specialized.StringCollection` is read-only.</summary>
  /// <returns>This property always returns `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets a value indicating whether access to the `System.Collections.Specialized.StringCollection` is synchronized (thread safe).</summary>
  /// <returns>This property always returns `false`.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets or sets the element at the specified index.</summary>
  /// <param name="index">The zero-based index of the entry to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is equal to or greater than `System.Collections.Specialized.StringCollection.Count`.</exception>
  /// <returns>The element at the specified index.</returns>
  public string Item { get; set; }

  /// <summary>Gets an object that can be used to synchronize access to the `System.Collections.Specialized.StringCollection`.</summary>
  /// <returns>An object that can be used to synchronize access to the `System.Collections.Specialized.StringCollection`.</returns>
  public object SyncRoot { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.StringCollection` class.</summary>
  public StringCollection();

  /// <summary>Adds a string to the end of the `System.Collections.Specialized.StringCollection`.</summary>
  /// <param name="value">The string to add to the end of the `System.Collections.Specialized.StringCollection`. The value can be `null`.</param>
  /// <returns>The zero-based index at which the new element is inserted.</returns>
  public int Add(string value);

  /// <summary>Copies the elements of a string array to the end of the `System.Collections.Specialized.StringCollection`.</summary>
  /// <param name="value">An array of strings to add to the end of the `System.Collections.Specialized.StringCollection`. The array itself can not be `null` but it can contain elements that are `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  public void AddRange(string[] value);

  /// <summary>Removes all the strings from the `System.Collections.Specialized.StringCollection`.</summary>
  public void Clear();

  /// <summary>Determines whether the specified string is in the `System.Collections.Specialized.StringCollection`.</summary>
  /// <param name="value">The string to locate in the `System.Collections.Specialized.StringCollection`. The value can be `null`.</param>
  /// <returns>`true` if `value` is found in the `System.Collections.Specialized.StringCollection`; otherwise, `false`.</returns>
  public bool Contains(string value);

  /// <summary>Copies the entire `System.Collections.Specialized.StringCollection` values to a one-dimensional array of strings, starting at the specified index of the target array.</summary>
  /// <param name="array">The one-dimensional array of strings that is the destination of the elements copied from `System.Collections.Specialized.StringCollection`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in the source `System.Collections.Specialized.StringCollection` is greater than the available space from `index` to the end of the destination `array`.</exception>
  /// <exception cref="T:System.InvalidCastException">The type of the source `System.Collections.Specialized.StringCollection` cannot be cast automatically to the type of the destination `array`.</exception>
  public void CopyTo(string[] array, int index);

  /// <summary>Returns a `System.Collections.Specialized.StringEnumerator` that iterates through the `System.Collections.Specialized.StringCollection`.</summary>
  /// <returns>A `System.Collections.Specialized.StringEnumerator` for the `System.Collections.Specialized.StringCollection`.</returns>
  public StringEnumerator GetEnumerator();

  /// <summary>Searches for the specified string and returns the zero-based index of the first occurrence within the `System.Collections.Specialized.StringCollection`.</summary>
  /// <param name="value">The string to locate. The value can be `null`.</param>
  /// <returns>The zero-based index of the first occurrence of `value` in the `System.Collections.Specialized.StringCollection`, if found; otherwise, -1.</returns>
  public int IndexOf(string value);

  /// <summary>Inserts a string into the `System.Collections.Specialized.StringCollection` at the specified index.</summary>
  /// <param name="index">The zero-based index at which `value` is inserted.</param>
  /// <param name="value">The string to insert. The value can be `null`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` greater than `System.Collections.Specialized.StringCollection.Count`.</exception>
  public void Insert(int index, string value);

  /// <summary>Removes the first occurrence of a specific string from the `System.Collections.Specialized.StringCollection`.</summary>
  /// <param name="value">The string to remove from the `System.Collections.Specialized.StringCollection`. The value can be `null`.</param>
  public void Remove(string value);

  /// <summary>Removes the string at the specified index of the `System.Collections.Specialized.StringCollection`.</summary>
  /// <param name="index">The zero-based index of the string to remove.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is equal to or greater than `System.Collections.Specialized.StringCollection.Count`.</exception>
  public void RemoveAt(int index);
}
