using System.ComponentModel;

/// <summary>Represents a collection of `System.ComponentModel.PropertyDescriptor` objects.</summary>
public class PropertyDescriptorCollection {

  /// <summary>Specifies an empty collection that you can use instead of creating a new one with no items. This `static` field is read-only.</summary>
  public static PropertyDescriptorCollection Empty;

  /// <summary>Gets the number of property descriptors in the collection.</summary>
  /// <returns>The number of property descriptors in the collection.</returns>
  public int Count { get; }

  /// <summary>Gets or sets the `System.ComponentModel.PropertyDescriptor` at the specified index number.</summary>
  /// <param name="index">The zero-based index of the `System.ComponentModel.PropertyDescriptor` to get or set.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The `index` parameter is not a valid index for `System.ComponentModel.PropertyDescriptorCollection.Item(System.Int32)`.</exception>
  /// <returns>The `System.ComponentModel.PropertyDescriptor` with the specified index number.</returns>
  public PropertyDescriptor Item { get; }

  /// <summary>Gets or sets the `System.ComponentModel.PropertyDescriptor` with the specified name.</summary>
  /// <param name="name">The name of the `System.ComponentModel.PropertyDescriptor` to get from the collection.</param>
  /// <returns>The `System.ComponentModel.PropertyDescriptor` with the specified name, or `null` if the property does not exist.</returns>
  public PropertyDescriptor Item { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.PropertyDescriptorCollection` class.</summary>
  /// <param name="properties">An array of type `System.ComponentModel.PropertyDescriptor` that provides the properties for this collection.</param>
  public PropertyDescriptorCollection(PropertyDescriptor[] properties);

  /// <summary>Initializes a new instance of the `System.ComponentModel.PropertyDescriptorCollection` class, which is optionally read-only.</summary>
  /// <param name="properties">An array of type `System.ComponentModel.PropertyDescriptor` that provides the properties for this collection.</param>
  /// <param name="readOnly">If `true`, specifies that the collection cannot be modified.</param>
  public PropertyDescriptorCollection(PropertyDescriptor[] properties, bool readOnly);

  /// <summary>Adds the specified `System.ComponentModel.PropertyDescriptor` to the collection.</summary>
  /// <param name="value">The `System.ComponentModel.PropertyDescriptor` to add to the collection.</param>
  /// <exception cref="T:System.NotSupportedException">The collection is read-only.</exception>
  /// <returns>The index of the `System.ComponentModel.PropertyDescriptor` that was added to the collection.</returns>
  public int Add(PropertyDescriptor value);

  /// <summary>Removes all `System.ComponentModel.PropertyDescriptor` objects from the collection.</summary>
  /// <exception cref="T:System.NotSupportedException">The collection is read-only.</exception>
  public void Clear();

  /// <summary>Returns whether the collection contains the given `System.ComponentModel.PropertyDescriptor`.</summary>
  /// <param name="value">The `System.ComponentModel.PropertyDescriptor` to find in the collection.</param>
  /// <returns>`true` if the collection contains the given `System.ComponentModel.PropertyDescriptor`; otherwise, `false`.</returns>
  public bool Contains(PropertyDescriptor value);

  /// <summary>Copies the entire collection to an array, starting at the specified index number.</summary>
  /// <param name="array">An array of `System.ComponentModel.PropertyDescriptor` objects to copy elements of the collection to.</param>
  /// <param name="index">The index of the `array` parameter at which copying begins.</param>
  public void CopyTo(Array array, int index);

  /// <summary>Returns the `System.ComponentModel.PropertyDescriptor` with the specified name, using a Boolean to indicate whether to ignore case.</summary>
  /// <param name="name">The name of the `System.ComponentModel.PropertyDescriptor` to return from the collection.</param>
  /// <param name="ignoreCase">`true` if you want to ignore the case of the property name; otherwise, `false`.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptor` with the specified name, or `null` if the property does not exist.</returns>
  public PropertyDescriptor Find(string name, bool ignoreCase);

  /// <summary>Returns an enumerator for this class.</summary>
  /// <returns>An enumerator of type `System.Collections.IEnumerator`.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Returns the index of the given `System.ComponentModel.PropertyDescriptor`.</summary>
  /// <param name="value">The `System.ComponentModel.PropertyDescriptor` to return the index of.</param>
  /// <returns>The index of the given `System.ComponentModel.PropertyDescriptor`.</returns>
  public int IndexOf(PropertyDescriptor value);

  /// <summary>Adds the `System.ComponentModel.PropertyDescriptor` to the collection at the specified index number.</summary>
  /// <param name="index">The index at which to add the `value` parameter to the collection.</param>
  /// <param name="value">The `System.ComponentModel.PropertyDescriptor` to add to the collection.</param>
  /// <exception cref="T:System.NotSupportedException">The collection is read-only.</exception>
  public void Insert(int index, PropertyDescriptor value);

  /// <summary>Removes the specified `System.ComponentModel.PropertyDescriptor` from the collection.</summary>
  /// <param name="value">The `System.ComponentModel.PropertyDescriptor` to remove from the collection.</param>
  /// <exception cref="T:System.NotSupportedException">The collection is read-only.</exception>
  public void Remove(PropertyDescriptor value);

  /// <summary>Removes the `System.ComponentModel.PropertyDescriptor` at the specified index from the collection.</summary>
  /// <param name="index">The index of the `System.ComponentModel.PropertyDescriptor` to remove from the collection.</param>
  /// <exception cref="T:System.NotSupportedException">The collection is read-only.</exception>
  public void RemoveAt(int index);

  /// <summary>Sorts the members of this collection, using the default sort for this collection, which is usually alphabetical.</summary>
  /// <returns>A new `System.ComponentModel.PropertyDescriptorCollection` that contains the sorted `System.ComponentModel.PropertyDescriptor` objects.</returns>
  public PropertyDescriptorCollection Sort();

  /// <summary>Sorts the members of this collection, using the specified `System.Collections.IComparer`.</summary>
  /// <param name="comparer">A comparer to use to sort the `System.ComponentModel.PropertyDescriptor` objects in this collection.</param>
  /// <returns>A new `System.ComponentModel.PropertyDescriptorCollection` that contains the sorted `System.ComponentModel.PropertyDescriptor` objects.</returns>
  public PropertyDescriptorCollection Sort(IComparer comparer);

  /// <summary>Sorts the members of this collection. The specified order is applied first, followed by the default sort for this collection, which is usually alphabetical.</summary>
  /// <param name="names">An array of strings describing the order in which to sort the `System.ComponentModel.PropertyDescriptor` objects in this collection.</param>
  /// <returns>A new `System.ComponentModel.PropertyDescriptorCollection` that contains the sorted `System.ComponentModel.PropertyDescriptor` objects.</returns>
  public PropertyDescriptorCollection Sort(string[] names);

  /// <summary>Sorts the members of this collection. The specified order is applied first, followed by the sort using the specified `System.Collections.IComparer`.</summary>
  /// <param name="names">An array of strings describing the order in which to sort the `System.ComponentModel.PropertyDescriptor` objects in this collection.</param>
  /// <param name="comparer">A comparer to use to sort the `System.ComponentModel.PropertyDescriptor` objects in this collection.</param>
  /// <returns>A new `System.ComponentModel.PropertyDescriptorCollection` that contains the sorted `System.ComponentModel.PropertyDescriptor` objects.</returns>
  public PropertyDescriptorCollection Sort(string[] names, IComparer comparer);
}
