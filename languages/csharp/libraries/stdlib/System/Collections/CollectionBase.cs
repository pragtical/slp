using System.Collections;

/// <summary>Provides the `abstract` base class for a strongly typed collection.</summary>
public class CollectionBase {

  /// <summary>Gets or sets the number of elements that the `System.Collections.CollectionBase` can contain.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`System.Collections.CollectionBase.Capacity` is set to a value that is less than `System.Collections.CollectionBase.Count`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is not enough memory available on the system.</exception>
  /// <returns>The number of elements that the `System.Collections.CollectionBase` can contain.</returns>
  public int Capacity { get; set; }

  /// <summary>Gets the number of elements contained in the `System.Collections.CollectionBase` instance. This property cannot be overridden.</summary>
  /// <returns>The number of elements contained in the `System.Collections.CollectionBase` instance. Retrieving the value of this property is an O(1) operation.</returns>
  public int Count { get; }

  /// <summary>Removes all objects from the `System.Collections.CollectionBase` instance. This method cannot be overridden.</summary>
  public void Clear();

  /// <summary>Returns an enumerator that iterates through the `System.Collections.CollectionBase` instance.</summary>
  /// <returns>An `System.Collections.IEnumerator` for the `System.Collections.CollectionBase` instance.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Removes the element at the specified index of the `System.Collections.CollectionBase` instance. This method is not overridable.</summary>
  /// <param name="index">The zero-based index of the element to remove.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is equal to or greater than `System.Collections.CollectionBase.Count`.</exception>
  public void RemoveAt(int index);
}
