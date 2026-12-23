using System.ComponentModel;

/// <summary>Represents a collection of `System.ComponentModel.EventDescriptor` objects.</summary>
public class EventDescriptorCollection {

  /// <summary>Specifies an empty collection to use, rather than creating a new one with no items. This `static` field is read-only.</summary>
  public static EventDescriptorCollection Empty;

  /// <summary>Gets the number of event descriptors in the collection.</summary>
  /// <returns>The number of event descriptors in the collection.</returns>
  public int Count { get; }

  /// <summary>Gets or sets the event with the specified index number.</summary>
  /// <param name="index">The zero-based index number of the `System.ComponentModel.EventDescriptor` to get or set.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">`index` is not a valid index for `System.ComponentModel.EventDescriptorCollection.Item(System.Int32)`.</exception>
  /// <returns>The `System.ComponentModel.EventDescriptor` with the specified index number.</returns>
  public EventDescriptor Item { get; }

  /// <summary>Gets or sets the event with the specified name.</summary>
  /// <param name="name">The name of the `System.ComponentModel.EventDescriptor` to get or set.</param>
  /// <returns>The `System.ComponentModel.EventDescriptor` with the specified name, or `null` if the event does not exist.</returns>
  public EventDescriptor Item { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.EventDescriptorCollection` class with the given array of `System.ComponentModel.EventDescriptor` objects.</summary>
  /// <param name="events">An array of type `System.ComponentModel.EventDescriptor` that provides the events for this collection.</param>
  public EventDescriptorCollection(EventDescriptor[] events);

  /// <summary>Initializes a new instance of the `System.ComponentModel.EventDescriptorCollection` class with the given array of `System.ComponentModel.EventDescriptor` objects. The collection is optionally read-only.</summary>
  /// <param name="events">An array of type `System.ComponentModel.EventDescriptor` that provides the events for this collection.</param>
  /// <param name="readOnly">`true` to specify a read-only collection; otherwise, `false`.</param>
  public EventDescriptorCollection(EventDescriptor[] events, bool readOnly);

  /// <summary>Adds an `System.ComponentModel.EventDescriptor` to the end of the collection.</summary>
  /// <param name="value">An `System.ComponentModel.EventDescriptor` to add to the collection.</param>
  /// <exception cref="T:System.NotSupportedException">The collection is read-only.</exception>
  /// <returns>The position of the `System.ComponentModel.EventDescriptor` within the collection.</returns>
  public int Add(EventDescriptor value);

  /// <summary>Removes all objects from the collection.</summary>
  /// <exception cref="T:System.NotSupportedException">The collection is read-only.</exception>
  public void Clear();

  /// <summary>Returns whether the collection contains the given `System.ComponentModel.EventDescriptor`.</summary>
  /// <param name="value">The `System.ComponentModel.EventDescriptor` to find within the collection.</param>
  /// <returns>`true` if the collection contains the `value` parameter given; otherwise, `false`.</returns>
  public bool Contains(EventDescriptor value);

  /// <summary>Gets the description of the event with the specified name in the collection.</summary>
  /// <param name="name">The name of the event to get from the collection.</param>
  /// <param name="ignoreCase">`true` if you want to ignore the case of the event; otherwise, `false`.</param>
  /// <returns>The `System.ComponentModel.EventDescriptor` with the specified name, or `null` if the event does not exist.</returns>
  public EventDescriptor Find(string name, bool ignoreCase);

  /// <summary>Gets an enumerator for this `System.ComponentModel.EventDescriptorCollection`.</summary>
  /// <returns>An enumerator that implements `System.Collections.IEnumerator`.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Returns the index of the given `System.ComponentModel.EventDescriptor`.</summary>
  /// <param name="value">The `System.ComponentModel.EventDescriptor` to find within the collection.</param>
  /// <returns>The index of the given `System.ComponentModel.EventDescriptor` within the collection.</returns>
  public int IndexOf(EventDescriptor value);

  /// <summary>Inserts an `System.ComponentModel.EventDescriptor` to the collection at a specified index.</summary>
  /// <param name="index">The index within the collection in which to insert the `value` parameter.</param>
  /// <param name="value">An `System.ComponentModel.EventDescriptor` to insert into the collection.</param>
  /// <exception cref="T:System.NotSupportedException">The collection is read-only.</exception>
  public void Insert(int index, EventDescriptor value);

  /// <summary>Removes the specified `System.ComponentModel.EventDescriptor` from the collection.</summary>
  /// <param name="value">The `System.ComponentModel.EventDescriptor` to remove from the collection.</param>
  /// <exception cref="T:System.NotSupportedException">The collection is read-only.</exception>
  public void Remove(EventDescriptor value);

  /// <summary>Removes the `System.ComponentModel.EventDescriptor` at the specified index from the collection.</summary>
  /// <param name="index">The index of the `System.ComponentModel.EventDescriptor` to remove.</param>
  /// <exception cref="T:System.NotSupportedException">The collection is read-only.</exception>
  public void RemoveAt(int index);

  /// <summary>Sorts the members of this `System.ComponentModel.EventDescriptorCollection`, using the default sort for this collection, which is usually alphabetical.</summary>
  /// <returns>The new `System.ComponentModel.EventDescriptorCollection`.</returns>
  public EventDescriptorCollection Sort();

  /// <summary>Sorts the members of this `System.ComponentModel.EventDescriptorCollection`, using the specified `System.Collections.IComparer`.</summary>
  /// <param name="comparer">An `System.Collections.IComparer` to use to sort the `System.ComponentModel.EventDescriptor` objects in this collection.</param>
  /// <returns>The new `System.ComponentModel.EventDescriptorCollection`.</returns>
  public EventDescriptorCollection Sort(IComparer comparer);

  /// <summary>Sorts the members of this `System.ComponentModel.EventDescriptorCollection`, given a specified sort order.</summary>
  /// <param name="names">An array of strings describing the order in which to sort the `System.ComponentModel.EventDescriptor` objects in the collection.</param>
  /// <returns>The new `System.ComponentModel.EventDescriptorCollection`.</returns>
  public EventDescriptorCollection Sort(string[] names);

  /// <summary>Sorts the members of this `System.ComponentModel.EventDescriptorCollection`, given a specified sort order and an `System.Collections.IComparer`.</summary>
  /// <param name="names">An array of strings describing the order in which to sort the `System.ComponentModel.EventDescriptor` objects in the collection.</param>
  /// <param name="comparer">An `System.Collections.IComparer` to use to sort the `System.ComponentModel.EventDescriptor` objects in this collection.</param>
  /// <returns>The new `System.ComponentModel.EventDescriptorCollection`.</returns>
  public EventDescriptorCollection Sort(string[] names, IComparer comparer);
}
