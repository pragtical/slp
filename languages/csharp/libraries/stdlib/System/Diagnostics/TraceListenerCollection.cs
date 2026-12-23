using System.Diagnostics;

/// <summary>Provides a thread-safe list of `System.Diagnostics.TraceListener` objects.</summary>
public class TraceListenerCollection {

  /// <summary>Gets the number of listeners in the list.</summary>
  /// <returns>The number of listeners in the list.</returns>
  public int Count { get; }

  /// <summary>Gets or sets the `System.Diagnostics.TraceListener` at the specified index.</summary>
  /// <param name="i">The zero-based index of the `System.Diagnostics.TraceListener` to get from the list.</param>
  /// <exception cref="T:System.ArgumentNullException">The value is `null`.</exception>
  /// <returns>A `System.Diagnostics.TraceListener` with the specified index.</returns>
  public TraceListener Item { get; set; }

  /// <summary>Gets the first `System.Diagnostics.TraceListener` in the list with the specified name.</summary>
  /// <param name="name">The name of the `System.Diagnostics.TraceListener` to get from the list.</param>
  /// <returns>The first `System.Diagnostics.TraceListener` in the list with the given `System.Diagnostics.TraceListener.Name`. This item returns `null` if no `System.Diagnostics.TraceListener` with the given name can be found.</returns>
  public TraceListener Item { get; }

  /// <summary>Adds a `System.Diagnostics.TraceListener` to the list.</summary>
  /// <param name="listener">A `System.Diagnostics.TraceListener` to add to the list.</param>
  /// <returns>The position at which the new listener was inserted.</returns>
  public int Add(TraceListener listener);

  /// <summary>Adds the contents of another `System.Diagnostics.TraceListenerCollection` to the list.</summary>
  /// <param name="value">Another `System.Diagnostics.TraceListenerCollection` whose contents are added to the list.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  public void AddRange(TraceListenerCollection value);

  /// <summary>Adds an array of `System.Diagnostics.TraceListener` objects to the list.</summary>
  /// <param name="value">An array of `System.Diagnostics.TraceListener` objects to add to the list.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  public void AddRange(TraceListener[] value);

  /// <summary>Clears all the listeners from the list.</summary>
  public void Clear();

  /// <summary>Checks whether the list contains the specified listener.</summary>
  /// <param name="listener">A `System.Diagnostics.TraceListener` to find in the list.</param>
  /// <returns>`true` if the listener is in the list; otherwise, `false`.</returns>
  public bool Contains(TraceListener listener);

  /// <summary>Copies a section of the current `System.Diagnostics.TraceListenerCollection` list to the specified array at the specified index.</summary>
  /// <param name="listeners">An array of type `System.Array` to copy the elements into.</param>
  /// <param name="index">The starting index number in the current list to copy from.</param>
  public void CopyTo(TraceListener[] listeners, int index);

  /// <summary>Gets an enumerator for this list.</summary>
  /// <returns>An enumerator of type `System.Collections.IEnumerator`.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Gets the index of the specified listener.</summary>
  /// <param name="listener">A `System.Diagnostics.TraceListener` to find in the list.</param>
  /// <returns>The index of the listener, if it can be found in the list; otherwise, -1.</returns>
  public int IndexOf(TraceListener listener);

  /// <summary>Inserts the listener at the specified index.</summary>
  /// <param name="index">The position in the list to insert the new `System.Diagnostics.TraceListener`.</param>
  /// <param name="listener">A `System.Diagnostics.TraceListener` to insert in the list.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `index` is not a valid index in the list.</exception>
  /// <exception cref="T:System.ArgumentException">`listener` is `null`.</exception>
  public void Insert(int index, TraceListener listener);

  /// <summary>Removes from the collection the specified `System.Diagnostics.TraceListener`.</summary>
  /// <param name="listener">A `System.Diagnostics.TraceListener` to remove from the list.</param>
  public void Remove(TraceListener listener);

  /// <summary>Removes from the collection the first `System.Diagnostics.TraceListener` with the specified name.</summary>
  /// <param name="name">The name of the `System.Diagnostics.TraceListener` to remove from the list.</param>
  public void Remove(string name);

  /// <summary>Removes from the collection the `System.Diagnostics.TraceListener` at the specified index.</summary>
  /// <param name="index">The zero-based index of the `System.Diagnostics.TraceListener` to remove from the list.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `index` is not a valid index in the list.</exception>
  public void RemoveAt(int index);
}
